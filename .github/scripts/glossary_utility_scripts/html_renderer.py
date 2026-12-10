"""
html_renderer.py — Generazione dei frammenti HTML (barra A-Z, voci glossario)
e scrittura di glossario.html statico.
"""

from __future__ import annotations

import html
import os
import re

from glossary_utility_scripts.parser import GlossaryEntry, sort_key


def _format_definition_html(definition: str) -> str:
    """Converte una definizione testuale in HTML sicuro preservando paragrafi e `code`."""
    paragraphs = [p.strip() for p in re.split(r"\n\s*\n", definition.strip()) if p.strip()]
    if not paragraphs:
        return "<p>Definizione in fase di redazione.</p>"

    html_parts: list[str] = []
    for para in paragraphs:
        escaped = html.escape(para)
        escaped = re.sub(r"`([^`]+)`", r"<code>\1</code>", escaped)
        escaped = escaped.replace("\n", "<br>")
        html_parts.append(f"<p>{escaped}</p>")
    return "\n              ".join(html_parts)


def build_glossary_html_fragments(entries: list[GlossaryEntry]) -> tuple[str, str, str]:
    """
    Costruisce:
    1. meta_html (badge totale termini)
    2. alpha_html (barra alfabetica A-Z)
    3. sections_html (sezioni A-Z con voci leggibili)
    """
    sorted_entries = sorted(entries, key=lambda e: sort_key(e.primary_term))
    total = len(sorted_entries)
    label_terms = "1 termine" if total == 1 else f"{total} termini"
    meta_html = f'          <span class="doc-format-label" id="glossaryTotalBadge">{html.escape(label_terms)}</span>'

    grouped: dict[str, list[GlossaryEntry]] = {}
    for entry in sorted_entries:
        key = sort_key(entry.primary_term)
        first_char = key[0].upper() if key and key[0].isalpha() else "#"
        grouped.setdefault(first_char, []).append(entry)

    alphabet = list("ABCDEFGHIJKLMNOPQRSTUVWXYZ") + ["#"]
    alpha_buttons = [
        '          <button type="button" class="glossary-alpha-btn is-active" data-letter="ALL">Tutti</button>'
    ]
    for letter in alphabet:
        has_terms = letter in grouped
        disabled_attr = "" if has_terms else " disabled"
        alpha_buttons.append(
            f'          <button type="button" class="glossary-alpha-btn" data-letter="{letter}"{disabled_attr}>{letter}</button>'
        )
    alpha_html = (
        '        <div class="glossary-alpha-bar" role="navigation" aria-label="Indice alfabetico glossario">\n'
        + "\n".join(alpha_buttons)
        + "\n        </div>"
    )

    if not sorted_entries:
        sections_html = '        <p class="glossary-empty-note">Nessun termine presente nel glossario.</p>'
        return meta_html, alpha_html, sections_html

    sections: list[str] = []
    for letter in alphabet:
        if letter not in grouped:
            continue
        sec_id = "sec-other" if letter == "#" else f"sec-{letter.lower()}"
        items_html: list[str] = []
        for item in grouped[letter]:
            aliases_html = ""
            if item.aliases:
                alias_badges = " ".join(
                    f'<span class="glossary-alias-badge">{html.escape(a)}</span>' for a in item.aliases
                )
                aliases_html = f'\n                <div class="glossary-aliases" aria-label="Alias">{alias_badges}</div>'

            def_html = _format_definition_html(item.definition)
            search_blob = html.escape(" ".join(item.all_forms + [item.definition]).lower())
            anchor_id = html.escape(item.anchor)

            entry_html = (
                f'          <article id="{anchor_id}" class="glossary-item" data-term="{html.escape(item.primary_term.lower())}" data-search="{search_blob}">\n'
                f'            <div class="glossary-item-meta">\n'
                f'              <div class="glossary-item-heading">\n'
                f'                <h3 class="glossary-term-title"><a class="glossary-term-link" href="#{anchor_id}">{html.escape(item.primary_term)}</a></h3>\n'
                f'                <button type="button" class="glossary-copy-link" data-anchor="#{anchor_id}" aria-label="Copia link diretto a {html.escape(item.primary_term)}" title="Copia link diretto">#</button>\n'
                f'              </div>{aliases_html}\n'
                f'            </div>\n'
                f'            <div class="glossary-item-body">\n'
                f'              {def_html}\n'
                f'            </div>\n'
                f'          </article>'
            )
            items_html.append(entry_html)

        section = (
            f'        <section id="{sec_id}" class="glossary-letter-section" data-letter="{letter}">\n'
            f'          <div class="subsection-header glossary-letter-header">\n'
            f'            <h2 class="subsection-title glossary-letter-title">{letter}</h2>\n'
            f'            <span class="doc-format-label glossary-letter-count">{len(items_html)}</span>\n'
            f'          </div>\n'
            f'          <div class="glossary-items-list">\n'
            + "\n".join(items_html)
            + '\n          </div>\n'
            f'        </section>'
        )
        sections.append(section)

    return meta_html, alpha_html, "\n\n".join(sections)


def _replace_marker(content: str, marker: str, replacement: str) -> str:
    start_tag = f"<!-- DYNAMIC:{marker}_START -->"
    end_tag = f"<!-- DYNAMIC:{marker}_END -->"
    pattern = re.compile(rf"{re.escape(start_tag)}.*?{re.escape(end_tag)}", re.DOTALL)
    if pattern.search(content):
        return pattern.sub(f"{start_tag}\n{replacement}\n          {end_tag}", content)
    return content


def render_glossary_html(entries: list[GlossaryEntry], template_path: str | None = None) -> str:
    """Genera il documento HTML completo del glossario a partire dal template o da una base pulita."""
    if template_path and os.path.isfile(template_path):
        with open(template_path, "r", encoding="utf-8") as f:
            doc = f.read()
    else:
        doc = """<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Glossario · RickandCommit</title>
  <link rel="stylesheet" href="../style.css">
  <link rel="stylesheet" href="./style/glossario.css">
</head>
<body>
  <header class="site-header" id="siteHeader">
    <div class="nav-container">
      <a href="../index.html" class="nav-brand" aria-label="Torna alla home">
        <span class="brand-name">RickandCommit</span>
      </a>
      <!-- DYNAMIC:NAVBAR_START -->
      <!-- DYNAMIC:NAVBAR_END -->
    </div>
  </header>
  <main>
    <div class="content-container">
      <section class="hero-section glossary-hero">
        <div class="hero-content">
          <h1 class="hero-main-title">Glossario di Progetto <span class="hero-title-accent">Terminologia Ufficiale</span></h1>
        </div>
        <div class="glossary-hero-actions">
          <!-- DYNAMIC:GLOSSARIO_META_START -->
          <!-- DYNAMIC:GLOSSARIO_META_END -->
        </div>
      </section>
      <section class="glossary-toolbar" aria-label="Filtri glossario">
        <div class="glossary-search-row">
          <input id="glossarySearch" type="search" class="glossary-search-input" placeholder="Cerca termine, acronimo o definizione ( / )" autocomplete="off">
          <output id="glossaryCount" class="doc-format-label" for="glossarySearch" aria-live="polite"></output>
        </div>
        <!-- DYNAMIC:GLOSSARIO_ALPHA_START -->
        <!-- DYNAMIC:GLOSSARIO_ALPHA_END -->
      </section>
      <div id="glossaryResults">
        <!-- DYNAMIC:GLOSSARIO_START -->
        <!-- DYNAMIC:GLOSSARIO_END -->
      </div>
    </div>
  </main>
  <footer class="site-footer" id="contatti">
    <div class="content-container">
      <!-- DYNAMIC:LAST_UPDATE_START -->
      <!-- DYNAMIC:LAST_UPDATE_END -->
    </div>
  </footer>
  <script src="../script/pageInteraction.js"></script>
  <script src="glossario.js"></script>
</body>
</html>
"""

    meta_html, alpha_html, sections_html = build_glossary_html_fragments(entries)
    doc = _replace_marker(doc, "GLOSSARIO_META", meta_html)
    doc = _replace_marker(doc, "GLOSSARIO_ALPHA", alpha_html)
    doc = _replace_marker(doc, "GLOSSARIO", sections_html)
    return doc


def write_glossary_outputs(root_dir: str, site_dir: str | None, entries: list[GlossaryEntry]) -> list[str]:
    """Scrive glossario.html nelle destinazioni del sito configurate."""
    template_candidates = [
        os.path.join(root_dir, ".github", "site", "glossario", "glossario.html"),
        os.path.join(root_dir, "glossario.html"),
    ]
    template_path = next((p for p in template_candidates if os.path.isfile(p)), None)
    rendered = render_glossary_html(entries, template_path=template_path)

    targets: list[str] = []
    candidate_dirs = [os.path.join(root_dir, ".github", "site", "glossario")]
    if site_dir:
        candidate_dirs.append(os.path.join(site_dir, "glossario"))
        candidate_dirs.append(os.path.join(site_dir, "glossario.html"))

    for t in candidate_dirs:
        if t.endswith(".html"):
            os.makedirs(os.path.dirname(t), exist_ok=True)
            out_file = t
        else:
            os.makedirs(t, exist_ok=True)
            out_file = os.path.join(t, "glossario.html")

        abs_out = os.path.abspath(out_file)
        if abs_out not in {os.path.abspath(x) for x in targets}:
            with open(out_file, "w", encoding="utf-8") as f:
                f.write(rendered)
            targets.append(out_file)

    return targets