#import "../.github/template/template.typ": *

#show: documento.with(
  titolo: "Glossario",
  sottotitolo: "Definizione univoca dei termini e della terminologia di dominio",
  versione: "v0.2.0",
  data: "2026-12-04",
  stato: "In lavorazione",
  uso: "Esterno",
  destinatari: [Prof. Tullio Vardanega \ Prof. Riccardo Cardin \ Eggon S.r.l.],
)


#set heading(numbering: none)


#pagebreak()

// ==================== REGISTRO DELLE MODIFICHE ====================

#registro-modifiche(
  table.cell(align: center)[0.2.0],
  table.cell(align: center)[2026-12-04],
  [Aggiunti nuovi termini (tecnologie dello stack, concetti delle API NEXUM v0.6, indicatori di controllo economico), aggiornata la definizione di AWS, rimosse le pagine delle lettere senza termini],
  [Sara Stefani],
  [Jatin Bajaj],

  table.cell(align: center)[0.1.0],
  table.cell(align: center)[2026-11-09],
  [Prima stesura del Glossario con i termini del capitolato C2, tecnologie AI e concetti di Ingegneria del Software],
  [Jatin Bajaj],
  [Sara Stefani],
)

#pagebreak()
#outline(title: "Indice")
#pagebreak()

// ==================== INTRODUZIONE ====================
= Introduzione

== Finalità del documento
Il presente documento costituisce il *Glossario* ufficiale redatto dal gruppo *RickandCommit* per il progetto didattico di Ingegneria del Software (A.A. 2026/2027), relativo al capitolato d'appalto *C2 - NEXUM: Concierge per Richieste Operative* proposto dall'azienda *Eggon S.r.l.*.

Il documento ha la finalità di:
- Chiarire ed eliminare qualsiasi forma di ambiguità o soggettività riguardante la terminologia utilizzata all'interno dei documenti di progetto;
- Fornire una definizione univoca e condivisa per tutti gli stakeholder (fornitori, committenti e proponente);
- Definire i concetti chiave relativi al dominio di business (gestione ferie e permessi HR), alle tecnologie adottate (LLM, RAG, architetture conversazionali) e al processo metodologico ingegneristico.

== Convenzione tipografica
All'interno dell'intera documentazione ufficiale di progetto, la prima occorrenza di ciascun termine definito nel presente Glossario viene evidenziata con una *G ad apice*, come nel seguente esempio:
#align(center)[
  #text(style: "italic")[termine]#super[G]
]
La marcatura è limitata alla sola prima comparsa del termine all'interno di ciascun documento o capitolo, al fine di preservare la scorrevolezza e la leggibilità del testo.

#pagebreak()

// ==================== SEZIONI ALFABETICHE ====================
#let data-glossario = yaml("glossario.yml")

#let lettere = data-glossario.pairs().filter(p => p.at(1) != none and p.at(1).len() > 0)

#for coppia in lettere [
  #let (lettera, termini) = coppia
  #heading(level: 1, numbering: none)[#lettera]
  #v(0.2cm)

  #for (parola, definizione) in termini [
    #block(width: 100%, breakable: false, inset: (bottom: 0.8em))[
      #text(weight: "bold", size: 11pt)[#parola] \
      #v(-0.15cm)
      #text(size: 10.5pt)[#definizione]
    ]
  ]

]
