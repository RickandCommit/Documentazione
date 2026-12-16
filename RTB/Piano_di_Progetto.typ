#import "../.github/template/template.typ": *
#show: documento.with(
  titolo: "Piano di Progetto",
  sottotitolo: "Pianificazione, gestione dei rischi e avanzamento per il capitolato C2 (NEXUM Concierge)",
  versione: "v0.2.0",
  data: "2026-12-16",
  stato: "In lavorazione",
  uso: "Esterno",
  destinatari: [Prof. Tullio Vardanega \ Prof. Riccardo Cardin],
)

#set table.cell(breakable: false)
#show heading: set block(sticky: true)

#pagebreak()
#registro-modifiche(
  table.cell(align: center)[0.2.0], table.cell(align: center)[2026-12-16], [Aggiornamento dei rischi, dei periodi di avanzamento, della pianificazione invernale e del controllo economico], [Luka Lacic], [Jatin Bajaj],
  table.cell(align: center)[0.1.0], table.cell(align: center)[2026-11-27], [Prima stesura: analisi dei rischi, previsioni a lungo termine, controllo economico e periodi di avanzamento fino allo Sprint 2], [Sara Stefani], [Dorde Blagojevic],
)

#pagebreak()
#outline(title: "Indice", depth: 3, indent: auto)
#pagebreak()

= Introduzione

== Scopo del documento
Il *Piano di Progetto#super[G]* definisce la tabella di marcia del gruppo *RickandCommit* per la realizzazione di NEXUM Concierge, capitolato#super[G] C2 proposto da *Eggon S.r.l.*, e fa da strumento di coordinamento per il team. Raccoglie la pianificazione delle attività nel tempo, i preventivi e le scadenze, la ripartizione delle responsabilità tra i ruoli, la gestione dei rischi e il controllo delle risorse impiegate.

Il documento è la fonte unica di riferimento per i costi preventivati, i consuntivi e le date di consegna. Gli altri documenti del gruppo rimandano a questo e non ne ripetono le cifre.

== Struttura del documento
Il documento è organizzato in sei macrosezioni.
+ *Introduzione:* scopo del documento, glossario e riferimenti.
+ *Analisi e gestione dei rischi:* classificazione dei rischi che possono emergere durante il progetto, con le relative strategie di mitigazione. La sezione precede la pianificazione perché ne condiziona tempi, impegno e costi.
+ *Previsioni a lungo termine:* modello di sviluppo, preventivo di ore e costi assunto nella Dichiarazione degli Impegni, macro-periodi e rotazione dei ruoli.
+ *Controllo economico:* indicatori usati per confrontare lavoro pianificato, lavoro completato e costi sostenuti.
+ *Periodi di avanzamento:* per ogni sprint, di durata bisettimanale, preventivo di periodo, consuntivo, retrospettiva, misure correttive, aggiornamento della pianificazione e preventivo a finire.
+ *Preventivo a finire complessivo:* riepilogo delle risorse registrate e stima dell'impegno residuo.

== Glossario
Al fine di prevenire ogni ambiguità, i termini specifici del progetto sono raccolti nel *Glossario* del gruppo. I termini definiti nel glossario sono contraddistinti alla prima occorrenza da una "G" ad apice.

== Riferimenti

=== Riferimenti normativi
- *Norme di Progetto#super[G]:* documento interno del gruppo *RickandCommit*, versione `v0.7.0` in lavorazione sul branch `doc/norme-di-progetto` (`RTB/Norme_di_Progetto.typ`).
- *Capitolato d'Appalto C2 — NEXUM Concierge:* documento di specifiche rilasciato da *Eggon S.r.l.*

=== Riferimenti informativi
- *Dichiarazione degli Impegni:* documento di candidatura del gruppo, versione `v1.0.0` del 2026-10-30 (`Candidatura/Dichiarazione_degli_Impegni.typ`), che fissa il preventivo di costo e il monte ore.
- *Analisi dei Requisiti:* versione `v0.15.0` in lavorazione sul branch `doc/analisi_dei_requisiti` (`RTB/Analisi_dei_Requisiti/Analisi_dei_Requisiti.typ`).
- *Glossario:* versione `v0.2.0` in lavorazione sul branch `doc/glossario` (`RTB/Glossario.typ`).
- *Verbali interni:* riunioni del 2026-11-04, 2026-11-11, 2026-11-18, 2026-11-25 e 2026-12-02 (`RTB/Verbali/Interni/`); riunione del 2026-12-09 (branch `verbale/interno-2026-12-09`).
- *Verbali esterni:* incontri con Eggon del 2026-10-26 (candidatura), 2026-11-10, 2026-11-17 e 2026-11-24 (`RTB/Verbali/Esterni/` per gli incontri RTB).
- *Diari di Bordo#super[G]:* presentazioni del 2026-11-09, 2026-11-16, 2026-11-23, 2026-11-30 e 2026-12-14 (`Diapositive/`).

= Analisi e gestione dei rischi

Questa sezione descrive i rischi che possono emergere durante il progetto e le modalità per ridurne la probabilità e l'impatto. Sono individuate quattro famiglie di rischio.
- *Rischi tecnologici:* legati alla scelta e all'uso delle tecnologie adottate.
- *Rischi individuali:* legati a imprevisti o impegni personali dei componenti.
- *Rischi di comunicazione:* legati al coordinamento tra componenti, proponente e docenti.
- *Rischi organizzativi:* legati a un'organizzazione non adatta allo svolgimento delle attività.

I rischi RT1–RT4 e RO1 riprendono quelli già mappati nella Dichiarazione degli Impegni. Per ciascun rischio la tabella indica descrizione, livello, strategia di prevenzione e strategia di mitigazione. I livelli di RT5 e RO2 riprendono le valutazioni proposte nelle linee guida RTB e sono da confermare; per RT1 si mantiene il livello della versione precedente in attesa di un riesame. La tabella viene aggiornata alla fine di ogni sprint, nella fase delle misure correttive.

== Rischi tecnologici
#text(size: 10pt)[
#table(
  columns: (1cm, 4.2cm, 1.5cm, 1fr, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Prevenzione*], [*Mitigazione*]),
  [RT1], [*Adozione di tecnologie poco note.* Il progetto richiede tecnologie nuove per il gruppo: Ruby on Rails, `pgvector` e Amazon Bedrock.], [Medio], [Studio delle tecnologie, predisposizione di un ambiente riproducibile con Docker Compose e realizzazione del prototipo verticale (PoC#super[G]) nella fase 1.], [Ricerca di documentazione e di esempi, confronto con Eggon e revisione delle scelte sulla base del PoC.],
  [RT2], [*Integrazione con le API dei servizi NEXUM.* Ritardi nella disponibilità delle API o dei materiali e variazioni dei contratti possono ostacolare lo sviluppo.], [Medio], [Formalizzazione dei contratti di interfaccia e dei payload JSON con Eggon; controllo della disponibilità e delle autorizzazioni di pubblicazione dei materiali.], [Uso di mock conformi alle specifiche, aggiornamento dei contratti e ricorso a documenti di prova. Il regolamento aziendale resta escluso dai repository pubblici fino all'autorizzazione di Eggon.],
  [RT3], [*Allucinazioni e accuratezza dell'assistente.* Il modello linguistico può produrre risposte non supportate dalle fonti aziendali.], [Alto], [Architettura RAG#super[G] con risposte che riportano riferimenti espliciti alle fonti.], [Astensione nei casi in cui l'informazione sia assente o ambigua e verifica delle risposte rispetto alle fonti.],
  [RT4], [*Integrità e sicurezza delle operazioni transazionali.* La registrazione di richieste di ferie e permessi può produrre invii errati o duplicati.], [Alto], [Anteprima, riepilogo e conferma esplicita prima dell'invio; verifica delle autorizzazioni, chiave di idempotenza e impronta dell'anteprima.], [Ripetizione dell'anteprima e della conferma in caso di variazioni; riutilizzo della stessa chiave di idempotenza nei tentativi della medesima operazione.],
  [RT5], [*Violazione delle regole aziendali.* NEXUM non verifica tutte le regole aziendali, tra cui il preavviso minimo, e può approvare automaticamente le richieste.], [Alto], [Controllo delle regole aziendali prima dell'invio della richiesta.], [Blocco delle richieste non conformi e chiarimento delle regole ambigue con Eggon.],
)
]

== Rischi individuali
#text(size: 10pt)[
#table(
  columns: (1cm, 4.2cm, 1.5cm, 1fr, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Prevenzione*], [*Mitigazione*]),
  [RI1], [*Impegni personali e universitari.* Altri esami e impegni personali dei componenti possono ridurre la disponibilità di ore in alcuni sprint.], [Medio], [Pianificazione delle attività tenendo conto delle disponibilità, delle festività e della sessione di esami. Rotazione dei ruoli e condivisione delle conoscenze.], [Ridistribuzione del carico attraverso il tracciamento delle attività con issue su GitHub.],
)
]

== Rischi di comunicazione
#text(size: 10pt)[
#table(
  columns: (1cm, 4.2cm, 1.5cm, 1fr, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Prevenzione*], [*Mitigazione*]),
  [RC1], [*Divergenza tra proponente e gruppo.* Requisiti o aspettative possono essere interpretati in modo diverso da Eggon e dal gruppo.], [Medio], [Incontri periodici con Eggon e canale Telegram dedicato. Invio anticipato dei documenti per un riscontro puntuale e confronto con i docenti sui dubbi metodologici.], [Richiesta di chiarimenti, aggiornamento dei requisiti e formalizzazione delle decisioni nei verbali esterni.],
)
]

== Rischi organizzativi
#text(size: 10pt)[
#table(
  columns: (1cm, 4.2cm, 1.5cm, 1fr, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Prevenzione*], [*Mitigazione*]),
  [RO1], [*Scostamento rispetto al monte ore preventivato.* Le ore effettive possono discostarsi da quelle preventivate, per eccesso o per difetto.], [Medio], [Controllo settimanale delle ore produttive e dei costi rispetto al preventivo, con intervallo tra 80 e 95 ore per componente.], [Ripianificazione a fine sprint sulla base dei consuntivi e delle stime delle attività residue.],
  [RO2], [*Estensione del perimetro del prodotto.* L'aggiunta di funzionalità oltre quelle concordate può compromettere il rispetto delle scadenze e del budget.], [Medio], [Delimitazione del perimetro dell'MVP#super[G] e distinzione tra requisiti obbligatori e desiderabili.], [Rivalutazione delle priorità e confronto con Eggon prima di estendere il perimetro.],
)
]

= Previsioni a lungo termine

== Modello di sviluppo
Il gruppo adotta un modello di sviluppo iterativo e agile, organizzato in sprint#super[G] di due settimane. Lo sviluppo procede per revisioni e correzioni successive: ogni sprint può modificare quanto prodotto in quelli precedenti.
- I ruoli ruotano con la stessa cadenza degli sprint e il cambio avviene alla chiusura di ciascuno.
- La riunione interna è settimanale, anche in forma rapida, per controllare l'avanzamento.
- Le ore effettive sono registrate nel foglio condiviso, indicando lo sprint di appartenenza.
- L'autore apre una Pull Request solo quando ritiene concluso il lavoro. Il Verificatore#super[G] la rifiuta indicando cosa correggere, finché il lavoro non è conforme.
- I documenti principali della RTB restano in lavorazione sui rispettivi branch dedicati fino alla finalizzazione, secondo quanto stabilito nella riunione del 2026-11-25.

== Preventivo
Nella Dichiarazione degli Impegni (v1.0.0, 2026-10-30) il gruppo ha preventivato un monte ore complessivo di *630 ore produttive*, pari a 90 ore per ciascuno dei sette componenti, e un costo di *12.845,00 €*, che costituisce il limite massimo di spesa. Il lavoro è ripartito in sei ruoli: Responsabile#super[G], Amministratore#super[G], Analista#super[G], Progettista#super[G] e Programmatore#super[G], oltre al Verificatore. Il preventivo è calcolato con le tariffe orarie ufficiali dei ruoli.

#table(
  columns: (1fr, 2.6cm, 2.6cm, 3cm, 2.4cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Ruolo*], [*Costo orario*], [*Ore totali*], [*Costo totale*], [*Quota ore*]),
  [Responsabile], [30,00 €/h], [56], [1.680,00 €], [8,89%],
  [Amministratore], [20,00 €/h], [63], [1.260,00 €], [10,00%],
  [Analista], [25,00 €/h], [84], [2.100,00 €], [13,33%],
  [Progettista], [25,00 €/h], [140], [3.500,00 €], [22,22%],
  [Programmatore], [15,00 €/h], [137], [2.055,00 €], [21,75%],
  [Verificatore], [15,00 €/h], [150], [2.250,00 €], [23,81%],
  [*Totale*], [—], [*630*], [*12.845,00 €*], [*100,00%*],
)

La ripartizione segue tre criteri. Programmazione e verifica assorbono 287 ore (45,56%): la verifica supera di poco la codifica per mantenere un controllo continuo su documenti, test e prototipo. La progettazione ha 140 ore (22,22%), per garantire scelte solide sull'architettura, sull'integrazione del modello linguistico e sulla pipeline di recupero delle fonti. Responsabile, amministratore e analista hanno 203 ore (32,22%), per l'analisi dei requisiti della fase RTB#super[G], l'automazione della documentazione e il coordinamento.

La data ultima di consegna della Product Baseline è il 26 marzo 2027, con completamento della revisione entro la prima metà di aprile 2027.

Secondo quanto concordato nella riunione del 2026-12-09, le attività vengono ridotte durante le festività natalizie e riprendono a pieno ritmo dall'11 gennaio 2027. Durante la sessione invernale il gruppo prevede di proseguire il PoC, la verifica della documentazione e la preparazione della revisione RTB, tenendo conto delle disponibilità dei componenti.

== Macro-periodi
#table(
  columns: (3.4cm, 1fr, 3cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Macro-periodo*], [*Obiettivi*], [*Finestra temporale*]),
  [Fase 1: PoC e RTB], [Analisi di dettaglio dei requisiti e dei casi d'uso con il proponente. PoC verticale per validare la consultazione documentale (RAG su `pgvector`), le chiamate ai modelli linguistici (Amazon Bedrock e `ruby_llm`) e il setup infrastrutturale.], [novembre 2026 – febbraio 2027],
  [Fase 2: sviluppo dell'MVP], [Flusso conversazionale completo e operazioni su ferie e permessi: fonti documentali, connessione con i servizi NEXUM, conferma esplicita e autorizzazioni.], [febbraio 2027 – marzo 2027],
  [Fase 3: validazione, collaudo e rilascio (PB#super[G])], [Test di sistema, di regressione e di sicurezza, rifinitura, manuali utente e manutentore, ambiente di collaudo e consegna della Product Baseline.], [marzo 2027 – 2027-03-26],
)

== Obiettivi della fase RTB
In vista della Requirements and Technology Baseline il gruppo prevede di completare:
- l'Analisi dei Requisiti;
- le Norme di Progetto;
- il Glossario;
- il Piano di Progetto (questo documento);
- il Piano di Qualifica#super[G];
- il Proof of Concept (PoC).

== Rotazione dei ruoli
La tabella riporta le assegnazioni formalizzate nei verbali interni del 2026-11-04, del 2026-11-18 e del 2026-12-02.

#text(size: 10pt)[
#table(
  columns: (2.6cm, 1fr, 1fr, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Ruolo*], [*Sprint 1 \ 2026-11-04 – 2026-11-18*], [*Sprint 2 \ 2026-11-18 – 2026-12-02*], [*Sprint 3 \ 2026-12-02 – 2026-12-16*]),
  [Responsabile], [Francesco Furin], [Sara Stefani], [Luka Lacic],
  [Amministratore], [Dorde Blagojevic], [Luka Lacic], [Alessandro Rasia dal Polo],
  [Analista], [Luka Lacic (Norme di Progetto), Alessandro Rasia dal Polo (casi d'uso)], [Nicola Bonetto, Jatin Bajaj], [Sara Stefani],
  [Progettista], [Non assegnato], [Alessandro Rasia dal Polo, Francesco Furin], [Nicola Bonetto],
  [Programmatore], [Non assegnato], [Non assegnato], [Dorde Blagojevic, Francesco Furin],
  [Verificatore], [Sara Stefani], [Dorde Blagojevic], [Jatin Bajaj],
  [Altri incarichi], [Jatin Bajaj (Glossario), Nicola Bonetto (README e verbale)], [—], [—],
)
]

Per i due incarichi riportati nella riga «Altri incarichi», il verbale interno del 2026-11-04 non specifica il ruolo formale.

= Controllo economico

Alla fine di ogni sprint il Responsabile calcola gli indicatori della gestione del valore guadagnato (EVM#super[G]) e li confronta con il cruscotto del Piano di Qualifica, con cui devono coincidere al centesimo. Il valore pianificato e il valore guadagnato si riferiscono alle attività preventivate, non al costo delle ore registrate.

- *Budget At Completion (BAC):* budget complessivo, pari a 12.845,00 €.
- *Planned Value (PV#super[G]):* valore del lavoro pianificato fino al termine dello sprint.
- *Earned Value (EV#super[G]):* valore preventivato del lavoro effettivamente completato e verificato.
- *Actual Cost (AC#super[G]):* costo effettivamente sostenuto, ricavato dal consuntivo delle ore.
- *Cost Performance Index (CPI#super[G]):* rapporto EV / AC. Un valore pari o superiore a 1 indica un costo in linea o inferiore al previsto.
- *Schedule Performance Index (SPI#super[G]):* rapporto EV / PV. Un valore pari o superiore a 1 indica un avanzamento in linea o in anticipo.
- *Estimate At Completion (EAC) ed Estimate To Complete (ETC):* costo finale stimato e costo ancora da sostenere, ricalcolati nel preventivo a finire.
- *Rapporto tra ore produttive e ore di orologio:* rilevato per ogni sprint dalla colonna «Ore orologio» del foglio condiviso, per stimare con realismo l'impegno residuo fino alla consegna finale.

I costi sono ottenuti moltiplicando le ore produttive per la tariffa del ruolo ricoperto. Le rilevazioni decorrono dal 2026-11-03, data di aggiudicazione. Il budget residuo (BAC meno AC) è distinto dall'ETC, che stima il costo delle attività ancora da svolgere; EAC è la somma di AC ed ETC.

Le tabelle dei consuntivi riportano le ore e i costi disponibili nel registro al 2026-12-16. I dati sono parziali fino al completamento delle registrazioni da parte di tutti i componenti.

= Periodi di avanzamento

Dopo la pianificazione iniziale, ogni sprint segue nell'ordine cinque passi: consuntivo di periodo, retrospettiva#super[G], misure correttive, aggiornamento della pianificazione e preventivo a finire. Il Responsabile dello sprint aggiorna la sezione del proprio sprint e un altro componente la verifica.

== Pre-candidatura
Nel periodo precedente alla candidatura, conclusa il 2026-10-30, il gruppo ha svolto le seguenti attività:
- definizione del nome e del logo del gruppo;
- creazione del repository e del sito per la documentazione, con GitHub Pages;
- analisi dei capitolati di maggior interesse e incontri con le aziende proponenti (verbali esterni del 2026-10-22, 2026-10-26 e 2026-10-28);
- stesura della Valutazione dei Capitolati;
- stesura della Dichiarazione degli Impegni, con il preventivo dei costi;
- stesura della Lettera di Presentazione.

Le attività di pre-candidatura non rientrano nei costi rendicontati dopo l'aggiudicazione.

== Sprint 1 (2026-11-04 – 2026-11-18)

=== Preventivo di periodo
*Attività programmate.* Nella riunione del 2026-11-04 sono state fissate le priorità dello sprint: il primo contatto con Eggon e la correzione del versionamento dei documenti. Sono programmati anche:
- l'apertura del canale Telegram con Eggon;
- l'avvio del Glossario e delle Norme di Progetto;
- l'avvio dell'Analisi dei Requisiti a partire dallo studio del capitolato;
- l'aggiornamento del sito, dei README e del template dei documenti alla fase RTB;
- la definizione ufficiale dei ruoli e della politica di rotazione.

*Rischi attesi.* RT1, adozione di tecnologie poco note.

=== Consuntivo di periodo
*Attività svolte.*
- Primo incontro con Eggon il 2026-11-10, con apertura del canale Telegram e fissazione di un incontro settimanale il martedì alle 17.00. Rivisti i requisiti e definiti i canali di comunicazione.
- Secondo incontro con Eggon il 2026-11-17 per chiarire alcuni requisiti, con verbale esterno firmato dall'azienda.
- Prima versione del Glossario, aggiornata alla fase RTB.
- Prima stesura delle Norme di Progetto, con i processi attivati fino a quel momento.
- Merge in `main` del branch di setup della baseline#super[G] RTB. Repository e GitHub Pages allineati alla fase RTB, e template dei documenti aggiornato.
- Avvio dell'Analisi dei Requisiti, con i primi casi d'uso modellati in PlantUML.

*Rischi manifestati.* RT1: non era ancora chiaro come integrare fra loro le tecnologie selezionate. Risposta: ricerca di documentazione e di esempi e confronto con Eggon.

*Costi.* Le ore produttive registrate per lo sprint sono 28,50, per un costo di 662,50 €. La tabella riporta il consuntivo parziale per ruolo e componente.

#text(size: 10pt)[
#table(
  columns: (1fr, 3.1cm, 2.7cm, 3cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Membro*], [*Ruolo*], [*Ore produttive*], [*Costo*]),
  [Dorde Blagojevic], [Amministratore], [6,00], [120,00 €],
  [Francesco Furin], [Responsabile], [4,00], [120,00 €],
  [Luka Lacic], [Analista], [7,00], [175,00 €],
  [Alessandro Rasia dal Polo], [Analista], [7,50], [187,50 €],
  [Sara Stefani], [Verificatore], [4,00], [60,00 €],
  [*Totale registrato*], [—], [*28,50*], [*662,50 €*],
)
]

=== Retrospettiva
Il livello di avanzamento atteso è stato raggiunto solo in parte: Norme di Progetto e Glossario sono stati avviati e non sono ancora finalizzati. Sono emersi due attriti concreti.
- *Versionamento dei documenti:* nella candidatura il registro delle modifiche non era coerente con la versione del documento. L'errore è stato rilevato nell'analisi delle valutazioni ricevute.
- *Ore di lavoro:* la registrazione delle ore non indicava ancora lo sprint di appartenenza, e questo rende difficile il consuntivo per periodo.

Rispetto al rischio RT1, il confronto con Eggon e la ricerca di esempi hanno permesso di proseguire, ma l'integrazione completa delle tecnologie resta da dimostrare con il PoC.

=== Misure correttive
Il gruppo ha deciso di correggere il versionamento prima di caricare altri documenti, di aggiungere ai documenti il campo del Responsabile dello sprint e di togliere il registro delle modifiche dall'indice, con una modifica al template. Dallo Sprint 2 le ore vengono riportate sul foglio condiviso indicando anche lo sprint di appartenenza. Il controllo della coerenza tra versione e registro delle modifiche e della presenza dello sprint nelle registrazioni consente di verificare le misure adottate. Per RT1 si mantiene il livello originario, poiché l'integrazione delle tecnologie resta da dimostrare.

=== Aggiornamento della pianificazione
*Breve termine:* nello Sprint 2 si completano i casi d'uso, si recepiscono i chiarimenti di Eggon e si avviano il Piano di Progetto, il Piano di Qualifica e la progettazione del PoC. *Lungo termine:* le fasi del calendario di massima restano invariate fino alla consegna del 2027-03-26.

=== Preventivo a finire
Il costo cumulativo registrato al termine dello Sprint 1 è pari a 662,50 € per 28,50 ore produttive. Rispetto al budget iniziale di 12.845,00 €, il margine residuo sulla base delle ore registrate è pari a 12.182,50 €. La differenza rispetto al preventivo iniziale è di 601,50 ore produttive. Queste differenze non rappresentano una stima del lavoro residuo.

== Sprint 2 (2026-11-18 – 2026-12-02)

=== Preventivo di periodo
*Attività programmate.*
- Completamento dell'Analisi dei Requisiti.
- Consegna a Eggon delle specifiche delle API NEXUM e recepimento dei riscontri.
- Avvio del Piano di Progetto e del Piano di Qualifica.
- Definizione dell'architettura del PoC (Ruby on Rails, Amazon Bedrock e `pgvector`) e dei contratti JSON verso NEXUM.

*Rischi attesi.* RT2, integrazione con le API dei servizi NEXUM.

=== Consuntivo di periodo
*Attività svolte.*
- Prosecuzione dell'Analisi dei Requisiti: al 2026-11-30 risultano modellati 33 casi d'uso e censiti 69 requisiti. La versione v0.11.0 del 2026-12-01 recepisce le specifiche API NEXUM v0.4 e i chiarimenti dell'incontro del 2026-11-24.
- Definizione dei dati attesi dal Concierge, invio a Eggon e ricezione delle specifiche delle API con endpoint e codici di errore.
- Incontro con Eggon del 2026-11-24, con approfondimenti su idempotenza, autenticazione OAuth e perimetro del PoC. Il relativo verbale esterno firmato è disponibile nel repository della documentazione.
- Studio delle specifiche API e delle alternative per la Knowledge Base di Amazon Bedrock; lo studio condiviso su Notion è discusso nella riunione del 2026-11-25.
- Predisposizione della struttura del repository e del workflow di generazione dei diagrammi PlantUML (#issue(80)); correzione della nomenclatura dei PDF e dei duplicati (#issue(95)).
- Definizione della struttura e avvio delle bozze del Piano di Progetto e del Piano di Qualifica.

*Rischi manifestati.* RT2: iniziale mancanza di documentazione e indisponibilità degli endpoint di test. Le specifiche ricevute consentono di proseguire l'analisi senza attendere l'ambiente reale, ma l'integrazione non è ancora dimostrata.

*Costi.* Le ore produttive registrate per lo sprint sono 34,50, per un costo di 765,00 €. La tabella riporta il consuntivo parziale per ruolo e componente.

#text(size: 10pt)[
#table(
  columns: (1fr, 3.1cm, 2.7cm, 3cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Membro*], [*Ruolo*], [*Ore produttive*], [*Costo*]),
  [Jatin Bajaj], [Analista], [7,00], [175,00 €],
  [Dorde Blagojevic], [Verificatore], [8,00], [120,00 €],
  [Francesco Furin], [Progettista], [4,50], [112,50 €],
  [Luka Lacic], [Amministratore], [5,50], [110,00 €],
  [Alessandro Rasia dal Polo], [Progettista], [4,50], [112,50 €],
  [Sara Stefani], [Responsabile], [2,00], [60,00 €],
  [Nicola Bonetto], [Analista], [3,00], [75,00 €],
  [*Totale registrato*], [—], [*34,50*], [*765,00 €*],
)
]

=== Retrospettiva
Gli obiettivi sono stati raggiunti parzialmente: è stata completata una prima modellazione dei requisiti, sono state avviate le bozze dei due Piani e sono stati definiti i contratti attesi per NEXUM. Rimangono da completare gli adeguamenti dei documenti e la validazione delle tecnologie tramite il PoC.

- *Disponibilità dei servizi NEXUM (RT2):* le specifiche fornite da Eggon hanno ridotto l'incertezza sul contratto, ma al 2026-11-30 l'ambiente di test non era ancora disponibile. La mitigazione è risultata utile per l'analisi, non ancora verificabile sull'integrazione reale.
- *Completezza e conformità documentale:* nella riunione del 2026-12-02 sono stati individuati interventi su contenuto, struttura e convenzioni dei documenti RTB. I controlli adottati fino a quel momento non sono stati sufficienti a prevenire tutte le difformità rilevate.
- *Rendicontazione (RO1):* la rendicontazione delle ore per sprint è risultata incompleta.

=== Misure correttive
Nella riunione del 2026-12-02 il gruppo ha stabilito di:
- adeguare i documenti RTB e il template Typst, estendendo i controlli automatici (#issue(99), #issue(115), #issue(107), #issue(103));
- adottare la marcatura automatica del Glossario (#issue(102)) e adeguare formalmente i verbali interni già pubblicati (#issue(101));
- creare un repository separato per il PoC, con controlli minimi sul codice e divisione dello sviluppo tra frontend e backend;
- registrare le ore svolte sul foglio condiviso, verificando i dati eventualmente ricostruiti a partire da commit e decisioni.

Per RT1 e RT2 il PoC e la definizione dei contratti dei servizi rimangono le misure di riferimento. Per RO1 si mantiene la rendicontazione per sprint. Per RT2 si mantiene il livello originario, poiché la disponibilità dei servizi non è ancora dimostrata. Il rispetto delle nuove convenzioni documentali viene controllato attraverso le verifiche automatiche.

=== Aggiornamento della pianificazione
*Breve termine:* nello Sprint 3 proseguono i documenti RTB, gli interventi su template, sito e automazioni e la realizzazione della prima base del PoC, con incarichi individuali e scadenza del 2026-12-16.

*Lungo termine:* secondo il verbale del 2026-12-02, entro le vacanze di Natale i documenti principali devono essere in gran parte completati. A gennaio le attività si concentrano sulla verifica dei documenti, sul completamento del PoC e sulla preparazione della presentazione e della lettera RTB. Lo studio dell'integrazione con NEXUM in vista dell'MVP è rimandato a dopo l'esito della revisione RTB. La scadenza finale del 2027-03-26 rimane invariata.

=== Preventivo a finire
Il costo cumulativo registrato al termine dello Sprint 2 è pari a 1.427,50 € per 63,00 ore produttive. Rispetto al preventivo iniziale il margine residuo sulla base delle ore registrate è pari a 11.417,50 € e la differenza rispetto al monte ore iniziale è di 567,00 ore produttive. Queste differenze non rappresentano una stima del lavoro residuo.

== Sprint 3 (2026-12-02 – 2026-12-16)

=== Preventivo di periodo
*Attività programmate.* Secondo le decisioni della riunione del 2026-12-02:
- Proseguire il Piano di Progetto (#issue(116)) e il Piano di Qualifica (#issue(83)).
- Aggiornare le Norme di Progetto (#issue(115)), l'Analisi dei Requisiti (#issue(107)) e il Glossario (#issue(103)).
- Adeguare README, template, sito e automazioni (#issue(98), #issue(99), #issue(100), #issue(102)), nonché la veste formale dei verbali interni RTB (#issue(101)).
- Predisporre il repository separato del PoC, con i controlli sul codice; definire i moduli Rails, lo schema PostgreSQL, la pipeline e il contratto dei servizi (issue 4 del PoC).
- Configurare l'ambiente di sviluppo backend e Ruby on Rails (issue 1 e 2 del PoC) e realizzare la base del frontend (issue 3 del PoC).

*Rischi attesi.* RT1, adozione di tecnologie poco note; RT2, integrazione con le API dei servizi NEXUM.

=== Consuntivo di periodo
*Attività svolte.* Le evidenze documentali disponibili fino al 2026-12-14 e le attività riportate nel registro ore al 2026-12-16 consentono di ricostruire il seguente avanzamento, in attesa del consuntivo definitivo dello sprint.
- Adeguamento del template, delle automazioni e del sito, con attivazione del controllo sui verbali e pubblicazione della pagina web del Glossario; suddivisione dello script di generazione del sito in moduli.
- Aggiornamento delle Norme di Progetto alla v0.7.0, dell'Analisi dei Requisiti alla v0.15.0 e del Glossario alla v0.2.0 sui rispettivi branch. Prosecuzione del Piano di Progetto; completamento delle Norme di Progetto, del Piano di Qualifica e revisione dei casi d'uso ancora da ultimare, come riportato nel Diario di Bordo del 2026-12-14.
- Creazione del repository del PoC, studio delle tecnologie e definizione della struttura. Sul branch backend sono presenti la configurazione Docker Compose, i servizi Rails per la consultazione documentale e le richieste operative, gli adattatori per NEXUM e i relativi sorgenti di test. Sul branch frontend sono presenti la struttura Angular, i gateway mock e HTTP, la gestione dello stato della chat e i sorgenti di test.
- Preparazione e aggiornamento del Diario di Bordo del 2026-12-14 (#issue(124)) e aggiornamento del Piano di Progetto alla v0.2.0 (#issue(116)), come riportato nel registro ore.
- Ricezione delle specifiche API NEXUM v0.8 e accesso all'ambiente di test, come riportato nel Diario di Bordo del 2026-12-14; studio e prove delle API tramite Bruno. La disponibilità dei sorgenti e dell'ambiente non attesta il superamento dei test né il funzionamento dell'integrazione.

*Criticità rilevate.* Il Diario di Bordo del 2026-12-14 segnala incertezze nella rappresentazione delle situazioni di errore nei casi d'uso. Le azioni previste sono l'approfondimento del materiale indicato dal Prof. Cardin e il confronto con il docente. Resta inoltre da chiarire la collocazione della documentazione dell'architettura del PoC.

*Costi.* Al 2026-12-16 sono attribuite esplicitamente allo sprint 30,00 ore produttive, per un costo di 700,00 €. Altre 8,50 ore di amministrazione, per 170,00 €, sono registrate senza indicazione dello sprint e devono essere confermate prima di includerle nel consuntivo di periodo.

#text(size: 10pt)[
#table(
  columns: (1fr, 3.1cm, 2.7cm, 3cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Membro*], [*Ruolo*], [*Ore produttive*], [*Costo*]),
  [Alessandro Rasia dal Polo], [Amministratore], [0,50], [10,00 €],
  [Sara Stefani], [Analista], [11,50], [287,50 €],
  [Francesco Furin], [Programmatore], [8,00], [120,00 €],
  [Nicola Bonetto], [Progettista], [3,50], [87,50 €],
  [Luka Lacic], [Responsabile], [6,50], [195,00 €],
  [*Totale registrato in S3*], [—], [*30,00*], [*700,00 €*],
)
]

= Preventivo a finire complessivo

Il budget complessivo rimane pari a 12.845,00 € per 630 ore produttive. La tabella riporta le ore e i costi registrati al 2026-12-16, inclusi i dati parziali dello Sprint 3 e le ore non ancora attribuite a uno sprint.

#table(
  columns: (1fr, 3.1cm, 3.1cm, 3.1cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Periodo*], [*Ore registrate*], [*Costo registrato*], [*Costo cumulativo*]),
  [Sprint 1], [28,50], [662,50 €], [662,50 €],
  [Sprint 2], [34,50], [765,00 €], [1.427,50 €],
  [Sprint 3 (parziale)], [30,00], [700,00 €], [2.127,50 €],
  [Registrazioni senza sprint], [8,50], [170,00 €], [2.297,50 €],
  [*Totale*], [*101,50*], [*2.297,50 €*], [*2.297,50 €*],
)

Il costo registrato rappresenta il 17,89% del budget complessivo. Il margine residuo sulla base delle ore registrate è di 10.547,50 €, mentre la differenza rispetto alle ore preventivate è di 528,50 ore. Queste differenze non costituiscono una stima del lavoro residuo.
