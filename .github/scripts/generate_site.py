#!/usr/bin/env python3
"""
generate_site.py — Generatore dinamico del sito di documentazione RickandCommit.
Scansiona i PDF dei documenti, verbali e diari di bordo, genera le anteprime
ad alta risoluzione della prima pagina, compila le card HTML e gestisce la
progressione a pila delle fasi di progetto (Candidatura > RTB > PB) spostando
le fasi concluse in una sezione Archivio (nascosta finché vuota).
"""

import os
import sys
import argparse
from datetime import datetime

from site_generator.metadata import extract_metadata_from_pdf, list_documents_in_dirs
from site_generator.previews import render_pdf_first_page
from site_generator.phases import (
    build_archive_section,
    build_phase_section,
    detect_active_phase,
)
from site_generator.html_builders import (
    build_diapositive_html,
    build_navbar_html,
    update_glossario_page,
    update_section,
)


def generate(site_dir: str, root_dir: str, phase_override: str | None = None):
    """Funzione principale di scansione, rendering anteprime e compilazione index.html."""
    print("[*] Avvio generatore dinamico sito RickandCommit...")
    print(f"[*] Root dir: {os.path.abspath(root_dir)}")
    print(f"[*] Site dir: {os.path.abspath(site_dir)}")

    index_html_path = os.path.join(site_dir, "index.html")
    if not os.path.isfile(index_html_path):
        print(f"ERRORE: {index_html_path} non trovato!")
        sys.exit(1)

    with open(index_html_path, "r", encoding="utf-8") as f:
        html_content = f.read()

    # 1. Rilevamento della fase attiva di progetto (Pila: Candidatura > RTB > PB)
    active_phase, archived_phases = detect_active_phase(root_dir, phase_override)
    print(f"[*] Fase attiva di progetto: {active_phase.upper()}")
    if archived_phases:
        print(f"[*] Fasi archiviate: {[p.upper() for p in archived_phases]}")
    else:
        print("[*] Nessuna fase archiviata (fase iniziale del progetto).")

    # 2. Aggiornamento Navbar dinamica
    navbar_html = build_navbar_html(active_phase, archived_phases)
    html_content = update_section(html_content, "NAVBAR", navbar_html)

    # 3. Costruzione della sezione attiva (in cima alla pila)
    active_section_html = build_phase_section(active_phase, site_dir, root_dir, is_archived=False)
    html_content = update_section(html_content, "ACTIVE_PHASE", active_section_html)

    # 4. Costruzione della sezione Archivio (vuota e nascosta se nessuna fase archiviata)
    archive_section_html = build_archive_section(archived_phases, site_dir, root_dir)
    html_content = update_section(html_content, "ARCHIVIO", archive_section_html)

    # 5. Diapositive / Diari di Bordo
    slide_dirs = [os.path.join(site_dir, "Diapositive"), os.path.join(root_dir, "Diapositive")]
    slide_files = list_documents_in_dirs(slide_dirs)
    slides_meta = []
    assets_diap_dir = os.path.join(site_dir, "assets", "diapositive")
    os.makedirs(assets_diap_dir, exist_ok=True)

    for p in slide_files:
        if not p.endswith(".pdf"):
            continue
        meta = extract_metadata_from_pdf(p)
        slides_meta.append(meta)
        preview_out = os.path.join(assets_diap_dir, f"ddb_{meta['date']}_preview.png")
        if render_pdf_first_page(p, preview_out):
            print(f"    [+] Generata anteprima slide: {preview_out}")

    slides_meta.sort(key=lambda x: x["date"], reverse=True)
    html_content = update_section(html_content, "DIAPOSITIVE", build_diapositive_html(slides_meta))

    # 6. Timestamp di rilascio nel footer
    now_str = datetime.now().strftime("%d/%m/%Y")
    last_update_html = (
        f'        <div class="footer-bottom-bar">\n'
        f'          <span class="footer-updated-badge">Ultimo aggiornamento: {now_str}</span>\n'
        f'        </div>'
    )
    html_content = update_section(html_content, "LAST_UPDATE", last_update_html)

    # Scrittura di index.html modificato
    with open(index_html_path, "w", encoding="utf-8") as f:
        f.write(html_content)

    # 7. Aggiornamento navbar e timestamp in glossario.html (se presente)
    update_glossario_page(
        site_dir,
        last_update_html,
        active_phase=active_phase,
        archived_phases=archived_phases,
    )

    print(f"[*] Sito aggiornato con successo: {index_html_path}")


def main():
    parser = argparse.ArgumentParser(description="Generatore dinamico sito RickandCommit.")
    parser.add_argument("--site-dir", default=None, help="Directory del sito (default: _site o .github/site)")
    parser.add_argument("--root-dir", default=".", help="Root directory del repository (default: .)")
    parser.add_argument("--phase", default=None, choices=["auto", "candidatura", "rtb", "pb"], help="Fase attiva del progetto")
    parser.add_argument("--update-source", action="store_true", help="Aggiorna anche i sorgenti in .github/site")
    args = parser.parse_args()

    root_dir = os.path.abspath(args.root_dir)
    site_dir = args.site_dir
    phase_override = None if args.phase == "auto" else args.phase

    if not site_dir:
        candidate_site = os.path.join(root_dir, "_site")
        if os.path.isdir(candidate_site):
            site_dir = candidate_site
        else:
            site_dir = os.path.join(root_dir, ".github", "site")

    generate(site_dir, root_dir, phase_override=phase_override)

    if args.update_source:
        src_site = os.path.join(root_dir, ".github", "site")
        if os.path.abspath(src_site) != os.path.abspath(site_dir):
            print(f"[*] Sincronizzazione sorgenti in {src_site}...")
            generate(src_site, root_dir, phase_override=phase_override)


if __name__ == "__main__":
    main()