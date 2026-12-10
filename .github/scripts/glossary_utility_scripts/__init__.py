"""Pacchetto modulare per la gestione del glossario di progetto."""

from glossary_utility_scripts.html_renderer import (
    build_glossary_html_fragments,
    render_glossary_html,
    write_glossary_outputs,
)
from glossary_utility_scripts.parser import (
    GlossaryEntry,
    parse_glossary_yaml,
    slugify_term,
    split_term_and_aliases,
    sort_key,
)
from glossary_utility_scripts.typst_marker import (
    GlossaryReport,
    process_typ_files,
    validate_and_analyze_glossary,
)

__all__ = [
    "GlossaryEntry",
    "GlossaryReport",
    "build_glossary_html_fragments",
    "parse_glossary_yaml",
    "process_typ_files",
    "render_glossary_html",
    "slugify_term",
    "sort_key",
    "split_term_and_aliases",
    "validate_and_analyze_glossary",
    "write_glossary_outputs",
]