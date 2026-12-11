"""
metadata.py ‚Äî Estrazione di metadati da PDF e sorgenti Typst e ricerca documenti.
"""

import os
import re
import sys

try:
    import fitz  # PyMuPDF
except ImportError:
    print("ERRORE: Modulo 'fitz' (PyMuPDF) non trovato. Installare con: pip install pymupdf")
    sys.exit(1)


COMPANY_NAMES = [
    "Eggon", "Ergon", "Halue", "Uranion", "SyncLab", "Sanmarco", "M31", "Var Group"
]


def _extract_uso(text: str, filename: str = "") -> str:
    """Rileva la destinazione d'uso ('Esterno' o 'Interno') dal testo Typst/PDF o dal nome file."""
    uso_match = re.search(r'uso\s*:\s*"(Esterno|Interno)"', text, re.IGNORECASE)
    if not uso_match:
        uso_match = re.search(r' Uso\s*:?\s*(Esterno|Interno) ', text, re.IGNORECASE)
    if uso_match:
        return uso_match.group(1).capitalize()

    if "norme_di_progetto" in filename.lower() or "norme di progetto" in filename.lower():
        return "Interno"
    return "Esterno"


def extract_metadata_from_pdf(pdf_path: str) -> dict:
    """Estrae testo, data, versione, uso e metadati da un file PDF."""
    filename = os.path.basename(pdf_path)
    text = ""
    try:
        doc = fitz.open(pdf_path)
        pages_to_read = min(2, len(doc))
        for p in range(pages_to_read):
            text += doc[p].get_text() + "\n"
        doc.close()
    except Exception as e:
        print(f"[WARN] Errore lettura testo da {pdf_path}: {e}")

    # Estrazione Data (AAAA-MM-GG)
    date_match = re.search(r"(\d{4}-\d{2}-\d{2})", filename)
    if not date_match:
        date_match = re.search(r"(\d{4}-\d{2}-\d{2})", text)
    date_str = date_match.group(1) if date_match else ""

    # Estrazione Versione
    ver_match = re.search(r"_v?(\d+\.\d+\.\d+)", filename)
    if not ver_match:
        ver_match = re.search(r"Versione\s+v?(\d+\.\d+\.\d+)", text, re.IGNORECASE)
    if not ver_match:
        ver_match = re.search(r"v?(\d+\.\d+\.\d+)", text)
    version = f"v{ver_match.group(1)}" if ver_match else "v1.0.0"

    # Riconoscimento Azienda
    company = ""
    for comp in COMPANY_NAMES:
        if comp.lower() in filename.lower() or comp.lower() in text.lower():
            company = comp
            break

    is_signed = "firmato" in filename.lower() or "firmato" in text.lower()
    uso = _extract_uso(text, filename)

    return {
        "filename": filename,
        "path": pdf_path,
        "date": date_str,
        "version": version,
        "company": company,
        "is_signed": is_signed,
        "uso": uso,
        "text": text,
    }


def extract_metadata_from_typ(typ_path: str) -> dict:
    """Estrae testo, data, versione, uso e metadati da un sorgente Typst (.typ)."""
    filename = os.path.basename(typ_path)
    text = ""
    try:
        with open(typ_path, "r", encoding="utf-8") as f:
            text = f.read()
    except Exception as e:
        print(f"[WARN] Errore lettura sorgente Typst da {typ_path}: {e}")

    # Estrazione Data (AAAA-MM-GG)
    date_match = re.search(r'data:\s*"(\d{4}-\d{2}-\d{2})"', text)
    if not date_match:
        date_match = re.search(r"(\d{4}-\d{2}-\d{2})", filename)
    date_str = date_match.group(1) if date_match else ""

    # Estrazione Versione
    ver_match = re.search(r'versione:\s*"([^"]+)"', text)
    if not ver_match:
        ver_match = re.search(r"Versione\s+v?(\d+\.\d+\.\d+)", text, re.IGNORECASE)
    if not ver_match:
        ver_match = re.search(r"v?(\d+\.\d+\.\d+)", text)
    version = ver_match.group(1) if ver_match else "v1.0.0"
    if not version.startswith("v"):
        version = f"v{version}"

    # Riconoscimento Azienda
    company = ""
    for comp in COMPANY_NAMES:
        if comp.lower() in filename.lower() or comp.lower() in text.lower():
            company = comp
            break

    is_signed = "firmato" in filename.lower()
    pdf_filename = filename[:-4] + ".pdf"

    # Titolo dichiarato nel template (titolo: "...")
    title_match = re.search(r'titolo:\s*"([^"]+)"', text)
    title = title_match.group(1) if title_match else ""

    # Uso dichiarato nel template (uso: "Esterno" | "Interno")
    uso = _extract_uso(text, filename)

    return {
        "filename": pdf_filename,
        "path": typ_path,
        "date": date_str,
        "version": version,
        "company": company,
        "is_signed": is_signed,
        "uso": uso,
        "text": text,
        "title": title,
    }


def extract_metadata(path: str) -> dict:
    """Estrae metadati da PDF o da sorgente Typst (.typ)."""
    if path.endswith(".typ"):
        return extract_metadata_from_typ(path)
    return extract_metadata_from_pdf(path)


def list_documents_in_dirs(directories: list[str]) -> list[str]:
    """Elenca tutti i documenti (.pdf con fallback su .typ) presenti nelle cartelle fornite."""
    seen_bases = set()
    results = []

    # 1. Raccogli PDF (prioritari)
    for d in directories:
        if not os.path.isdir(d):
            continue
        for f in os.listdir(d):
            if f.endswith(".pdf") and not f.startswith("."):
                base = f[:-4]
                if base not in seen_bases:
                    seen_bases.add(base)
                    results.append(os.path.join(d, f))

    # 2. Raccogli sorgenti Typst (.typ) per file non ancora compilati in PDF
    for d in directories:
        if not os.path.isdir(d):
            continue
        for f in os.listdir(d):
            if f.endswith(".typ") and not f.startswith("."):
                base = f[:-4]
                if base not in seen_bases:
                    seen_bases.add(base)
                    results.append(os.path.join(d, f))

    return results


def find_pdf_in_dirs(filename_pattern: str, search_dirs: list[str]) -> str | None:
    """Cerca un file PDF corrispondente a un pattern nelle directory fornite."""
    regex = re.compile(filename_pattern, re.IGNORECASE)
    for d in search_dirs:
        if os.path.isdir(d):
            for root, _, files in os.walk(d):
                for f in files:
                    if f.endswith(".pdf") and regex.search(f):
                        return os.path.join(root, f)
    return None