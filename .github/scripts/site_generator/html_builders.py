"""
html_builders.py — Costruzione di navbar, diapositive, sostituzione dei marker
dinamici e aggiornamento della pagina del glossario.
"""

import os
import re

from site_generator.phases import PHASE_META


SVG_SLIDE_ICON = (
    '<svg class="slide-h-open-icon" viewBox="0 0 16 16" width="14" height="14" fill="currentColor" aria-hidden="true">'
    '<path fill-rule="evenodd" d="M4.25 2A2.25 2.25 0 002 4.25v7.5A2.25 2.25 0 004.25 14h7.5A2.25 2.25 0 0014 11.75V8.5a.75.75 0 00-1.5 0v3.25a.75.75 0 01-.75.75h-7.5a.75.75 0 01-.75-.75v-7.5a.75.75 0 01.75-.75H7.5a.75.75 0 000-1.5H4.25zM10.25 2a.75.75 0 000 1.5h2.44L6.97 9.22a.75.75 0 101.06 1.06L13.75 4.56v2.44a.75.75 0 001.5 0V2.75A.75.75 0 0014.5 2h-4.25z"/>'
    '</svg>'
)


def build_navbar_html(active_phase: str, archived_phases: list[str], prefix: str = "") -> str:
    """Genera i collegamenti della barra di navigazione dinamica."""
    active_title = PHASE_META[active_phase]["tag"]
    glossario_href = f"{prefix}glossario/glossario.html" if not prefix else "glossario.html"

    links = [
        f'          <li>\n            <a href="{prefix}#{active_phase}" class="nav-item-link" data-section="{active_phase}">{active_title}</a>\n          </li>',
        f'          <li>\n            <a href="{prefix}#diapositive" class="nav-item-link" data-section="diapositive">Diapositive</a>\n          </li>',
        f'          <li>\n            <a href="./glossario/glossario.html" target="_blank" rel="noopener noreferrer" class="nav-item-link" data-section="glossario">Glossario</a>\n          </li>',
    ]
    if archived_phases:
        links.append(
            f'          <li>\n            <a href="{prefix}#archivio" class="nav-item-link" data-section="archivio">Archivio</a>\n          </li>'
        )
    links.append(
        f'          <li>\n            <a href="{prefix}#about" class="nav-item-link" data-section="about">About</a>\n          </li>'
    )
    links_html = "\n".join(links)

    return (
        '      <nav class="nav-menu-wrapper" id="navWrapper" aria-label="Navigazione sezioni">\n'
        '        <div class="nav-simple-underline" id="navUnderline"></div>\n'
        '        <ul class="nav-menu" id="navMenu">\n'
        f'{links_html}\n'
        '        </ul>\n'
        '      </nav>'
    )


def build_diapositive_html(slides: list[dict]) -> str:
    """Costruisce le card HTML delle presentazioni / diari di bordo ordinate LIFO."""
    if not slides:
        return '            <!-- Nessun diario di bordo presente al momento -->'

    lines = []
    for item in slides:
        rel_pdf = f"Diapositive/{item['filename']}"
        preview_img = f"assets/diapositive/ddb_{item['date']}_preview.png"
        display_title = f"Diario di Bordo {item['date']}"

        card = (
            f'            <a href="{rel_pdf}" target="_blank" rel="noopener noreferrer" class="slide-h-card" aria-label="Apri PDF del {display_title}">\n'
            f'              <div class="slide-h-preview">\n'
            f'                <img src="{preview_img}" alt="Anteprima slide {display_title}" class="slide-h-img" loading="lazy">\n'
            f'              </div>\n\n'
            f'              <div class="slide-h-body">\n'
            f'                <div class="slide-h-header">\n'
            f'                  <h4 class="slide-h-title">{display_title}</h4>\n'
            f'                  {SVG_SLIDE_ICON}\n'
            f'                </div>\n'
            f'                <p class="slide-h-desc">\n'
            f'                  Retrospettiva e diario di bordo periodico dell\'incontro di avanzamento.\n'
            f'                </p>\n'
            f'              </div>\n'
            f'            </a>'
        )
        lines.append(card)

    return "\n".join(lines)


def update_section(content: str, marker_name: str, new_html: str) -> str:
    """Sostituisce il blocco delimitato da marker dinamici con il nuovo HTML."""
    start_tag = f"<!-- DYNAMIC:{marker_name}_START -->"
    end_tag = f"<!-- DYNAMIC:{marker_name}_END -->"
    pattern = re.compile(rf"{re.escape(start_tag)}.*?{re.escape(end_tag)}", re.DOTALL)

    if pattern.search(content):
        return pattern.sub(f"{start_tag}\n{new_html}\n      {end_tag}", content)
    else:
        print(f"[WARN] Marker non trovato: {start_tag} ... {end_tag}")
        return content


def update_glossario_page(
    site_dir: str,
    last_update_html: str,
    active_phase: str | None = None,
    archived_phases: list[str] | None = None,
) -> None:
    """Aggiorna navbar (se presente) e timestamp di rilascio in glossario.html."""
    glossario_candidates = [
        os.path.join(site_dir, "glossario", "glossario.html"),
        os.path.join(site_dir, "glossario.html"),
    ]
    glossario_path = next((p for p in glossario_candidates if os.path.isfile(p)), None)
    if not glossario_path:
        return

    with open(glossario_path, "r", encoding="utf-8") as f:
        glossario_html = f.read()

    if active_phase is not None and archived_phases is not None and "<!-- DYNAMIC:NAVBAR_START -->" in glossario_html:
        is_nested = os.path.basename(os.path.dirname(glossario_path)) == "glossario"
        prefix = "../index.html" if is_nested else "index.html"
        navbar_html = build_navbar_html(active_phase, archived_phases, prefix=prefix)
        glossario_html = update_section(glossario_html, "NAVBAR", navbar_html)

    glossario_html = update_section(glossario_html, "LAST_UPDATE", last_update_html)

    with open(glossario_path, "w", encoding="utf-8") as f:
        f.write(glossario_html)

    print(f"[*] Glossario aggiornato con successo: {glossario_path}")