#import "../../../.github/template/template.typ": *

#show: verbale.with(
  titolo: "Verbale del Nono Incontro",
  tipo: "Verbale Interno",
  data: "2026-12-09",
  ora-inizio: "15.10",
  ora-fine: "15.40",
  modalita: "Discord",
  stato: "Approvato",
  redattore: "Dorde Blagojevic",
  verificatore: "Jatin Bajaj",
  esito-verifica: "Positivo",
  approvatore: "Luka Lacic",
  partecipanti: (
    ("Jatin Bajaj", "P"),
    ("Dorde Blagojevic", "P"),
    ("Nicola Bonetto", "P"),
    ("Francesco Furin", "P"),
    ("Luka Lacic", "P"),
    ("Alessandro Rasia dal Polo", "P"),
    ("Sara Stefani", "P"),
  )
)

#pagebreak()
#outline(title: "Indice")
#pagebreak()

// ==================== 1. ORDINE DEL GIORNO ====================
= Ordine del giorno

+ Allineamento di metà Sprint 3 sullo sviluppo del PoC (frontend, backend e progettazione)
+ Pianificazione delle attività nel periodo senza lezioni in vista del Diario di Bordo
+ Stato di avanzamento dei documenti RTB, del sito web e delle automazioni CI
+ Revisione dei verbali interni ed esterni: intestazione, template e convenzioni delle pull request
+ Gestione del Glossario tra fase RTB e fase PB

// ==================== 2. SVOLGIMENTO DELLA RIUNIONE ====================
= Svolgimento della riunione

== Avanzamento del PoC: frontend, backend e progettazione

Francesco Furin ha iniziato lo studio teorico di Ruby on Rails per il backend del PoC e passerà all'implementazione pratica nei prossimi giorni. Dorde Blagojevic ha completato la pianificazione del frontend: in settimana avvierà lo sviluppo e condividerà con il gruppo una prima bozza grafica dell'interfaccia.

Nicola Bonetto ha chiesto come documentare lo schema del database PostgreSQL e l'analisi della pipeline (`ActiveStorage`, `Solid Queue`, `Docling Serve`). Il gruppo ha chiarito che non serve un documento formale per il committente: basta un file Markdown interno nella repository del PoC, con note tecniche ed esempi per i programmatori. Nicola Bonetto aggiornerà inoltre il file `README.md` di `PoC` sul modello di quello della documentazione.

== Pianificazione del periodo senza lezioni e Diario di Bordo

In vista del prossimo Diario di Bordo, Luka Lacic ha proposto di definire l'organizzazione del gruppo durante le festività natalizie e la sessione invernale.

Il gruppo ha concordato una riduzione delle attività durante le festività, con piena ripresa dall'11 gennaio 2027. Poiché gli esami si concentrano nella seconda metà di gennaio e all'inizio di febbraio, le mattine senza lezioni permetteranno di lavorare sul PoC, controllare la conformità e completare i documenti per la revisione RTB, mantenendo scadenze interne definite.

== Avanzamento dei documenti RTB, sito web e automazioni CI

Alessandro Rasia dal Polo ha completato la pagina web del Glossario (`glossario.html`), accessibile dalla barra di navigazione del sito in una nuova scheda e generata automaticamente dai termini censiti. Ha suddiviso `generate_site.py` in più moduli per semplificare manutenzione e analisi degli errori senza cambiarne il comportamento, e ha confermato che il controllo automatico sui verbali è attivo su `main`, ricordando a chi lavora su branch precedenti di aggiornarli rispetto a `main`. Proseguirà ora con il Piano di Qualifica.

Sara Stefani ha aggiornato l'Analisi dei Requisiti (in attesa di riscontro da Eggon S.r.l.), aggiunto nuovi termini al Glossario e salvato gli avanzamenti del Piano di Progetto sul branch dedicato, chiudendo una pull request aperta in anticipo per riaprirla a stesura completata.

== Revisione dei verbali, intestazione e convenzioni delle pull request

Jatin Bajaj, nel ruolo di Verificatore, ha riportato gli esiti della revisione delle pull request sui verbali di Nicola Bonetto:
- il controllo ortografico ha segnalato la sigla `AdR`; il gruppo ha deciso di scrivere Analisi dei Requisiti per esteso nei verbali e di aggiornare `spellcheck_whitelist.txt` con i termini tecnici validi di progetto;
- nella descrizione delle pull request va sempre inserita la clausola `Closes #<ID>` per chiudere automaticamente le Issue sulla bacheca Kanban;
- nei verbali interni `2026-11-04`, `2026-11-11` e `2026-11-18`, dopo la rimozione del registro delle modifiche, mancava il campo `approvatore` (relativo al Responsabile che approva il rilascio); verificato che `.github/template/template.typ` già supporta tale parametro, Nicola Bonetto lo aggiungerà ai tre verbali e applicherà la correzione segnalata sul verbale interno del `2026-11-25`.

Per i verbali esterni con Eggon S.r.l., Nicola Bonetto si è incaricato di redigere quello dell'incontro del `2026-12-01` con il nuovo template; il verbale del `2026-11-24` verrà poi inviato alla firma aziendale una volta consolidato il formato.

== Gestione del Glossario tra fase RTB e fase PB

Alessandro Rasia dal Polo ha mostrato in anteprima la pagina `glossario.html` e ha chiesto conferma sulla posizione del PDF del Glossario tra le fasi RTB e PB.

Il gruppo ha deciso di tenere due file separati nelle rispettive cartelle di baseline: una copia in `RTB/` congelata alla versione `1.0.0` (esposta nella sezione RTB del sito) e una copia distinta in `PB/` per l'evoluzione successiva (dalla `1.1.0` alla `2.0.0`), per non alterare la baseline RTB consegnata.

// ==================== 3. CONCLUSIONI ====================
= Conclusioni

Nella riunione di metà Sprint 3 il gruppo ha chiarito la documentazione interna per database e pipeline del PoC, fissato la ripresa operativa piena dopo le festività all'11 gennaio 2027, definito le correzioni ai verbali interni ed esterni (incluso il campo `approvatore` e `spellcheck_whitelist.txt`) e confermato la separazione del Glossario tra le cartelle RTB e PB.

#pagebreak()

// ==================== 4. DECISIONI E AZIONI NEL BACKLOG ====================
= Decisioni e azioni nel Backlog

// Sostituire i segnaposto [—] con #issue(N) dopo la creazione delle eventuali Issue mancanti su GitHub.
// Scadenza fine Sprint 3: 2026-12-16.

#text(size: 10pt)[
#set table.cell(breakable: false)
#table(
  columns: (3.1cm, 3.5cm, 3.6cm, 2.4cm, 2.0cm, 1.4cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 6pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  [*ID*], [*Decisione*], [*Azione*], [*Incaricato*], [*Scadenza*], table.cell(align: center)[*Issue*],
  [VI\_2026-12-09.D1], [Documentazione tecnica interna per database e pipeline del PoC.], [Redigere un file Markdown interno nella repository del PoC con lo schema PostgreSQL e l'analisi della pipeline (`ActiveStorage`, `Solid Queue`, `Docling Serve`).], [Nicola Bonetto], [2026-12-16], [#poc-issue(4)],
  [VI\_2026-12-09.D2], [Allineamento della presentazione del repository del PoC.], [Aggiornare il file `README.md` della repository `PoC` sul modello di quello della documentazione.], [Nicola Bonetto], [2026-12-16], [—],
  [VI\_2026-12-09.D3], [Avvio pratico del prototipo frontend del PoC.], [Realizzare la struttura iniziale e una prima bozza grafica del frontend da condividere con il gruppo.], [Dorde Blagojevic], [2026-12-16], [#poc-issue(3)],
  [VI\_2026-12-09.D4], [Pianificazione del periodo senza lezioni con ripresa operativa dall'11 gennaio 2027.], [Inserire la pianificazione per le festività e la sessione invernale nel prossimo Diario di Bordo.], [Luka Lacic], [2026-12-14], [#issue(124)],
  [VI\_2026-12-09.D5], [Inserimento dell'approvatore nei verbali interni RTB e aggiornamento lista termini validi.], [Aggiungere `approvatore` nei verbali `2026-11-04`, `2026-11-11` e `2026-11-18`, correggere il `2026-11-25` e aggiornare la lista dei termini validi.], [Nicola Bonetto], [2026-12-16], [#issue(101)],
  [VI\_2026-12-09.D6], [Stesura del verbale esterno relativo all'incontro del 2026-12-01 con Eggon S.r.l.], [Redigere il verbale esterno del `2026-12-01` secondo il nuovo template e sottoporlo a verifica.], [Nicola Bonetto], [2026-12-16], [—],
  [VI\_2026-12-09.D7], [Separazione del Glossario tra baseline RTB (`1.0.0`) e PB (`2.0.0`) e integrazione pagina web.], [Completare l'integrazione di `glossario.html` sul sito e predisporre la separazione fisica del Glossario tra cartelle RTB e PB.], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(102)],
  [VI\_2026-12-09.D8], [Proseguimento del Piano di Qualifica dopo il completamento delle modifiche al sito.], [Proseguire la stesura del Piano di Qualifica in vista della verifica di fine Sprint 3.], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(83)],
)
]
