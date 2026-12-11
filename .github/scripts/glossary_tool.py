#!/usr/bin/env python3
"""
glossary_tool.py — Entrypoint CLI per validazione, marcatura e generazione
del Glossario di progetto (delegato al package `glossary_utility_scripts`).
"""

from __future__ import annotations

import argparse
import os
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
if SCRIPT_DIR not in sys.path:
    sys.path.insert(0, SCRIPT_DIR)

from glossary_utility_scripts.html_renderer import write_glossary_outputs
from glossary_utility_scripts.parser import parse_glossary_yaml
from glossary_utility_scripts.typst_marker import validate_and_analyze_glossary


def main() -> None:
    parser = argparse.ArgumentParser(description="Strumento di validazione, marcatura e generazione del Glossario.")
    parser.add_argument("--root-dir", default=".", help="Root directory del repository (default: .)")
    parser.add_argument("--site-dir", default=None, help="Directory di build del sito (es. _site)")
    parser.add_argument("--glossary-file", default=None, help="Percorso a glossario.yml (default: <root-dir>/RTB/glossario.yml)")
    parser.add_argument("--check", action="store_true", help="Verifica glossario e marcature nei .typ (esce con errore se ci sono problemi)")
    parser.add_argument("--apply", action="store_true", help="Applica automaticamente `termine#super[G]` alla prima occorrenza utile nei .typ")
    parser.add_argument("--generate-html", action="store_true", help="Genera glossario.html statico con indice A-Z e ricerca live")
    parser.add_argument("--strict-unused", action="store_true", help="Segnala come errore anche i termini non usati nei .typ")
    args = parser.parse_args()

    root_dir = os.path.abspath(args.root_dir)
    glossary_path = args.glossary_file or os.path.join(root_dir, "RTB", "glossario.yml")

    if not os.path.isfile(glossary_path):
        print(f"[INFO] Glossario YAML non trovato in {glossary_path}. Nulla da elaborare.")
        sys.exit(0)

    entries = parse_glossary_yaml(glossary_path)
    report = validate_and_analyze_glossary(root_dir, entries, apply_changes=args.apply)

    print(f"[*] Termini caricati da {os.path.relpath(glossary_path, root_dir)}: {len(entries)}")
    if report.duplicates:
        print("[ERROR] Duplicati rilevati nel glossario:")
        for d in report.duplicates:
            print(f"    - {d}")

    if report.out_of_order:
        print("[ERROR] Termini fuori ordine alfabetico:")
        for prev_t, curr_t in report.out_of_order:
            print(f"    - '{prev_t}' precede '{curr_t}'")

    if report.unused_terms:
        level = "ERROR" if args.strict_unused else "WARN"
        print(f"[{level}] Termini non citati nei file .typ:")
        for u in report.unused_terms:
            print(f"    - {u}")

    if args.apply and report.applied_replacements:
        print(f"[*] Marcature applicate ({len(report.applied_replacements)}):")
        for rel_p, ln, desc in report.applied_replacements:
            print(f"    - {rel_p}:{ln} -> {desc}")

    if not args.apply and report.missing_markings:
        print(f"[WARN] Prime occorrenze non ancora marcate con #super[G] ({len(report.missing_markings)}):")
        for rel_p, ln, matched in report.missing_markings[:30]:
            print(f"    - {rel_p}:{ln}: '{matched}'")

    if args.generate_html or (not args.check and not args.apply):
        written = write_glossary_outputs(root_dir, args.site_dir, entries)
        for w in written:
            print(f"[*] Generato glossario HTML: {w}")

    has_errors = bool(report.duplicates or report.out_of_order or (args.strict_unused and report.unused_terms))
    if args.check and has_errors:
        sys.exit(1)


if __name__ == "__main__":
    main()