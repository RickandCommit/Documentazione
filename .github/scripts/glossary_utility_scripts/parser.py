"""
parser.py — Parsing di glossario.yml, estrazione alias tra parentesi,
chiavi di ordinamento e generazione anchor.
"""

from __future__ import annotations

import os
import re
import unicodedata
from dataclasses import dataclass


@dataclass
class GlossaryEntry:
    raw_term: str
    primary_term: str
    aliases: list[str]
    definition: str
    category: str = ""
    anchor: str = ""
    source_index: int = 0

    @property
    def all_forms(self) -> list[str]:
        forms = [self.primary_term] + list(self.aliases)
        seen: set[str] = set()
        ordered: list[str] = []
        for f in forms:
            cleaned = f.strip()
            key = cleaned.lower()
            if cleaned and key not in seen:
                seen.add(key)
                ordered.append(cleaned)
        return ordered


def _strip_quotes(val: str) -> str:
    val = val.strip()
    if len(val) >= 2 and ((val[0] == '"' and val[-1] == '"') or (val[0] == "'" and val[-1] == "'")):
        inner = val[1:-1]
        if val[0] == '"':
            inner = inner.replace('\\"', '"').replace("\\n", "\n")
        return inner.strip()
    return val


def _unfold_multiline_block(lines: list[str], start_idx: int, initial_val: str) -> tuple[str, int]:
    """Gestisce stringhe YAML su più righe (|, > o virgolette aperte)."""
    val = initial_val.strip()
    idx = start_idx + 1

    if val in ("{}", "[]", "null", "~"):
        return "", idx

    if val in ("|", "|-", ">", ">-"):
        fold = val.startswith(">")
        block_lines: list[str] = []
        base_indent: int | None = None
        while idx < len(lines):
            line = lines[idx]
            stripped = line.lstrip(" ")
            indent = len(line) - len(stripped)
            if stripped.strip() == "":
                block_lines.append("")
                idx += 1
                continue
            if base_indent is None:
                base_indent = indent
            if indent < base_indent and (stripped.startswith("- ") or re.match(r"^[^:\s][^:]*\s*:", stripped)):
                break
            block_lines.append(line[base_indent:] if len(line) >= base_indent else stripped.rstrip("\r\n"))
            idx += 1

        sep = " " if fold else "\n"
        text = sep.join(l.rstrip("\r\n") for l in block_lines).strip()
        if fold:
            text = re.sub(r"\s+", " ", text)
        return text, idx

    quote_char = val[0] if val and val[0] in ('"', "'") else None
    if quote_char:
        temp = val[1:]
        closed = False
        i = 0
        while i < len(temp):
            if quote_char == '"' and temp[i] == "\\" and i + 1 < len(temp):
                i += 2
                continue
            if temp[i] == quote_char:
                closed = True
                break
            i += 1
        if closed:
            return _strip_quotes(val), idx

        parts = [val]
        while idx < len(lines):
            line = lines[idx].rstrip("\r\n")
            parts.append(line)
            idx += 1
            if line.rstrip().endswith(quote_char):
                break
        return _strip_quotes("\n".join(parts)), idx

    return _strip_quotes(val), idx


def _split_top_level_kv(line: str) -> tuple[str, str] | None:
    """Divide `chiave: valore` rispettando virgolette singole o doppie nella chiave."""
    s = line.lstrip()
    if not s or s.startswith("- "):
        return None
    if s[0] in ('"', "'"):
        q = s[0]
        i = 1
        while i < len(s):
            if q == '"' and s[i] == "\\" and i + 1 < len(s):
                i += 2
                continue
            if s[i] == q:
                rest = s[i + 1 :].lstrip()
                if rest.startswith(":"):
                    return s[: i + 1], rest[1:].lstrip()
                return None
            i += 1
        return None

    m = re.match(r"^([^:]+?)\s*:\s*(.*)$", s)
    if m:
        return m.group(1).strip(), m.group(2).strip()
    return None


def split_term_and_aliases(raw_term: str) -> tuple[str, list[str]]:
    """
    Estrae termine principale e alias tra parentesi.
    Esempio: "Abilità (Skill)" -> ("Abilità", ["Skill"])
    Esempio: "Caso d'Uso (Use Case - UC)" -> ("Caso d'Uso", ["Use Case", "UC"])
    """
    cleaned = re.sub(r"\s+", " ", raw_term.strip())
    aliases: list[str] = []

    def _collect_paren(match: re.Match) -> str:
        inside = match.group(1).strip()
        for part in re.split(r"\s*(?:/|,|\bor\b|\bo\b|-|–|—)\s*", inside, flags=re.IGNORECASE):
            p = part.strip(" ()")
            if p and p.lower() not in {a.lower() for a in aliases}:
                aliases.append(p)
        return " "

    without_parens = re.sub(r"\(([^()]+)\)", _collect_paren, cleaned)
    primary = re.sub(r"\s+", " ", without_parens).strip(" -–—")
    if not primary:
        primary = cleaned

    aliases = [a for a in aliases if a.lower() != primary.lower()]
    return primary, aliases


def sort_key(term: str) -> str:
    """Chiave di ordinamento alfabetico normalizzata senza accenti."""
    norm = unicodedata.normalize("NFKD", term.strip().lower())
    return "".join(ch for ch in norm if not unicodedata.combining(ch))


def slugify_term(term: str) -> str:
    """Genera un anchor HTML sicuro a partire dal termine."""
    slug = sort_key(term)
    slug = re.sub(r"[^a-z0-9]+", "-", slug).strip("-")
    return f"term-{slug}" if slug else "term"


def parse_glossary_yaml(yml_path: str) -> list[GlossaryEntry]:
    """
    Parsa glossario.yml supportando:
    1. Sezioni per lettera (`A:` -> `"Termine": "Definizione"`, ignorando lettere vuote come `J: {}`).
    2. Liste di oggetti (`- termine: ... / definizione: ...`).
    3. Mappe chiave: definizione.
    """
    if not os.path.isfile(yml_path):
        raise FileNotFoundError(f"File glossario non trovato: {yml_path}")

    with open(yml_path, "r", encoding="utf-8") as f:
        raw_lines = f.read().splitlines()

    lines = [
        ln for ln in raw_lines
        if not re.match(r"^\s*#", ln) and ln.strip() != "---" and ln.strip() != "..."
    ]

    raw_items: list[tuple[str, str, str]] = []
    current_item: dict[str, str] | None = None
    idx = 0

    while idx < len(lines):
        line = lines[idx]
        stripped = line.strip()
        if not stripped:
            idx += 1
            continue

        indent = len(line) - len(line.lstrip(" "))

        # Lista di oggetti (- ...)
        list_match = re.match(r"^(\s*)-\s*(.*)$", line)
        if list_match:
            if current_item is not None:
                term_val = current_item.get("termine") or current_item.get("term") or current_item.get("nome") or ""
                def_val = current_item.get("definizione") or current_item.get("definition") or current_item.get("descrizione") or ""
                cat_val = current_item.get("categoria") or current_item.get("category") or current_item.get("contesto") or ""
                if term_val:
                    raw_items.append((term_val, def_val, cat_val))

            current_item = {}
            rest = list_match.group(2).strip()
            idx += 1

            if rest:
                kv = _split_top_level_kv(rest)
                if kv:
                    key = _strip_quotes(kv[0]).strip().lower()
                    val, idx = _unfold_multiline_block(lines, idx - 1, kv[1])
                    current_item[key] = val
                else:
                    current_item["termine"] = _strip_quotes(rest)
            continue

        # Campo interno a un elemento di lista
        if current_item is not None and indent > 0:
            kv = _split_top_level_kv(line)
            if kv:
                key = _strip_quotes(kv[0]).strip().lower()
                val, idx = _unfold_multiline_block(lines, idx, kv[1])
                current_item[key] = val
                continue

        # Sezione per lettera (es. `A:` o `J: {}`)
        if indent == 0:
            kv = _split_top_level_kv(line)
            if kv:
                key_raw = _strip_quotes(kv[0]).strip()
                val_raw = kv[1].strip()
                # Se è una singola lettera o '#' seguita da blocco annidato / `{}`
                if len(key_raw) == 1 and (key_raw.isalpha() or key_raw == "#") and val_raw in ("", "{}"):
                    current_letter = key_raw.upper()
                    idx += 1
                    if val_raw == "{}":
                        continue
                    while idx < len(lines):
                        sub_line = lines[idx]
                        sub_stripped = sub_line.strip()
                        if not sub_stripped:
                            idx += 1
                            continue
                        sub_indent = len(sub_line) - len(sub_line.lstrip(" "))
                        if sub_indent == 0:
                            break
                        sub_kv = _split_top_level_kv(sub_line)
                        if sub_kv:
                            term_name = _strip_quotes(sub_kv[0]).strip()
                            definition_val, idx = _unfold_multiline_block(lines, idx, sub_kv[1])
                            if term_name:
                                raw_items.append((term_name, definition_val, current_letter))
                        else:
                            idx += 1
                    continue

                if key_raw.lower() not in ("glossario", "termini", "versione", "titolo"):
                    raw_items.append((key_raw, _strip_quotes(val_raw), ""))
                idx += 1
                continue

        idx += 1

    if current_item is not None:
        term_val = current_item.get("termine") or current_item.get("term") or current_item.get("nome") or ""
        def_val = current_item.get("definizione") or current_item.get("definition") or current_item.get("descrizione") or ""
        cat_val = current_item.get("categoria") or current_item.get("category") or current_item.get("contesto") or ""
        if term_val:
            raw_items.append((term_val, def_val, cat_val))

    entries: list[GlossaryEntry] = []
    for i, (raw_term, definition, category) in enumerate(raw_items):
        primary_term, aliases = split_term_and_aliases(raw_term)
        anchor = slugify_term(primary_term)
        entries.append(
            GlossaryEntry(
                raw_term=raw_term,
                primary_term=primary_term,
                aliases=aliases,
                definition=definition,
                category=category,
                anchor=anchor,
                source_index=i,
            )
        )

    return entries