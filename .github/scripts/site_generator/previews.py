"""
previews.py — Rendering delle anteprime ad alta risoluzione dei file PDF.
"""

import os
import sys

try:
    import fitz  # PyMuPDF
except ImportError:
    print("ERRORE: Modulo 'fitz' (PyMuPDF) non trovato. Installare con: pip install pymupdf")
    sys.exit(1)


def render_pdf_first_page(pdf_path: str, output_image_path: str, dpi: int = 150) -> bool:
    """Renderizza la prima pagina di un file PDF in un'immagine PNG ad alta risoluzione."""
    try:
        os.makedirs(os.path.dirname(output_image_path), exist_ok=True)
        doc = fitz.open(pdf_path)
        if len(doc) == 0:
            return False
        page = doc[0]
        pix = page.get_pixmap(dpi=dpi)
        pix.save(output_image_path)
        doc.close()
        return True
    except Exception as e:
        print(f"[WARN] Impossibile generare anteprima per {pdf_path}: {e}")
        return False