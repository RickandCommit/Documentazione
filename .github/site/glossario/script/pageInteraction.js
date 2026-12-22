/**
 * Interattività per la pagina Glossario di progetto
 * Gestisce:
 * - Ricerca live su termine, alias e definizione (con normalizzazione accenti)
 * - Filtro alfabetico A–Z / "#" / "Tutti" e scroll fluido verso la sezione
 * - Contatore risultati dinamico (#glossaryCount) e stato vuoto
 * - Scorciatoia tastiera "/" per mettere a fuoco la ricerca ed "Escape" per pulirla
 * - Copia rapida del link diretto (#term-...) con feedback visivo
 */

(function () {
  "use strict";

  const searchInput = document.getElementById("glossarySearch");
  const countOutput = document.getElementById("glossaryCount");
  const searchWrap = document.getElementById("glossarySearchWrap");
  const alphaButtons = Array.from(document.querySelectorAll(".glossary-alpha-btn"));
  const sections = Array.from(document.querySelectorAll(".glossary-letter-section"));
  const items = Array.from(document.querySelectorAll(".glossary-item"));
  const resultsContainer = document.getElementById("glossaryResults");

  if (!items.length || !resultsContainer) {
    return;
  }

  let activeLetter = "ALL";
  let emptySearchEl = null;

  function normalizeText(value) {
    return (value || "")
      .toLowerCase()
      .normalize("NFD")
      .replace(/[̀-ͯ]/g, "")
      .trim();
  }

  // Prepara il testo normalizzato per ogni voce una sola volta
  const indexedItems = items.map((el) => {
    const rawBlob = el.getAttribute("data-search") || el.textContent || "";
    return {
      el,
      section: el.closest(".glossary-letter-section"),
      letter: (el.closest(".glossary-letter-section")?.getAttribute("data-letter") || "#").toUpperCase(),
      normalizedBlob: normalizeText(rawBlob),
    };
  });

  function ensureEmptyMessage() {
    if (!emptySearchEl) {
      emptySearchEl = document.createElement("p");
      emptySearchEl.className = "glossary-empty-note";
      emptySearchEl.hidden = true;
      emptySearchEl.textContent = "Nessun termine corrisponde ai filtri selezionati.";
      resultsContainer.appendChild(emptySearchEl);
    }
    return emptySearchEl;
  }

  function setActiveAlphaButton(letter) {
    alphaButtons.forEach((btn) => {
      const btnLetter = (btn.getAttribute("data-letter") || "").toUpperCase();
      const isSelected = btnLetter === letter;
      btn.classList.toggle("is-active", isSelected);
      btn.setAttribute("aria-pressed", String(isSelected));
    });
  }

  function updateCount(visibleCount, query, letter) {
    const total = indexedItems.length;
    const isFiltered = Boolean(query) || letter !== "ALL";

    if (searchWrap) {
      searchWrap.setAttribute("data-filtering", isFiltered ? "true" : "false");
    }
    if (!countOutput) return;

    if (!isFiltered) {
      countOutput.textContent = `${total} ${total === 1 ? "termine" : "termini"}`;
      return;
    }

    countOutput.textContent = `${visibleCount} di ${total}`;
  }

  function applyFilters() {
    const rawQuery = (searchInput?.value || "").trim();
    const normQuery = normalizeText(rawQuery);
    const tokens = normQuery ? normQuery.split(/\s+/) : [];

    let visibleCount = 0;
    const visibleBySection = new Map();

    indexedItems.forEach(({ el, section, letter, normalizedBlob }) => {
      const matchesLetter = activeLetter === "ALL" || letter === activeLetter;
      const matchesQuery =
        tokens.length === 0 || tokens.every((token) => normalizedBlob.includes(token));

      const show = matchesLetter && matchesQuery;
      el.classList.toggle("is-hidden", !show);

      if (show) {
        visibleCount += 1;
        if (section) {
          visibleBySection.set(section, (visibleBySection.get(section) || 0) + 1);
        }
      }
    });

    sections.forEach((sec) => {
      const countInSec = visibleBySection.get(sec) || 0;
      sec.classList.toggle("is-hidden", countInSec === 0);

      const badge = sec.querySelector(".glossary-letter-count");
      if (badge) {
        badge.textContent = String(countInSec);
      }
    });

    const emptyEl = ensureEmptyMessage();
    emptyEl.hidden = visibleCount > 0;

    updateCount(visibleCount, rawQuery, activeLetter);
  }

  function scrollToSection(letter) {
    if (letter === "ALL") {
      window.scrollTo({ top: 0, behavior: "smooth" });
      return;
    }

    const secId = letter === "#" ? "sec-other" : `sec-${letter.toLowerCase()}`;
    const targetSec = document.getElementById(secId);
    if (targetSec && !targetSec.classList.contains("is-hidden")) {
      targetSec.scrollIntoView({ behavior: "smooth", block: "start" });
    }
  }

  // Eventi barra alfabetica
  alphaButtons.forEach((btn) => {
    if (btn.disabled) return;

    btn.addEventListener("click", () => {
      const letter = (btn.getAttribute("data-letter") || "ALL").toUpperCase();
      activeLetter = letter;
      setActiveAlphaButton(activeLetter);
      applyFilters();
      scrollToSection(activeLetter);
    });
  });

  // Ricerca live con piccolo debounce naturale tramite input
  if (searchInput) {
    searchInput.addEventListener("input", () => {
      // Se si cerca per testo mentre era attiva una singola lettera senza risultati,
      // restiamo coerenti con il filtro attivo (l'utente può cliccare "Tutti" o svuotare).
      applyFilters();
    });

    searchInput.addEventListener("keydown", (event) => {
      if (event.key === "Escape") {
        if (searchInput.value) {
          searchInput.value = "";
          applyFilters();
        } else if (activeLetter !== "ALL") {
          activeLetter = "ALL";
          setActiveAlphaButton(activeLetter);
          applyFilters();
        } else {
          searchInput.blur();
        }
      }
    });
  }

  // Scorciatoie globali: "/" per cercare, "Escape" per resettare
  document.addEventListener("keydown", (event) => {
    const target = event.target;
    const isTyping =
      target instanceof HTMLInputElement ||
      target instanceof HTMLTextAreaElement ||
      target instanceof HTMLSelectElement ||
      (target instanceof HTMLElement && target.isContentEditable);

    if (event.key === "/" && !isTyping && !event.metaKey && !event.ctrlKey && !event.altKey) {
      if (searchInput) {
        event.preventDefault();
        searchInput.focus();
        searchInput.select();
      }
    }
  });

  // Copia link diretto (#term-...)
  async function copyToClipboard(text) {
    if (navigator.clipboard && typeof navigator.clipboard.writeText === "function") {
      await navigator.clipboard.writeText(text);
      return;
    }

    const helper = document.createElement("textarea");
    helper.value = text;
    helper.setAttribute("readonly", "");
    helper.style.position = "fixed";
    helper.style.opacity = "0";
    document.body.appendChild(helper);
    helper.select();
    document.execCommand("copy");
    document.body.removeChild(helper);
  }

  resultsContainer.addEventListener("click", async (event) => {
    const btn = event.target instanceof Element ? event.target.closest(".glossary-copy-link") : null;
    if (!btn) return;

    const anchor = btn.getAttribute("data-anchor") || "";
    if (!anchor) return;

    const fullUrl = new URL(anchor, window.location.href).toString();
    try {
      await copyToClipboard(fullUrl);
      const originalText = btn.textContent;
      btn.textContent = "✓";
      btn.classList.add("is-copied");
      window.setTimeout(() => {
        btn.textContent = originalText;
        btn.classList.remove("is-copied");
      }, 1500);
    } catch (_) {
      // Fallback silenzioso se gli appunti non sono accessibili
    }
  });

  // Se l'URL punta già a un'ancora (#term-...), assicuriamoci che sia visibile
  function revealTargetFromHash() {
    const hash = window.location.hash;
    if (!hash || hash.length < 2) return;

    const targetEl = document.getElementById(hash.slice(1));
    if (targetEl && targetEl.classList.contains("glossary-item")) {
      activeLetter = "ALL";
      setActiveAlphaButton(activeLetter);
      if (searchInput) searchInput.value = "";
      applyFilters();
      targetEl.scrollIntoView({ behavior: "smooth", block: "start" });
    }
  }

  window.addEventListener("hashchange", revealTargetFromHash);

  // Inizializzazione
  setActiveAlphaButton(activeLetter);
  applyFilters();
  if (window.location.hash) {
    revealTargetFromHash();
  }
})();