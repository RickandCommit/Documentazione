"""
phases.py — Gestione delle fasi di progetto (Candidatura > RTB > PB),
versionamento nello staging e costruzione delle sezioni HTML e archivio.
"""

import os
import re
import shutil

from site_generator.metadata import (
    extract_metadata,
    extract_metadata_from_pdf,
    extract_metadata_from_typ,
    find_pdf_in_dirs,
    list_documents_in_dirs,
)
from site_generator.previews import render_pdf_first_page


PHASE_ORDER = ["candidatura", "rtb", "pb"]

PHASE_META = {
    "candidatura": {
        "title": "Candidatura",
        "tag": "Candidatura",
        "folder": "Candidatura",
        "subtitle": "Documentazione formale per la candidatura all'assegnazione dei capitolati d'appalto.",
    },
    "rtb": {
        "title": "Requirements and Technology Baseline (RTB)",
        "tag": "RTB",
        "folder": "RTB",
        "subtitle": "Documentazione formale e verbali relativi alla Requirements and Technology Baseline (RTB).",
    },
    "pb": {
        "title": "Product Baseline (PB)",
        "tag": "PB",
        "folder": "PB",
        "subtitle": "Documentazione formale, manuali e verbali relativi alla Product Baseline (PB).",
    },
}

SVG_DOC_ICON = (
    '<svg class="doc-open-icon" viewBox="0 0 16 16" width="14" height="14" fill="currentColor" aria-hidden="true">'
    '<path fill-rule="evenodd" d="M4.25 2A2.25 2.25 0 002 4.25v7.5A2.25 2.25 0 004.25 14h7.5A2.25 2.25 0 0014 11.75V8.5a.75.75 0 00-1.5 0v3.25a.75.75 0 01-.75.75h-7.5a.75.75 0 01-.75-.75v-7.5a.75.75 0 01.75-.75H7.5a.75.75 0 000-1.5H4.25zM10.25 2a.75.75 0 000 1.5h2.44L6.97 9.22a.75.75 0 101.06 1.06L13.75 4.56v2.44a.75.75 0 001.5 0V2.75A.75.75 0 0014.5 2h-4.25z"/>'
    '</svg>'
)

SVG_VERBALE_ICON = (
    '<svg class="verbale-row-icon" viewBox="0 0 16 16" width="13" height="13" fill="currentColor" aria-hidden="true">'
    '<path fill-rule="evenodd" d="M4.25 2A2.25 2.25 0 002 4.25v7.5A2.25 2.25 0 004.25 14h7.5A2.25 2.25 0 0014 11.75V8.5a.75.75 0 00-1.5 0v3.25a.75.75 0 01-.75.75h-7.5a.75.75 0 01-.75-.75v-7.5a.75.75 0 01.75-.75H7.5a.75.75 0 000-1.5H4.25zM10.25 2a.75.75 0 000 1.5h2.44L6.97 9.22a.75.75 0 101.06 1.06L13.75 4.56v2.44a.75.75 0 001.5 0V2.75A.75.75 0 0014.5 2h-4.25z"/>'
    '</svg>'
)


def _is_lettera_presentazione(name: str) -> bool:
    """Identifica la Lettera di Presentazione dal nome file o stem."""
    return bool(re.search(r"Lettera_di_Presentazione", name, re.IGNORECASE))


def _find_typ_source(phase_root: str, logical_base: str) -> str | None:
    """Individua l'eventuale sorgente Typst corrispondente al documento."""
    candidates = [
        os.path.join(phase_root, f"{logical_base}.typ"),
        os.path.join(phase_root, logical_base, f"{logical_base}.typ"),
    ]
    return next((p for p in candidates if os.path.isfile(p)), None)


def _build_lettera_featured_html(lettera_href: str, preview_rel_path: str) -> str:
    """Genera la card apicale in evidenza per la Lettera di Presentazione."""
    return (
        f'        <!-- Lettera di Presentazione -->\n'
        f'        <div class="candidatura-featured">\n'
        f'          <a href="{lettera_href}" target="_blank" rel="noopener noreferrer" class="doc-featured-card" aria-label="Apri Lettera di Presentazione PDF">\n'
        f'            <img src="{preview_rel_path}" alt="Anteprima Lettera di Presentazione" class="doc-thumb doc-thumb-lg" loading="lazy">\n'
        f'            <div class="doc-featured-main">\n'
        f'              <h3 class="doc-featured-title">Lettera di Presentazione</h3>\n'
        f'              <p class="doc-featured-desc">Contenuti della consegna e stato di avanzamento</p>\n'
        f'              <span class="doc-format-label">PDF</span>\n'
        f'            </div>\n'
        f'            <div class="doc-featured-right">\n'
        f'              {SVG_DOC_ICON}\n'
        f'            </div>\n'
        f'          </a>\n'
        f'        </div>'
    )


def detect_active_phase(root_dir: str, override_phase: str | None = None) -> tuple[str, list[str]]:
    """
    Rileva la fase attiva del progetto secondo la pila: candidatura > rtb > pb.
    Restituisce (fase_attiva, lista_fasi_archiviate).
    """
    if override_phase and override_phase.lower() in PHASE_ORDER:
        active = override_phase.lower()
    else:
        pb_dir = os.path.join(root_dir, "PB")
        rtb_dir = os.path.join(root_dir, "RTB")

        def has_content(d: str) -> bool:
            if not os.path.isdir(d):
                return False
            for _, _, files in os.walk(d):
                if any(f.endswith((".typ", ".pdf")) for f in files):
                    return True
            return False

        if has_content(pb_dir):
            active = "pb"
        elif has_content(rtb_dir):
            active = "rtb"
        else:
            active = "candidatura"

    active_idx = PHASE_ORDER.index(active)
    archived = [p for p in reversed(PHASE_ORDER[:active_idx])]

    return active, archived


def build_verbali_html(verbali_list: list[dict], phase_folder: str, subgroup: str) -> str:
    """Genera l'HTML delle card verbali ordinati LIFO."""
    if not verbali_list:
        return '<!-- Nessun verbale presente -->'

    lines = []
    for item in verbali_list:
        rel_pdf = f"{phase_folder}/Verbali/{subgroup}/{item['filename']}"
        status_suffix = " (Firmato)" if item["is_signed"] else ""
        if subgroup == "Esterni" and item["company"]:
            display_title = f"Verbale Esterno {item['company']}{status_suffix}"
        else:
            prefix = "Verbale Esterno" if subgroup == "Esterni" else "Verbale Interno"
            display_title = f"{prefix} {item['date']}{status_suffix}"

        card = (
            f'                <a href="{rel_pdf}" target="_blank" rel="noopener noreferrer" class="verbale-row-card" aria-label="Apri {display_title}">\n'
            f'                  <div class="verbale-row-left">\n'
            f'                    <span class="verbale-row-date">{item["date"]}</span>\n'
            f'                    <span class="verbale-row-title">{display_title}</span>\n'
            f'                  </div>\n'
            f'                  <div class="verbale-row-right">\n'
            f'                    <span class="doc-format-label">{item["version"]} · PDF</span>\n'
            f'                    {SVG_VERBALE_ICON}\n'
            f'                  </div>\n'
            f'                </a>'
        )
        lines.append(card)

    return "\n".join(lines)


def build_candidatura_section(site_dir: str, root_dir: str, is_archived: bool = False) -> str:
    """Costruisce la sezione HTML per la fase Candidatura."""
    search_dirs = [site_dir, os.path.join(root_dir, "Candidatura"), root_dir]
    assets_docs_dir = os.path.join(site_dir, "assets", "docs")
    candidatura_out_dir = os.path.join(site_dir, "Candidatura")
    os.makedirs(assets_docs_dir, exist_ok=True)
    os.makedirs(candidatura_out_dir, exist_ok=True)

    # 1. Lettera di Presentazione
    lettera_pdf = find_pdf_in_dirs(r".*Lettera_di_Presentazione.*\.pdf$", search_dirs)
    lettera_href = "Candidatura/2026-10-30_Lettera_di_Presentazione.pdf"
    if lettera_pdf:
        fname = os.path.basename(lettera_pdf)
        lettera_href = f"Candidatura/{fname}"
        preview_out = os.path.join(assets_docs_dir, "lettera_presentazione_preview.png")
        render_pdf_first_page(lettera_pdf, preview_out)

    lettera_block_html = _build_lettera_featured_html(
        lettera_href, "assets/docs/lettera_presentazione_preview.png"
    )

    # 2. Valutazione Capitolati
    valutazione_pdf = find_pdf_in_dirs(r".*Valutazione_dei_Capitolati.*\.pdf$", search_dirs)
    valutazione_ver = "v1.0.0"
    valutazione_href = f"Candidatura/Valutazione_dei_Capitolati_{valutazione_ver}.pdf"
    if valutazione_pdf:
        meta_val = extract_metadata_from_pdf(valutazione_pdf)
        valutazione_ver = meta_val["version"]
        target_name = f"Valutazione_dei_Capitolati_{valutazione_ver}.pdf"
        target_path = os.path.join(candidatura_out_dir, target_name)
        if os.path.abspath(valutazione_pdf) != os.path.abspath(target_path):
            try:
                shutil.copy2(valutazione_pdf, target_path)
            except Exception:
                pass
        valutazione_href = f"Candidatura/{target_name}"
        preview_out = os.path.join(assets_docs_dir, "valutazione_capitolati_preview.png")
        render_pdf_first_page(valutazione_pdf, preview_out)

    # 3. Dichiarazione Impegni
    impegni_pdf = find_pdf_in_dirs(r".*Dichiarazione_degli_Impegni.*\.pdf$", search_dirs)
    impegni_ver = "v1.0.0"
    impegni_href = f"Candidatura/Dichiarazione_degli_Impegni_{impegni_ver}.pdf"
    if impegni_pdf:
        meta_imp = extract_metadata_from_pdf(impegni_pdf)
        impegni_ver = meta_imp["version"]
        target_name = f"Dichiarazione_degli_Impegni_{impegni_ver}.pdf"
        target_path = os.path.join(candidatura_out_dir, target_name)
        if os.path.abspath(impegni_pdf) != os.path.abspath(target_path):
            try:
                shutil.copy2(impegni_pdf, target_path)
            except Exception:
                pass
        impegni_href = f"Candidatura/{target_name}"
        preview_out = os.path.join(assets_docs_dir, "preventivo_impegni_preview.png")
        render_pdf_first_page(impegni_pdf, preview_out)

    # Verbali Esterni (LIFO)
    ext_dirs = [
        os.path.join(site_dir, "Candidatura", "Verbali", "Esterni"),
        os.path.join(root_dir, "Candidatura", "Verbali", "Esterni"),
    ]
    ext_metas = [extract_metadata(p) for p in list_documents_in_dirs(ext_dirs)]
    ext_metas.sort(key=lambda x: x["date"], reverse=True)
    ext_html = build_verbali_html(ext_metas, "Candidatura", "Esterni")

    # Verbali Interni (LIFO)
    int_dirs = [
        os.path.join(site_dir, "Candidatura", "Verbali", "Interni"),
        os.path.join(root_dir, "Candidatura", "Verbali", "Interni"),
    ]
    int_metas = [extract_metadata(p) for p in list_documents_in_dirs(int_dirs)]
    int_metas.sort(key=lambda x: x["date"], reverse=True)
    int_html = build_verbali_html(int_metas, "Candidatura", "Interni")

    inner_html = (
        f'{lettera_block_html}\n\n'
        f'        <!-- Sottosezione: Documenti -->\n'
        f'        <div class="subsection-block">\n'
        f'          <div class="subsection-header">\n'
        f'            <h3 class="subsection-title">Documenti</h3>\n'
        f'          </div>\n'
        f'          <div class="docs-grid-two">\n'
        f'            <!-- 1. Valutazione dei Capitolati -->\n'
        f'            <a href="{valutazione_href}" target="_blank" rel="noopener noreferrer" class="doc-compact-card" aria-label="Apri Valutazione dei Capitolati PDF">\n'
        f'              <img src="assets/docs/valutazione_capitolati_preview.png" alt="Anteprima Valutazione dei Capitolati" class="doc-thumb" loading="lazy">\n'
        f'              <div class="doc-compact-body">\n'
        f'                <h4 class="doc-compact-title">Valutazione dei Capitolati</h4>\n'
        f'                <span class="doc-format-label">{valutazione_ver} · PDF</span>\n'
        f'              </div>\n'
        f'              <div class="doc-compact-right">\n'
        f'                {SVG_DOC_ICON}\n'
        f'              </div>\n'
        f'            </a>\n\n'
        f'            <!-- 2. Preventivo costi e assunzione impegni -->\n'
        f'            <a href="{impegni_href}" target="_blank" rel="noopener noreferrer" class="doc-compact-card" aria-label="Apri Dichiarazione impegni PDF">\n'
        f'              <img src="assets/docs/preventivo_impegni_preview.png" alt="Anteprima Dichiarazione impegni" class="doc-thumb" loading="lazy">\n'
        f'              <div class="doc-compact-body">\n'
        f'                <h4 class="doc-compact-title">Dichiarazione degli Impegni</h4>\n'
        f'                <span class="doc-format-label">{impegni_ver} · PDF</span>\n'
        f'              </div>\n'
        f'              <div class="doc-compact-right">\n'
        f'                {SVG_DOC_ICON}\n'
        f'              </div>\n'
        f'            </a>\n'
        f'          </div>\n'
        f'        </div>\n\n'
        f'        <!-- Sottosezione: Verbali -->\n'
        f'        <div class="subsection-block">\n'
        f'          <div class="subsection-header">\n'
        f'            <h3 class="subsection-title">Verbali</h3>\n'
        f'          </div>\n'
        f'          <div class="verbali-container">\n'
        f'            <!-- Verbali Esterni -->\n'
        f'            <div class="verbali-subgroup">\n'
        f'              <h4 class="verbali-subgroup-title">Verbali Esterni</h4>\n'
        f'              <div class="verbali-list">\n'
        f'{ext_html}\n'
        f'              </div>\n'
        f'            </div>\n\n'
        f'            <!-- Verbali Interni -->\n'
        f'            <div class="verbali-subgroup">\n'
        f'              <h4 class="verbali-subgroup-title">Verbali Interni</h4>\n'
        f'              <div class="verbali-list">\n'
        f'{int_html}\n'
        f'              </div>\n'
        f'            </div>\n'
        f'          </div>\n'
        f'        </div>'
    )

    meta = PHASE_META["candidatura"]
    if not is_archived:
        return (
            f'      <section id="candidatura" class="content-section">\n'
            f'        <div class="section-header-block">\n'
            f'          <h2 class="section-title">{meta["title"]}</h2>\n'
            f'          <p class="section-subtitle">\n'
            f'            {meta["subtitle"]}\n'
            f'          </p>'
            f'        </div>\n\n'
            f'{inner_html}\n'
            f'      </section>'
        )
    else:
        return build_archived_phase_card("candidatura", meta["title"], inner_html)


def _render_doc_cards(doc_metas: list[dict], folder: str, empty_comment: str) -> str:
    """Costruisce la griglia di card compatte per un gruppo di documenti (Esterni o Interni)."""
    if not doc_metas:
        return empty_comment

    cards = []
    for meta_d in doc_metas:
        fname = meta_d["filename"]
        if fname.endswith(".typ"):
            fname = fname[:-4] + ".pdf"
        title = meta_d.get("title") or re.sub(r"_v\d+\.\d+\.\d+$", "", fname[:-4]).replace("_", " ")
        card = (
            f'            <a href="{folder}/{fname}" target="_blank" rel="noopener noreferrer" class="doc-compact-card" aria-label="Apri {title} PDF">\n'
            f'              <div class="doc-compact-body">\n'
            f'                <h4 class="doc-compact-title">{title}</h4>\n'
            f'                <span class="doc-format-label">{meta_d["version"]} · PDF</span>\n'
            f'              </div>\n'
            f'              <div class="doc-compact-right">\n'
            f'                {SVG_DOC_ICON}\n'
            f'              </div>\n'
            f'            </a>'
        )
        cards.append(card)
    return "\n".join(cards)


def build_generic_phase_section(phase_id: str, site_dir: str, root_dir: str, is_archived: bool = False) -> str:
    """Costruisce una sezione dinamica generica per fasi successive (RTB o PB)."""
    meta = PHASE_META[phase_id]
    folder = meta["folder"]
    phase_root = os.path.join(root_dir, folder)
    assets_docs_dir = os.path.join(site_dir, "assets", "docs")
    os.makedirs(assets_docs_dir, exist_ok=True)

    # Scansione Verbali Esterni ed Interni della fase
    ext_dirs = [
        os.path.join(site_dir, folder, "Verbali", "Esterni"),
        os.path.join(phase_root, "Verbali", "Esterni"),
    ]
    ext_metas = [extract_metadata(p) for p in list_documents_in_dirs(ext_dirs)]
    ext_metas.sort(key=lambda x: x["date"], reverse=True)
    ext_html = build_verbali_html(ext_metas, folder, "Esterni")

    int_dirs = [
        os.path.join(site_dir, folder, "Verbali", "Interni"),
        os.path.join(phase_root, "Verbali", "Interni"),
    ]
    int_metas = [extract_metadata(p) for p in list_documents_in_dirs(int_dirs)]
    int_metas.sort(key=lambda x: x["date"], reverse=True)
    int_html = build_verbali_html(int_metas, folder, "Interni")

    # Versionamento PDF nello staging (esclusa la Lettera di Presentazione)
    phase_site_dir = os.path.join(site_dir, folder)
    os.makedirs(phase_site_dir, exist_ok=True)
    pdf_groups = {}
    for fname in os.listdir(phase_site_dir):
        if not fname.lower().endswith(".pdf") or fname.startswith("."):
            continue
        if _is_lettera_presentazione(fname):
            continue
        logical_base = re.sub(r"(?:_v\d+\.\d+\.\d+)+$", "", fname[:-4])
        pdf_groups.setdefault(logical_base, []).append(fname)

    for logical_base, names in pdf_groups.items():
        typ_path = _find_typ_source(phase_root, logical_base)
        if typ_path:
            version = extract_metadata_from_typ(typ_path)["version"]
        else:
            versioned = [n for n in names if re.search(r"_v\d+\.\d+\.\d+\.pdf$", n)]
            if versioned:
                latest = max(versioned, key=lambda n: tuple(map(int, re.search(r"_v(\d+)\.(\d+)\.(\d+)\.pdf$", n).groups())))
                version = "v" + re.search(r"_v(\d+\.\d+\.\d+)\.pdf$", latest).group(1)
            else:
                pdf_meta = extract_metadata_from_pdf(os.path.join(phase_site_dir, names[0]))
                explicit_version = re.search(r"Versione\s*:?\s*v?(\d+\.\d+\.\d+)", pdf_meta["text"], re.IGNORECASE)
                if not explicit_version:
                    raise ValueError(f"Versione non trovata per {folder}/{names[0]}")
                version = "v" + explicit_version.group(1)

        if not re.fullmatch(r"v\d+\.\d+\.\d+", version):
            raise ValueError(f"Versione non valida per {folder}/{logical_base}: {version}")

        target_name = f"{logical_base}_{version}.pdf"
        target_path = os.path.join(phase_site_dir, target_name)
        unversioned_name = f"{logical_base}.pdf"

        if unversioned_name in names:
            current_name = unversioned_name
        elif target_name in names:
            current_name = target_name
        elif typ_path:
            raise ValueError(f"PDF di {logical_base} non allineato alla versione {version}")
        else:
            current_name = max(names, key=lambda n: tuple(map(int, re.search(r"_v(\d+)\.(\d+)\.(\d+)\.pdf$", n).groups())))

        current_path = os.path.join(phase_site_dir, current_name)
        if current_path != target_path:
            os.replace(current_path, target_path)
        for old_name in names:
            old_path = os.path.join(phase_site_dir, old_name)
            if old_path != target_path and os.path.exists(old_path):
                os.remove(old_path)
        print(f"    [PDF] {folder}/{target_name}")

    # Ricerca Lettera di Presentazione della fase (posizione apicale sopra l'involucro)
    lettera_search_dirs = [phase_site_dir, phase_root]
    lettera_pdf = find_pdf_in_dirs(r".*Lettera_di_Presentazione.*\.pdf$", lettera_search_dirs)
    lettera_block_html = ""
    if lettera_pdf:
        lettera_fname = os.path.basename(lettera_pdf)
        lettera_target = os.path.join(phase_site_dir, lettera_fname)
        if os.path.abspath(lettera_pdf) != os.path.abspath(lettera_target):
            try:
                shutil.copy2(lettera_pdf, lettera_target)
            except Exception:
                pass
        preview_name = f"lettera_presentazione_{phase_id}_preview.png"
        preview_out = os.path.join(assets_docs_dir, preview_name)
        render_pdf_first_page(lettera_target if os.path.isfile(lettera_target) else lettera_pdf, preview_out)
        lettera_block_html = _build_lettera_featured_html(
            f"{folder}/{lettera_fname}", f"assets/docs/{preview_name}"
        )

    # Deduplicazione PDF e sorgenti Typst e separazione Esterni / Interni
    doc_search_dirs = [phase_site_dir, phase_root]
    raw_doc_paths = list_documents_in_dirs(doc_search_dirs)
    doc_by_name = {}
    for path in raw_doc_paths:
        if "Verbali" in os.path.normpath(path).split(os.sep):
            continue
        stem = os.path.splitext(os.path.basename(path))[0]
        if _is_lettera_presentazione(stem):
            continue
        logical_base = re.sub(r"(?:_v\d+\.\d+\.\d+)+$", "", stem)
        if logical_base not in doc_by_name:
            doc_by_name[logical_base] = path

    doc_metas = []
    for logical_base, path in doc_by_name.items():
        meta_d = extract_metadata(path)
        # Se il documento è un PDF ma esiste anche il sorgente .typ, leggi uso/titolo dal .typ
        if path.endswith(".pdf"):
            typ_path = _find_typ_source(phase_root, logical_base)
            if typ_path:
                typ_meta = extract_metadata_from_typ(typ_path)
                meta_d["uso"] = typ_meta["uso"]
                if typ_meta.get("title"):
                    meta_d["title"] = typ_meta["title"]
        doc_metas.append(meta_d)

    doc_metas.sort(key=lambda x: (x["date"], x["version"]), reverse=True)

    esterni_metas = [d for d in doc_metas if d.get("uso", "Esterno").lower() == "esterno"]
    interni_metas = [d for d in doc_metas if d.get("uso", "Esterno").lower() == "interno"]

    esterni_cards_html = _render_doc_cards(
        esterni_metas, folder, '            <!-- In attesa di rilascio documenti esterni -->'
    )
    interni_cards_html = _render_doc_cards(
        interni_metas, folder, '            <!-- In attesa di rilascio documenti interni -->'
    )

    sections_blocks = []
    if lettera_block_html:
        sections_blocks.append(lettera_block_html)

    sections_blocks.append(
        f'        <!-- Sottosezione: Documenti Esterni -->\n'
        f'        <div class="subsection-block">\n'
        f'          <div class="subsection-header">\n'
        f'            <h3 class="subsection-title">Documenti Esterni</h3>\n'
        f'          </div>\n'
        f'          <div class="docs-grid-two">\n'
        f'{esterni_cards_html}\n'
        f'          </div>\n'
        f'        </div>'
    )

    sections_blocks.append(
        f'        <!-- Sottosezione: Documenti Interni -->\n'
        f'        <div class="subsection-block">\n'
        f'          <div class="subsection-header">\n'
        f'            <h3 class="subsection-title">Documenti Interni</h3>\n'
        f'          </div>\n'
        f'          <div class="docs-grid-two">\n'
        f'{interni_cards_html}\n'
        f'          </div>\n'
        f'        </div>'
    )

    sections_blocks.append(
        f'        <!-- Sottosezione: Verbali -->\n'
        f'        <div class="subsection-block">\n'
        f'          <div class="subsection-header">\n'
        f'            <h3 class="subsection-title">Verbali</h3>\n'
        f'          </div>\n'
        f'          <div class="verbali-container">\n'
        f'            <div class="verbali-subgroup">\n'
        f'              <h4 class="verbali-subgroup-title">Verbali Esterni</h4>\n'
        f'              <div class="verbali-list">\n'
        f'{ext_html}\n'
        f'              </div>\n'
        f'            </div>\n'
        f'            <div class="verbali-subgroup">\n'
        f'              <h4 class="verbali-subgroup-title">Verbali Interni</h4>\n'
        f'              <div class="verbali-list">\n'
        f'{int_html}\n'
        f'              </div>\n'
        f'            </div>\n'
        f'          </div>\n'
        f'        </div>'
    )

    inner_html = "\n\n".join(sections_blocks)

    if not is_archived:
        return (
            f'      <section id="{phase_id}" class="content-section">\n'
            f'        <div class="section-header-block">\n'
            f'          <h2 class="section-title">{meta["title"]}</h2>\n'
            f'          <p class="section-subtitle">\n'
            f'            {meta["subtitle"]}\n'
            f'          </p>\n'
            f'        </div>\n\n'
            f'{inner_html}\n'
            f'      </section>'
        )
    else:
        return build_archived_phase_card(phase_id, meta["title"], inner_html)


def build_archived_phase_card(phase_id: str, title: str, inner_html: str) -> str:
    """Costruisce la card a tendina (<details>) per una fase archiviata."""
    chevron_svg = (
        '<svg class="archive-chevron" viewBox="0 0 24 24" width="20" height="20" '
        'fill="none" stroke="currentColor" stroke-width="2" '
        'stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">'
        '<path d="M6 9l6 6 6-6"/></svg>'
    )
    return (
        f'        <details class="archive-phase-card" id="archive-{phase_id}">\n'
        f'          <summary class="archive-phase-header">\n'
        f'            <h3 class="archive-phase-title">{title}</h3>\n'
        f'            {chevron_svg}\n'
        f'          </summary>\n'
        f'          <div class="archive-phase-body">\n'
        f'{inner_html}\n'
        f'          </div>\n'
        f'        </details>'
    )


def build_phase_section(phase_id: str, site_dir: str, root_dir: str, is_archived: bool = False) -> str:
    """Instrada la costruzione della sezione corretta in base alla fase."""
    if phase_id == "candidatura":
        return build_candidatura_section(site_dir, root_dir, is_archived=is_archived)
    else:
        return build_generic_phase_section(phase_id, site_dir, root_dir, is_archived=is_archived)


def build_archive_section(archived_phases: list[str], site_dir: str, root_dir: str) -> str:
    """Costruisce la sezione Archivio contenente le fasi completate (vuota e nascosta se nessuna fase archiviata)."""
    if not archived_phases:
        return '<!-- Nessuna fase archiviata al momento -->'

    cards_html = []
    for ph in archived_phases:
        cards_html.append(build_phase_section(ph, site_dir, root_dir, is_archived=True))

    cards_combined = "\n".join(cards_html)
    return (
        f'      <section id="archivio" class="content-section">\n'
        f'        <div class="section-header-block">\n'
        f'          <h2 class="section-title">Archivio Documentale</h2>\n'
        f'          <p class="section-subtitle">\n'
        f'            Documentazione formale e verbali delle fasi di progetto precedentemente rilasciate e consolidate.\n'
        f'          </p>\n'
        f'        </div>\n\n'
        f'{cards_combined}\n'
        f'      </section>'
    )