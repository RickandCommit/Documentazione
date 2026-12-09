#import "../../../.github/template/template.typ": *

#show: verbale.with(
  titolo: "Verbale dell'Ottavo Incontro",
  tipo: "Verbale Interno",
  data: "2026-12-02",
  ora-inizio: "15.00",
  ora-fine: "16.00",
  modalita: "Discord",
  stato: "Approvato",
  redattore: "Nicola Bonetto",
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

+ Rotazione dei ruoli e avvio dello Sprint 3 (RTB)
+ Aggiornamento template Typst e adeguamento retroattivo dei verbali RTB
+ Interventi sul sito web e automazioni CI
+ Analisi dello stato dei documenti e delle modifiche necessarie
+ Creazione della nuova repository per il codice del PoC

// ==================== 2. SVOLGIMENTO DELLA RIUNIONE ====================
= Svolgimento della riunione

== Rotazione dei ruoli per lo Sprint 3 della fase RTB

Con l'obiettivo di produrre la base del PoC entro la fine dello Sprint 3, il gruppo ha deciso di definire due programmatori, suddividendo i ruoli come segue:

- *Responsabile*: Luka Lacic
- *Amministratore*: Alessandro Rasia dal Polo
- *Verificatore*: Jatin Bajaj
- *Programmatori*: Dorde Blagojevic e Francesco Furin
- *Analista*: Sara Stefani
- *Progettista*: Nicola Bonetto

== Aggiornamento dei verbali

Dall'analisi delle valutazioni della documentazione, emerge la necessità di operare le seguenti modifiche al template Typst:
- Eliminare dai documenti in evoluzione le voci Redattori e Verificatori dalla tabella iniziale poiché sono informazioni già presenti nel registro delle modifiche
- Eliminare dai verbali la versione, la data dell'ultima modifica e il registro delle modifiche, poiché i verbali non prevedono un'evoluzione continua
- Rimozione della lista dei partecipanti dall'indice, lasciando l'ordine del giorno come primo punto del corpo del verbale
- Assegnazione di ogni azione a un solo incaricato, nel rispetto del principio di responsabilità individuale: le azioni assegnate all'intero gruppo o a più persone vengono evitate in favore di compiti atomici

== Adeguamento retroattivo dei verbali RTB

Il gruppo ha discusso su come applicare queste modifiche ai verbali già pubblicati, confrontando due strategie: congelare i verbali pubblicati e applicare il nuovo formato solo dai verbali successivi (Opzione A), oppure aggiornare la sola veste formale dei verbali interni RTB già pubblicati, senza modificare lo svolgimento delle riunioni verbalizzate (Opzione B). Il gruppo ha adottato l'*Opzione B*, secondo la seguente strategia:
- *Verbali di candidatura:* non vengono modificati, in quanto appartengono a una baseline già conclusa e archiviata.
- *Verbali esterni RTB già firmati da Eggon* (2026-11-10 e 2026-11-17): non vengono modificati, per preservarne il valore probatorio.
- *Verbali non ancora pubblicati* (verbale interno 2026-11-25 e verbale esterno 2026-11-24): vengono adeguati direttamente al nuovo formato prima della pubblicazione.
- *Verbali interni RTB già pubblicati* (2026-11-04, 2026-11-11 e 2026-11-18): viene applicato il solo aggiornamento formale al nuovo template, senza modificare le discussioni verbalizzate.
- *Azioni dei verbali interni:* le azioni assegnate a più persone o all'intero gruppo vengono suddivise in incarichi individuali e le azioni prive di scadenza ricevono come scadenza la fine dello Sprint di riferimento.

*Verifica dell'efficacia:* il rispetto del nuovo formato verrà controllato in modo automatico (si veda la sezione sulle automazioni).

== Interventi sul sito web e automazioni CI

Per quanto riguarda il sito web, il gruppo ha concordato i seguenti interventi:
- *Documenti esterni e interni:* la sezione dei documenti formali viene divisa in documenti esterni (ad esempio Piano di Progetto e Piano di Qualifica) e documenti interni (ad esempio Glossario e Norme di Progetto), mantenendo l'ordinamento cronologico all'interno di ciascuna divisione. La distinzione riguarda solo la pagina web e non la struttura del repository.
- *Lettera di presentazione:* viene collocata in evidenza sopra l'insieme dei documenti.
- *Pagina web del glossario:* viene creata una pagina `glossario.html`, accessibile dalla barra di navigazione del sito, in modo analogo a quanto realizzato da altri gruppi e apprezzato dal Prof. Vardanega nelle revisioni RTB. La pagina viene generata automaticamente: uno script estrae i termini dal glossario e produce i dati pubblicati sul sito, così che ogni aggiornamento del glossario si rifletta senza interventi manuali.

Il gruppo ha inoltre approvato le seguenti automazioni:
- *Marcatura del glossario:* la marcatura dei termini del glossario alla sola prima occorrenza nei documenti viene effettuata in modo automatico.
- *Validazione della struttura:* viene esteso lo script di validazione dei documenti per controllare, tra l'altro, la coerenza delle maiuscole nei titoli e dei nomi dei file.
- *Metriche per il Piano di Qualifica:* le verifiche automatiche sui documenti producono dati strutturati, da presentare nel Piano di Qualifica con tabelle e grafici (ad esempio istogrammi), a dimostrazione dei controlli svolti e dei loro esiti.
- *Controllo bloccante:* è stata valutata positivamente l'idea di subordinare il merge al superamento di alcuni controlli automatici, ad esempio l'assenza di refusi nei verbali, così da alleggerire la verifica manuale.

Gli interventi su sito, repository e automazioni sono affidati all'Amministratore.

== Analisi dello stato dei documenti

Il gruppo ha esaminato lo stato dei documenti RTB sulla base delle valutazioni di riferimento, individuando le seguenti modifiche necessarie:
- *README del repository:* la descrizione del capitolato è errata e va riscritta (il termine _Concierge_ era stato interpretato in modo improprio), oltre alla correzione di un refuso tipografico e del badge errato.
- *Analisi dei Requisiti:*
  - uniformare le maiuscole nei titoli;
  - spostare gli standard ISO/IEC/IEEE e IEEE tra i riferimenti informativi anziché normativi;
  - indicare la versione delle Norme di Progetto e aggiungere link e data di ultimo accesso alle fonti web;
  - riformulare in forma misurabile i requisiti non funzionali, mantenendoli, in modo da poterli dimostrare tramite test di sistema;
  - esplicitare i domini dei campi dati (formati e vincoli) nei casi d'uso;
  - applicare la marcatura del glossario;
  - allineare il documento alle specifiche API NEXUM v0.6 e al regolamento aziendale fornito da Eggon.
- *Norme di Progetto:* spostare gli standard tra i riferimenti informativi, completare le sezioni ancora vuote dei processi, rendere simmetrica la struttura dei processi e aggiungere il capitolo sulle metriche di qualità.
- *Glossario:* correggere il refuso nel nome di un membro del gruppo, evitare la stampa delle lettere senza termini, correggere l'ordine alfabetico e aggiungere i termini mancanti relativi a tecnologie, metriche e processi.
- *Documenti ancora da produrre:* Piano di Progetto (bozza avviata dall'Analista, da condividere con il Responsabile che prosegue il lavoro), Piano di Qualifica (bozza già avviata, da portare in repository) e lettera di presentazione RTB, che verrà redatta più avanti sul modello di quella della candidatura.

== Creazione del repository per il codice del PoC

Il gruppo ha deciso di creare un repository separato per il PoC, destinato al solo codice, con le seguenti indicazioni:
- *Documentazione e codice:* la documentazione resta nel repository esistente. Eventuali documenti che descrivono il PoC vanno mantenuti allineati al codice quando questo viene modificato.
- *Controlli sul repository:* l'Amministratore applica gli stessi controlli del repository della documentazione, in particolare il divieto di caricare direttamente su main, con modifiche tramite branch, e predispone controlli minimi per il codice Rails.
- *Organizzazione del codice:* il codice Rails viene suddiviso in moduli, anziché avere un unico controller che gestisce ogni funzione, per maggiore ordine e facilità di debugging. Si tratta della struttura di deploy e non dell'architettura logica richiesta dal Prof. Cardin.
- *Suddivisione del lavoro:* i Programmatori si dividono lo sviluppo, con Dorde Blagojevic sul frontend e Francesco Furin sul backend, essendo parti sostanzialmente indipendenti. Obiettivo dello Sprint 3 è disporre di una prima base del PoC.
- *Linee guida del PoC:* il Progettista definisce la suddivisione in moduli di Rails, lo schema del database PostgreSQL e i diagrammi architetturali del PoC.
- *Registrazione delle ore:* all'avvio dello sviluppo ogni membro registra le ore svolte sul foglio condiviso. È ammesso l'uso di strumenti di supporto che partano da commit e decisioni del repository, purché i dati siano verificati dal membro.

== Compiti per ruolo nello Sprint 3

- *Responsabile:* prosegue il Piano di Progetto a partire dalla bozza dell'Analista e approva i verbali.
- *Amministratore:* si occupa della parte organizzativa su GitHub (README, template, sito, automazioni e repository del PoC) e redige Norme di Progetto e Piano di Qualifica.
- *Analista:* aggiorna l'Analisi dei Requisiti e il Glossario.
- *Progettista:* redige i verbali, sistema i verbali precedenti e definisce le linee guida del PoC.
- *Programmatori:* sviluppano la base del PoC, con frontend e backend divisi.
- *Verificatore:* verifica i documenti e il codice prodotti, senza redigerne.

== Pianificazione fino a metà gennaio

Il gruppo ha discusso l'organizzazione del periodo della sessione invernale, che il Prof. Vardanega richiede di esporre nel Diario di Bordo:
- entro le vacanze di Natale i documenti principali (Analisi dei Requisiti, Norme di Progetto e gli altri documenti RTB) devono essere in gran parte completati;
- a gennaio le attività si concentrano sulla verifica dei documenti, sul completamento del PoC e sulla preparazione della presentazione RTB e della lettera di presentazione;
- lo studio dell'integrazione con NEXUM, utile in vista dell'MVP, viene rimandato a dopo l'esito della revisione RTB;
- il gruppo valuta di richiedere un ricevimento al Prof. Cardin per discutere i casi d'uso e la formulazione dei requisiti non funzionali.

// ==================== 3. CONCLUSIONI ====================
= Conclusioni

La riunione ha chiuso lo Sprint 2 e avviato lo Sprint 3 della fase RTB. Il gruppo ha assegnato i ruoli per lo Sprint 3 e ha adottato la strategia di adeguamento dei verbali (Opzione B), che lascia invariati i verbali di candidatura e quelli esterni firmati da Eggon, e aggiorna solo la veste formale dei verbali interni già pubblicati. Sono stati definiti gli interventi sul template, sul sito e sulle automazioni, le correzioni ai documenti RTB e la creazione di un repository separato per il codice del PoC. Le priorità dello Sprint 3 sono portare i documenti principali a un buon livello di completezza e produrre una prima base del PoC, rispettando per ogni azione un incaricato individuale e la scadenza di fine Sprint.

#pagebreak()

// ==================== 4. DECISIONI E AZIONI NEL BACKLOG ====================
= Decisioni e azioni nel Backlog

// TODO: inserire i numeri delle Issue con #issue(N) dopo averle create.
// Scadenza: 2026-12-16 = fine dello Sprint 3.

#text(size: 10pt)[
#set table.cell(breakable: false)
#table(
  columns: (3.1cm, 3.5cm, 3.6cm, 2.4cm, 2.0cm, 1.4cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 6pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  [*ID*], [*Decisione*], [*Azione*], [*Incaricato*], [*Scadenza*], table.cell(align: center)[*Issue*],
  [VI\_2026-12-02.D1], [Correzione del template e aggiunta automazione per il controllo.], [Adeguare il template e aggiungere un'automazione per il controllo di refusi, grammatica e conformità al template], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(99)],
  [VI\_2026-12-02.D2], [Correzione del README della documentazione.], [Riscrivere la descrizione del capitolato e correggere refuso e badge errato.], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(98)],
  [VI\_2026-12-02.D3], [Documenti formali del sito divisi in esterni e interni, con lettera di presentazione in evidenza.], [Aggiornare la generazione del sito con le sezioni documenti esterni e interni e la lettera in cima.], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(100)],
  [VI\_2026-12-02.D4], [Glossario automatico: pagina web generata dai termini e marcatura alla prima occorrenza.], [Realizzare l'estrazione dei termini, la pagina `glossario.html` con link nella barra di navigazione e la marcatura automatica.], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(102)],
  [VI\_2026-12-02.D5], [Controllo e correzione Norme di Progetto], [Eseguire controllo e correzione delle Norme di Progetto in vista della pubblicazione], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(115)],
  [VI\_2026-12-02.D6], [Adozione dell'Opzione B per i verbali interni RTB già pubblicati (2026-11-04, 2026-11-11, 2026-11-18).], [Aggiornare i tre verbali al nuovo template e suddividere le azioni plurime in incarichi individuali con scadenza.], [Nicola Bonetto], [2026-12-16], [#issue(101)],
  [VI\_2026-12-02.D7], [Repository separato per il codice del PoC, con gli stessi controlli della documentazione.], [Creare il repository, impedire il caricamento diretto su main e predisporre controlli minimi per Rails.], [Alessandro Rasia dal Polo], [2026-12-16], [—],
  [VI\_2026-12-02.D8], [Codice Rails del PoC suddiviso in moduli.], [Definire lo schema in PostgreSQL, analizzare la pipeline e allineare il contratto del mock/servizi alle specifiche API], [Nicola Bonetto], [2026-12-16], [#issue(4,repo: "PoC---Concierge")],
  [VI\_2026-12-02.D9], [Sviluppo del PoC diviso tra frontend e backend.], [Realizzare la base del frontend del PoC.], [Dorde Blagojevic], [2026-12-16], [#issue(3,repo: "PoC---Concierge")],
  [VI\_2026-12-02.D10], [Sviluppo del PoC diviso tra frontend e backend.], [Configurazione ambiente di sviluppo backend.], [Francesco Furin], [2026-12-16], [#issue(1,repo:"PoC---Concierge")],
  [VI\_2026-12-02.D11], [Sviluppo del PoC diviso tra frontend e backend.], [Creazione e configurazione di Ruby on Rails.], [Francesco Furin], [2026-12-16], [#issue(2,repo: "PoC---Concierge")],
  [VI\_2026-12-02.D12], [Il Verificatore non redige documenti: il Piano di Qualifica passa all'Amministratore.], [Portare in repository e proseguire il Piano di Qualifica.], [Alessandro Rasia dal Polo], [2026-12-16], [#issue(83)],
  [VI\_2026-12-02.D13], [Il Piano di Progetto passa al Responsabile a partire dalla bozza dell'Analista.], [Proseguire il Piano di Progetto.], [Luka Lacic], [2026-12-16], [#issue(116)],
  [VI\_2026-12-02.D14], [Correzione dell'Analisi dei Requisiti secondo le valutazioni e le nuove specifiche API.], [Aggiornare titoli, riferimenti, requisiti non funzionali misurabili, domini dei campi, marcatura del glossario e specifiche API NEXUM v0.6.], [Sara Stefani], [2026-12-16], [#issue(107)],
  [VI\_2026-12-02.D15], [Correzione del Glossario.], [Correggere refuso, ordine alfabetico e pagine vuote, e aggiungere i termini mancanti.], [Sara Stefani], [2026-12-16], [#issue(103)],
)
]