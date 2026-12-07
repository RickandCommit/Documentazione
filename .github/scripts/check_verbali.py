#!/usr/bin/env python3
"""
check_verbali.py — Gate automatico sui verbali RTB/PB per:
1. Conformità al template ufficiale e alle regole RTB (no changelog, OdG al Punto 1,
   partecipanti, assegnatario individuale, scadenze ISO, naming istituzionale).
2. Refusi grammaticali, tipografici e ortografici (regole deterministiche + aspell italiano).

Supporta output strutturato su console, annotazioni GitHub Actions (::error / ::warning)
e report Markdown in GITHUB_STEP_SUMMARY.
"""

import argparse
import os
import re
import shutil
import subprocess
import sys
from dataclasses import dataclass, field


CUTOFF_STRICT_BACKLOG = "2026-11-25"

FORBIDDEN_GROUP_VARIANTS = [
    (re.compile(r"\bRick\s+and\s+Commit\b", re.IGNORECASE), "Scrivere 'RickandCommit' unito in CamelCase (mai con spazi)."),
    (re.compile(r"\bRick-and-Commit\b", re.IGNORECASE), "Scrivere 'RickandCommit' senza trattini."),
    (re.compile(r"Università\s+degli\s+Studi\s+di\s+Padova", re.IGNORECASE), "Usare la denominazione ufficiale 'Università di Padova'."),
]

GRAMMAR_RULES = [
    (
        "G-GRAM-01",
        "ERROR",
        re.compile(r"\b([A-Za-zÀ-ÖØ-öø-ÿ]{2,})\s+\1\b", re.IGNORECASE),
        lambda m: f"Parola ripetuta consecutivamente: '{m.group(0)}'.",
    ),
    (
        "G-GRAM-02",
        "ERROR",
        re.compile(r"(?<![A-Za-zÀ-ÖØ-öø-ÿ])(e'|perche'|poiche'|piu'|cioe'|puo'|cosi'|gia'|giu'|si')(?![A-Za-zÀ-ÖØ-öø-ÿ])", re.IGNORECASE),
        lambda m: f"Apostrofo al posto dell'accento in '{m.group(1)}'.",
    ),
    (
        "G-GRAM-03",
        "ERROR",
        re.compile(r"\b(qual'è|qual'era|un\s+pò|pultroppo|daccordo|tutt'ora|propio|inoltre\s+inoltre)\b", re.IGNORECASE),
        lambda m: f"Forma grammaticale errata o refuso comune: '{m.group(1)}'.",
    ),
    (
        "G-GRAM-04",
        "ERROR",
        re.compile(r"(?<=\w)\s+([,;!?])(?!\w)"),
        lambda m: f"Spazio prima del segno di punteggiatura '{m.group(1)}'.",
    ),
]

# Parole che possono legittimamente iniziare con maiuscola nei titoli in Sentence case
ALLOWED_CAPITALIZED_TITLE_WORDS = {
    "RickandCommit", "Università", "Padova", "Eggon", "Ergon", "Halue", "Nexum", "NEXUM",
    "Sprint", "RTB", "PB", "PoC", "POC", "MVP", "PDCA", "AdR", "NdP", "PdP", "PdQ",
    "UML", "API", "JSON", "REST", "AWS", "LLM", "RAG", "OAuth", "OAuth2", "GitHub",
    "Pages", "PlantUML", "Typst", "Discord", "Telegram", "Bruno", "Docker", "Rails",
    "Angular", "PostgreSQL", "Docling", "Backlog", "Diario", "Bordo", "Analisi",
    "Requisiti", "Norme", "Progetto", "Piano", "Qualifica", "Glossario", "Verbale",
    "Interno", "Esterno", "Ordine", "Svolgimento", "Conclusioni", "Decisioni",
}


@dataclass
class Finding:
    file: str
    line: int
    severity: str  # "ERROR" | "WARNING"
    code: str
    message: str


@dataclass
class FileReport:
    rel_path: str
    findings: list[Finding] = field(default_factory=list)

    @property
    def errors(self) -> list[Finding]:
        return [f for f in self.findings if f.severity == "ERROR"]

    @property
    def warnings(self) -> list[Finding]:
        return [f for f in self.findings if f.severity == "WARNING"]


def find_verbali_files(root_dir: str, include_candidatura: bool = False) -> list[str]:
    phases = ["RTB", "PB"] + (["Candidatura"] if include_candidatura else [])
    files = []
    for phase in phases:
        for subgroup in ("Interni", "Esterni"):
            folder = os.path.join(root_dir, phase, "Verbali", subgroup)
            if not os.path.isdir(folder):
                continue
            for name in sorted(os.listdir(folder)):
                if name.endswith(".typ") and not name.startswith("."):
                    files.append(os.path.join(folder, name))
    return files


def find_line_number(text: str, pattern: re.Pattern, start_pos: int = 0) -> int:
    m = pattern.search(text, start_pos)
    if not m:
        return 1
    return text[:m.start()].count("\n") + 1


def extract_verbale_args(text: str) -> tuple[str, int]:
    """Estrae il blocco argomenti di #show: verbale.with(...) e la sua riga iniziale."""
    m = re.search(r"#show:\s*verbale\.with\s*\(", text)
    if not m:
        return "", 1
    start_idx = m.end()
    depth = 1
    idx = start_idx
    in_str = False
    escape = False
    while idx < len(text) and depth > 0:
        ch = text[idx]
        if in_str:
            if escape:
                escape = False
            elif ch == "\\":
                escape = True
            elif ch == '"':
                in_str = False
        else:
            if ch == '"':
                in_str = True
            elif ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
        idx += 1
    start_line = text[:m.start()].count("\n") + 1
    return text[start_idx:idx - 1], start_line


def check_template_and_structure(rel_path: str, text: str) -> list[Finding]:
    findings: list[Finding] = []
    is_interno = "/Interni/" in rel_path.replace("\\", "/")
    basename = os.path.basename(rel_path)

    # 1. Verifica blocco #show: verbale.with(...)
    args_block, args_line = extract_verbale_args(text)
    if not args_block:
        findings.append(Finding(rel_path, 1, "ERROR", "G-TPL-00", "Manca '#show: verbale.with(...)' dal template ufficiale."))
        return findings

    # 2. Data ISO AAAA-MM-GG e coerenza con il nome file (calcolata subito per cut-off storico)
    data_m = re.search(r'\bdata\s*:\s*"([^"]*)"', args_block)
    verbale_date = data_m.group(1).strip() if data_m else ""
    if not re.match(r"^\d{4}-\d{2}-\d{2}$", verbale_date):
        findings.append(Finding(
            rel_path, args_line, "ERROR", "G-TPL-07",
            f"Campo 'data' mancante o non conforme al formato ISO 'AAAA-MM-GG' (trovato: '{verbale_date}')."
        ))
    else:
        file_date_m = re.match(r"^(\d{4}-\d{2}-\d{2})_", basename)
        if file_date_m and file_date_m.group(1) != verbale_date:
            findings.append(Finding(
                rel_path, args_line, "ERROR", "G-TPL-07",
                f"Data nei metadati ('{verbale_date}') diversa dalla data nel nome file ('{file_date_m.group(1)}')."
            ))

    is_strict_rtb = not verbale_date or verbale_date >= CUTOFF_STRICT_BACKLOG
    sev_rtb = "ERROR" if is_strict_rtb else "WARNING"

    # 3. Divieto di #registro-modifiche o = Registro delle modifiche
    reg_match = re.search(r"(#registro-modifiche\b|^=\s+Registro\s+delle\s+modifiche\b)", text, re.MULTILINE | re.IGNORECASE)
    if reg_match:
        line = text[:reg_match.start()].count("\n") + 1
        findings.append(Finding(
            rel_path, line, sev_rtb, "G-TPL-01",
            "I verbali RTB/PB non devono contenere '#registro-modifiche' o la sezione 'Registro delle modifiche'."
        ))

    # 4. Divieto di versione / ultima-modifica valorizzati nei metadati verbale
    for param in ("versione", "ultima-modifica"):
        pm = re.search(rf'\b{param}\s*:\s*"([^"]*)"', args_block)
        if pm and pm.group(1).strip():
            line = args_line + args_block[:pm.start()].count("\n")
            findings.append(Finding(
                rel_path, line, sev_rtb, "G-TPL-02",
                f"Il parametro '{param}' non va valorizzato nei verbali RTB/PB (rimuoverlo da '#verbale.with(...)')."
            ))

    # 5. Partecipanti presenti (nei metadati template o in una sezione)
    has_partecipanti_param = bool(re.search(r"\bpartecipanti\s*:\s*\(", args_block))
    has_partecipanti_heading = bool(re.search(r"^=\s+Partecipanti\b", text, re.MULTILINE))
    if not has_partecipanti_param and not has_partecipanti_heading:
        findings.append(Finding(
            rel_path, args_line, "ERROR", "G-TPL-05",
            "Manca l'elenco dei partecipanti (usare il parametro 'partecipanti: (...)' in '#verbale.with')."
        ))

    # 6. Primo heading '=' deve essere 'Ordine del giorno'
    headings = list(re.finditer(r"^(={1,3})\s+(.+)$", text, re.MULTILINE))
    level1_headings = [h for h in headings if len(h.group(1)) == 1]
    if not level1_headings:
        findings.append(Finding(rel_path, 1, "ERROR", "G-TPL-03", "Nessuna sezione di livello 1 ('= ...') trovata."))
    else:
        first_h = level1_headings[0]
        first_title = first_h.group(2).strip()
        first_line = text[:first_h.start()].count("\n") + 1
        if first_title.lower() != "ordine del giorno":
            findings.append(Finding(
                rel_path, first_line, sev_rtb, "G-TPL-03",
                f"Il Punto 1 del verbale deve essere '= Ordine del giorno' (trovato '= {first_title}')."
            ))

    # 7. Sezioni obbligatorie
    h1_titles = {h.group(2).strip().lower() for h in level1_headings}
    required = ["ordine del giorno", "svolgimento della riunione", "conclusioni"]
    if is_interno:
        required.append("decisioni e azioni nel backlog")
    for req in required:
        if req not in h1_titles:
            findings.append(Finding(
                rel_path, 1, "ERROR", "G-TPL-04",
                f"Sezione obbligatoria mancante: '= {req.capitalize()}'."
            ))

    # 8. Naming istituzionale
    for pat, msg in FORBIDDEN_GROUP_VARIANTS:
        for m in pat.finditer(text):
            line = text[:m.start()].count("\n") + 1
            findings.append(Finding(rel_path, line, "ERROR", "G-TPL-06", msg))

    # 9. Coerenza maiuscole nei titoli (Sentence case)
    for h in headings:
        title_txt = h.group(2).strip()
        line = text[:h.start()].count("\n") + 1
        words = re.findall(r"[A-Za-zÀ-ÖØ-öø-ÿ0-9]+", title_txt)
        for idx, word in enumerate(words):
            if idx == 0:
                continue
            if word in ALLOWED_CAPITALIZED_TITLE_WORDS or word.isupper():
                continue
            if word[0].isupper() and len(word) > 2:
                findings.append(Finding(
                    rel_path, line, "WARNING", "G-TPL-08",
                    f"Possibile Title Case nel titolo '{title_txt}' (parola '{word}'): preferire Sentence case italiano."
                ))
                break

    # 10. Controllo tabella Decisioni e azioni (se presente)
    backlog_m = re.search(r"^=\s+Decisioni\s+e\s+azioni\b", text, re.MULTILINE | re.IGNORECASE)
    if backlog_m:
        backlog_text = text[backlog_m.start():]
        backlog_base_line = text[:backlog_m.start()].count("\n")
        strict_backlog = bool(verbale_date and verbale_date >= CUTOFF_STRICT_BACKLOG)
        sev_backlog = "ERROR" if strict_backlog else "WARNING"

        # Righe di tabella con ID decisione: [VI_2026-11-18.D1], [Decisione], [Azione], [Incaricato], [Scadenza], [Issue]
        row_pat = re.compile(
            r"^\s*\[([^\]]+\.D\d+)\]\s*,\s*\[([^\]]*)\]\s*,\s*\[([^\]]*)\]\s*,\s*\[([^\]]*)\]\s*,\s*\[([^\]]*)\]\s*,\s*\[([^\]]*)\]",
            re.MULTILINE,
        )
        for rm in row_pat.finditer(backlog_text):
            line = backlog_base_line + backlog_text[:rm.start()].count("\n") + 1
            dec_id = rm.group(1).strip()
            azione = rm.group(3).strip()
            incaricato = rm.group(4).strip()
            scadenza = rm.group(5).strip()
            issue_col = rm.group(6).strip()

            if "#nessuna" in azione.lower() or "nessuna azione" in azione.lower():
                continue

            if not incaricato or incaricato == "—":
                findings.append(Finding(rel_path, line, sev_backlog, "G-TPL-09", f"{dec_id}: incaricato mancante."))
            elif "," in incaricato or re.search(r"\b(intero\s+gruppo|tutti|team)\b", incaricato, re.IGNORECASE):
                findings.append(Finding(
                    rel_path, line, sev_backlog, "G-TPL-09",
                    f"{dec_id}: assegnare un solo incaricato individuale (trovato: '{incaricato}')."
                ))

            if not re.match(r"^\d{4}-\d{2}-\d{2}$", scadenza):
                findings.append(Finding(
                    rel_path, line, sev_backlog, "G-TPL-09",
                    f"{dec_id}: scadenza mancante o non in formato 'AAAA-MM-GG' (trovato: '{scadenza}')."
                ))

            if "#issue(" not in issue_col:
                findings.append(Finding(
                    rel_path, line, "WARNING", "G-TPL-09",
                    f"{dec_id}: manca il riferimento '#issue(<id>)' nella colonna Issue."
                ))

    return findings


def build_clean_prose_lines(text: str) -> list[tuple[int, str, str]]:
    """
    Restituisce triple (numero_riga, testo_per_grammatica, testo_per_ortografia)
    rimuovendo codice Typst tecnico, commenti e blocchi #show/#import.
    """
    lines = text.splitlines()
    cleaned: list[tuple[int, str, str]] = []
    in_code_block = False
    skip_paren_depth = 0

    for lineno, raw_line in enumerate(lines, start=1):
        stripped = raw_line.strip()

        if stripped.startswith("```"):
            in_code_block = not in_code_block
            continue
        if in_code_block:
            continue

        # Salta commenti e import
        if stripped.startswith("//") or stripped.startswith("#import"):
            continue

        # Salta blocco #show: verbale.with(...) o #let ...
        if skip_paren_depth == 0 and re.match(r"^#(show|set|let|pagebreak|v|h|outline)\b", stripped):
            skip_paren_depth = raw_line.count("(") - raw_line.count(")")
            continue
        if skip_paren_depth > 0:
            skip_paren_depth += raw_line.count("(") - raw_line.count(")")
            if skip_paren_depth <= 0:
                skip_paren_depth = 0
            continue

        # Rimuovi commenti inline //
        line = re.sub(r"//.*$", "", raw_line)
        # Salta righe puramente di attributi table(...) o chiusura blocco table
        if re.match(r"^\s*(?:columns:|stroke:|inset:|fill:|align:|#table\(|#set\s|#text\(|\)\s*$|\]\s*,?\s*$)", line):
            continue

        # Versione per regole grammaticali: sostituisce entità inline con segnaposto compatto
        # e rimuove chiamate Typst table.cell(...) senza creare spazi spuri prima di , o ;
        gram_line = re.sub(r"table\.(cell|header|footer)\([^)]*\)", "", line)
        gram_line = re.sub(r"#(text|link)\([^)]*\)", "", gram_line)
        gram_line = re.sub(r"#issue\(\d+\)", "ISSUE", gram_line)
        gram_line = re.sub(r"#super\[[^\]]*\]", "", gram_line)
        gram_line = re.sub(r"`[^`]*`", "CODE", gram_line)
        gram_line = re.sub(r"https?://\S+", "URL", gram_line)
        # Rimuovi delimitatori celle di tabella Typst "[...], [...]" -> "... ..."
        gram_line = re.sub(r"\]\s*,\s*\[", "  ", gram_line)
        gram_line = re.sub(r"^\s*\[|\],?\s*$", "", gram_line)
        gram_line = re.sub(r"^\s*[=+\-*]+\s+", "", gram_line)

        # Versione per aspell: estrae solo testo naturale
        spell_line = re.sub(r"table\.(cell|header|footer)\([^)]*\)", " ", line)
        spell_line = re.sub(r"#(text|link)\([^)]*\)", " ", spell_line)
        spell_line = re.sub(r"#issue\(\d+\)", " ", spell_line)
        spell_line = re.sub(r"#super\[[^\]]*\]", " ", spell_line)
        spell_line = re.sub(r"`[^`]*`", " ", spell_line)
        spell_line = re.sub(r"https?://\S+", " ", spell_line)
        spell_line = re.sub(r"\[[A-Za-z]{1,4}_[0-9]{4}-[0-9]{2}-[0-9]{2}\.D\d+\]", " ", spell_line)
        spell_line = re.sub(r"\b\d{4}-\d{2}-\d{2}\b", " ", spell_line)
        spell_line = re.sub(r"\b\d{1,2}\.\d{2}\b", " ", spell_line)
        spell_line = re.sub(r"^\s*[=+\-*]+\s+", "", spell_line)
        spell_line = spell_line.replace("\\_", " ").replace("\\#", " ")
        spell_line = re.sub(r"[#*\[\](){}|<>]", " ", spell_line)

        cleaned.append((lineno, gram_line, spell_line))

    return cleaned


def load_whitelist(root_dir: str) -> set[str]:
    whitelist: set[str] = set()
    wl_path = os.path.join(root_dir, ".github", "scripts", "spellcheck_whitelist.txt")
    if os.path.isfile(wl_path):
        with open(wl_path, "r", encoding="utf-8") as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#"):
                    for token in re.findall(r"[A-Za-zÀ-ÖØ-öø-ÿ0-9_-]+", line):
                        whitelist.add(token.lower())

    gloss_path = os.path.join(root_dir, "RTB", "glossario.yml")
    if os.path.isfile(gloss_path):
        with open(gloss_path, "r", encoding="utf-8") as f:
            for line in f:
                m = re.match(r"^\s*-\s*termine:\s*(.+)$", line)
                if m:
                    for token in re.findall(r"[A-Za-zÀ-ÖØ-öø-ÿ0-9_-]+", m.group(1)):
                        whitelist.add(token.lower())

    return whitelist


def run_aspell(words_with_lines: list[tuple[int, str]], whitelist: set[str]) -> list[tuple[int, str]]:
    """Verifica parole uniche con aspell -l it; restituisce (riga, parola_sospetta)."""
    if not words_with_lines or not shutil.which("aspell"):
        return []

    unique_words = sorted({w for _, w in words_with_lines if w.lower() not in whitelist})
    if not unique_words:
        return []

    try:
        res = subprocess.run(
            ["aspell", "-l", "it", "list"],
            input="\n".join(unique_words),
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            check=False,
        )
    except Exception:
        return []

    if res.returncode != 0:
        return []

    flagged = {w.strip().lower() for w in res.stdout.splitlines() if w.strip()}
    results: list[tuple[int, str]] = []
    seen_per_line: set[tuple[int, str]] = set()
    for lineno, word in words_with_lines:
        lw = word.lower()
        if lw in flagged and lw not in whitelist and (lineno, lw) not in seen_per_line:
            seen_per_line.add((lineno, lw))
            results.append((lineno, word))
    return results


def check_grammar_and_spelling(
    rel_path: str,
    text: str,
    whitelist: set[str],
    strict_spelling: bool = False,
) -> list[Finding]:
    findings: list[Finding] = []
    prose_lines = build_clean_prose_lines(text)
    spell_candidates: list[tuple[int, str]] = []

    for lineno, gram_line, spell_line in prose_lines:
        # Regole grammaticali / tipografiche deterministiche
        for code, sev, pat, msg_fn in GRAMMAR_RULES:
            for m in pat.finditer(gram_line):
                findings.append(Finding(rel_path, lineno, sev, code, msg_fn(m)))

        # Estrai parole alfabetiche (incluse forme elise con apostrofo, ignorando elisioni davanti a numeri es. all'11)
        for wm in re.finditer(r"\b([A-Za-zÀ-ÖØ-öø-ÿ]{2,}(?:'[A-Za-zÀ-ÖØ-öø-ÿ0-9]+)?)\b", spell_line):
            word = wm.group(1)
            if "'" in word and any(ch.isdigit() for ch in word.split("'", 1)[1]):
                continue
            if word.isupper() and len(word) <= 6:
                continue
            spell_candidates.append((lineno, word))

    aspell_available = bool(shutil.which("aspell"))
    if aspell_available:
        spell_sev = "ERROR" if strict_spelling else "WARNING"
        for lineno, word in run_aspell(spell_candidates, whitelist):
            findings.append(Finding(
                rel_path, lineno, spell_sev, "G-SPELL-01",
                f"Possibile refuso ortografico: '{word}' (se termine valido, aggiungerlo a spellcheck_whitelist.txt)."
            ))

    return findings


def emit_github_outputs(reports: list[FileReport], summary_path: str | None) -> None:
    is_gh = os.environ.get("GITHUB_ACTIONS") == "true"

    if is_gh:
        for rep in reports:
            for f in rep.findings:
                level = "error" if f.severity == "ERROR" else "warning"
                print(f"::{level} file={f.file},line={f.line}::[{f.code}] {f.message}")

    target_summary = summary_path or os.environ.get("GITHUB_STEP_SUMMARY")
    if target_summary:
        lines = [
            "## Gate Qualita Verbali (Template & Refusi)",
            "",
            "| Verbale | Esito | Errori | Warning |",
            "| :--- | :---: | :---: | :---: |",
        ]
        for rep in reports:
            status = "FAIL" if rep.errors else ("PASS (con warning)" if rep.warnings else "PASS")
            lines.append(f"| `{rep.rel_path}` | {status} | {len(rep.errors)} | {len(rep.warnings)} |")

        all_findings = [f for rep in reports for f in rep.findings]
        if all_findings:
            lines.extend(["", "### Dettaglio segnalazioni", ""])
            for f in all_findings:
                lines.append(f"- **{f.severity}** `{f.file}:{f.line}` (`{f.code}`): {f.message}")

        with open(target_summary, "a", encoding="utf-8") as sf:
            sf.write("\n".join(lines) + "\n")


def main() -> int:
    parser = argparse.ArgumentParser(description="Gate automatico sui verbali (template + refusi).")
    parser.add_argument("--root-dir", default=".", help="Root directory del repository")
    parser.add_argument("--files", nargs="*", help="File .typ specifici da controllare")
    parser.add_argument("--include-candidatura", action="store_true", help="Include anche i verbali di Candidatura")
    parser.add_argument("--strict-spelling", action="store_true", help="Rende bloccanti anche i possibili refusi segnalati da aspell")
    parser.add_argument("--summary-md", default=None, help="Percorso opzionale per salvare il report Markdown")
    args = parser.parse_args()

    root_dir = os.path.abspath(args.root_dir)
    whitelist = load_whitelist(root_dir)

    if args.files:
        target_files = [os.path.abspath(f) for f in args.files]
    else:
        target_files = find_verbali_files(root_dir, include_candidatura=args.include_candidatura)

    print("=" * 60)
    print(" RickandCommit — Gate Verbali (Template & Refusi)")
    print(f" Aspell italiano: {'ATTIVO' if shutil.which('aspell') else 'NON PRESENTE (solo regole deterministiche)'}")
    print("=" * 60)

    if not target_files:
        print("[INFO] Nessun verbale RTB/PB (.typ) da verificare.")
        return 0

    reports: list[FileReport] = []
    for path in target_files:
        rel_path = os.path.relpath(path, root_dir)
        with open(path, "r", encoding="utf-8") as fh:
            text = fh.read()

        findings = []
        findings.extend(check_template_and_structure(rel_path, text))
        findings.extend(check_grammar_and_spelling(rel_path, text, whitelist, strict_spelling=args.strict_spelling))
        findings.sort(key=lambda x: (0 if x.severity == "ERROR" else 1, x.line))
        reports.append(FileReport(rel_path=rel_path, findings=findings))

    total_errors = sum(len(r.errors) for r in reports)
    total_warnings = sum(len(r.warnings) for r in reports)

    for rep in reports:
        status = "FAIL" if rep.errors else ("WARN" if rep.warnings else "OK")
        print(f"[{status}] {rep.rel_path} (errori={len(rep.errors)}, warning={len(rep.warnings)})")
        for f in rep.findings:
            print(f"    L{f.line:<4} [{f.severity}] [{f.code}] {f.message}")

    emit_github_outputs(reports, args.summary_md)

    print("-" * 60)
    print(f"Totale: {len(reports)} verbali analizzati | {total_errors} errori | {total_warnings} warning")
    return 1 if total_errors > 0 else 0


if __name__ == "__main__":
    sys.exit(main())
