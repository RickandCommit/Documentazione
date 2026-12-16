"""
typst_marker.py — Scansione dei file .typ per controlli su duplicati, ordine
alfabetico, termini non citati e marcatura `termine#super[G]` alla prima
occorrenza utile.
"""

from __future__ import annotations

import os
import re
from dataclasses import dataclass, field

from glossary_utility_scripts.parser import GlossaryEntry, sort_key


@dataclass
class GlossaryReport:
    entries: list[GlossaryEntry] = field(default_factory=list)
    duplicates: list[str] = field(default_factory=list)
    out_of_order: list[tuple[str, str]] = field(default_factory=list)
    unused_terms: list[str] = field(default_factory=list)
    applied_replacements: list[tuple[str, int, str]] = field(default_factory=list)
    missing_markings: list[tuple[str, int, str]] = field(default_factory=list)


def _iter_typ_files(root_dir: str) -> list[str]:
    """Restituisce tutti i file .typ rilevanti nel repository (escluse cartelle di build/nascoste)."""
    skip_dirs = {".git", "_site", "node_modules", "__pycache__", ".venv", "venv"}
    found: list[str] = []
    for dirpath, dirnames, filenames in os.walk(root_dir):
        dirnames[:] = [d for d in dirnames if d not in skip_dirs and not d.startswith(".")]
        for fname in sorted(filenames):
            if fname.endswith(".typ") and not fname.startswith("."):
                found.append(os.path.join(dirpath, fname))
    return found


def _is_skipped_line_for_marking(line: str, in_code_block: bool, in_frontmatter: bool) -> bool:
    """
    Determina se una riga di sorgente Typst va saltata per la marcatura `termine#super[G]`:
    - blocchi codice ``` ... ```
    - frontespizio / intestazione metadati prima della prima sezione reale
    - titoli di sezione (=, ==, ===)
    - voci di indice / outline
    - righe di changelog / registro modifiche
    """
    if in_code_block or in_frontmatter:
        return True

    stripped = line.lstrip()
    if not stripped or stripped.startswith("//"):
        return True

    if re.match(r"^=+\s+", stripped):
        return True

    if re.match(r"^#outline\b", stripped):
        return True

    if re.match(r"^\|\s*v?\d+\.\d+\.\d+", stripped) or re.match(r"^\|\s*\d{4}-\d{2}-\d{2}", stripped):
        return True

    return False


def _is_skipped_section_heading(heading_text: str) -> bool:
    """Riconosce sezioni da escludere dalla marcatura (cronologia versioni / registro modifiche / indice)."""
    low = heading_text.strip().lower()
    excluded_keywords = [
        "registro delle modifiche",
        "registro modifiche",
        "cronologia versioni",
        "versionamento",
        "changelog",
        "indice",
        "sommario",
    ]
    return any(kw in low for kw in excluded_keywords)


def _protect_non_prose_spans(text: str) -> tuple[str, list[str]]:
    """
    Sostituisce temporaneamente URL, comandi/etichette Typst e segmenti già marcati
    con `termine#super[G]` così da non alterarli durante la sostituzione.
    """
    protected: list[str] = []

    def _stash(match: re.Match) -> str:
        idx = len(protected)
        protected.append(match.group(0))
        return f"\x00PROT{idx}\x00"

    patterns = [
        r"\b[A-Za-z0-9._%+-]+#super\[G\]",
        r"https?://\S+",
        r"\bwww\.\S+",
        r"`[^`]+`",
        r"#[A-Za-z0-9_-]+(?:\[[^\]]*\])?",
    ]
    combined = re.compile("|".join(patterns))
    guarded = combined.sub(_stash, text)
    return guarded, protected


def _restore_non_prose_spans(text: str, protected: list[str]) -> str:
    for idx, original in enumerate(protected):
        text = text.replace(f"\x00PROT{idx}\x00", original)
    return text


def process_typ_files(
    root_dir: str,
    entries: list[GlossaryEntry],
    apply_changes: bool = False,
) -> tuple[list[tuple[str, int, str]], list[tuple[str, int, str]], set[str]]:
    """
    Scansiona i file .typ per:
    - rilevare quali termini/alias del glossario sono effettivamente citati;
    - verificare o applicare `termine#super[G]` alla prima occorrenza utile
      (saltando frontespizio, changelog, indice, titoli `=`, URL e blocchi codice).

    Restituisce: (applied_replacements, missing_markings, used_primary_terms)
    """
    applied: list[tuple[str, int, str]] = []
    missing: list[tuple[str, int, str]] = []
    used_terms: set[str] = set()

    form_to_primary: list[tuple[str, str]] = []
    for e in entries:
        for form in e.all_forms:
            if len(form.strip()) >= 2:
                form_to_primary.append((form.strip(), e.primary_term))

    form_to_primary.sort(key=lambda x: len(x[0]), reverse=True)

    typ_files = _iter_typ_files(root_dir)
    for typ_path in typ_files:
        rel_path = os.path.relpath(typ_path, root_dir)
        with open(typ_path, "r", encoding="utf-8") as f:
            original_content = f.read()

        lines = original_content.splitlines(keepends=True)
        in_code_block = False
        in_frontmatter = True
        in_excluded_section = False
        marked_primaries_in_file: set[str] = set()
        file_modified = False
        new_lines: list[str] = []

        for line_no, raw_line in enumerate(lines, start=1):
            stripped = raw_line.lstrip()

            if stripped.startswith("```"):
                in_code_block = not in_code_block
                new_lines.append(raw_line)
                continue

            heading_match = re.match(r"^(=+)\s+(.+)$", stripped)
            if heading_match:
                in_frontmatter = False
                heading_title = heading_match.group(2).strip()
                in_excluded_section = _is_skipped_section_heading(heading_title)
                new_lines.append(raw_line)
                continue

            if in_frontmatter and stripped and not re.match(r"^(?:let|set|import|include|show)\b", stripped):
                if not re.match(r"^[A-Za-z_][\w-]*\s*:", stripped):
                    in_frontmatter = False

            for form, primary in form_to_primary:
                pat = re.compile(rf"(?<!\w){re.escape(form)}(?!\w)", re.IGNORECASE)
                if pat.search(raw_line):
                    used_terms.add(primary)

            if in_excluded_section or _is_skipped_line_for_marking(raw_line, in_code_block, in_frontmatter):
                new_lines.append(raw_line)
                continue

            guarded, protected = _protect_non_prose_spans(raw_line)
            line_changed = False

            for form, primary in form_to_primary:
                if primary in marked_primaries_in_file:
                    continue
                already_re = re.compile(
                    rf"(?<!\w){re.escape(form)}(?:\s*#super\[G\]|\s*\(G\))",
                    re.IGNORECASE,
                )
                if already_re.search(guarded):
                    marked_primaries_in_file.add(primary)
                    continue

                match_re = re.compile(rf"(?<!\w)({re.escape(form)})(?!\w)", re.IGNORECASE)
                m = match_re.search(guarded)
                if m:
                    matched_text = m.group(1)
                    replacement = f"{matched_text}#super[G]"
                    guarded = guarded[:m.start()] + replacement + guarded[m.end():]
                    marked_primaries_in_file.add(primary)
                    line_changed = True
                    if apply_changes:
                        applied.append((rel_path, line_no, f"{matched_text} -> {replacement}"))
                    else:
                        missing.append((rel_path, line_no, matched_text))

            if line_changed:
                restored = _restore_non_prose_spans(guarded, protected)
                new_lines.append(restored)
                file_modified = True
            else:
                new_lines.append(raw_line)

        if apply_changes and file_modified:
            with open(typ_path, "w", encoding="utf-8") as f:
                f.writelines(new_lines)

    return applied, missing, used_terms


def validate_and_analyze_glossary(
    root_dir: str,
    entries: list[GlossaryEntry],
    apply_changes: bool = False,
) -> GlossaryReport:
    """Esegue controlli su duplicati, ordine alfabetico, termini non usati e marcatura nei .typ."""
    report = GlossaryReport(entries=entries)

    seen_forms: dict[str, str] = {}
    for e in entries:
        for form in e.all_forms:
            key = form.lower()
            if key in seen_forms:
                report.duplicates.append(f"{form} (in '{e.raw_term}', già presente in '{seen_forms[key]}')")
            else:
                seen_forms[key] = e.raw_term

    for prev, curr in zip(entries, entries[1:]):
        if sort_key(prev.primary_term) > sort_key(curr.primary_term):
            report.out_of_order.append((prev.primary_term, curr.primary_term))

    applied, missing, used_terms = process_typ_files(root_dir, entries, apply_changes=apply_changes)
    report.applied_replacements = applied
    report.missing_markings = missing

    for e in entries:
        if e.primary_term not in used_terms:
            report.unused_terms.append(e.raw_term)

    return report