#import "../.github/template/template.typ": *
#show: documento.with(
  titolo: "Piano di Progetto",
  sottotitolo: "Pianificazione, gestione dei rischi e avanzamento per il capitolato C2 (NEXUM Concierge)",
  versione: "v0.1.0",
  data: "2026-11-27",
  stato: "In lavorazione",
  uso: "Esterno",
  destinatari: [Prof. Tullio Vardanega \ Prof. Riccardo Cardin],
)

#set table.cell(breakable: false)
#show heading: set block(sticky: true)

#pagebreak()
#registro-modifiche(
  table.cell(align: center)[0.1.0], table.cell(align: center)[2026-11-27], [Prima stesura: analisi dei rischi, previsioni a lungo termine, controllo economico e periodi di avanzamento fino allo Sprint 2], [Sara Stefani], [Dorde Blagojevic],
)

= Introduzione

== Scopo del documento
Il *Piano di Progetto#super[G]* definisce la tabella di marcia del gruppo *RickandCommit* per la realizzazione di NEXUM Concierge, capitolato#super[G] C2 proposto da *Eggon S.r.l.*, e fa da strumento di coordinamento per il team. Raccoglie la pianificazione delle attività nel tempo, i preventivi e le scadenze, la ripartizione delle responsabilità tra i ruoli, la gestione dei rischi e il controllo delle risorse impiegate.

Il documento è la fonte unica di riferimento per i costi preventivati, i consuntivi e le date di consegna. Gli altri documenti del gruppo rimandano a questo e non ne ripetono le cifre.

== Struttura del documento
Il documento è organizzato in cinque macrosezioni.
+ *Introduzione:* scopo del documento, glossario e riferimenti.
+ *Analisi e gestione dei rischi:* classificazione dei rischi che possono emergere durante il progetto, con le relative strategie di mitigazione. La sezione precede la pianificazione perché ne condiziona tempi, impegno e costi.
+ *Previsioni a lungo termine:* modello di sviluppo, preventivo di ore e costi assunto nella Dichiarazione degli Impegni, macro-periodi e rotazione dei ruoli.
+ *Controllo economico:* indicatori usati per confrontare lavoro pianificato, lavoro completato e costi sostenuti.
+ *Periodi di avanzamento:* per ogni sprint, di durata bisettimanale, preventivo di periodo, consuntivo, retrospettiva, misure correttive, aggiornamento della pianificazione e preventivo a finire.

== Glossario
Al fine di prevenire ogni ambiguità, i termini specifici del progetto sono raccolti nel *Glossario* del gruppo. I termini definiti nel glossario sono contraddistinti alla prima occorrenza da una "G" ad apice.

== Riferimenti

=== Riferimenti normativi
- *Norme di Progetto#super[G]:* documento interno del gruppo *RickandCommit*, versione `v0.1.0` (`RTB/Norme_di_Progetto.typ`).
- *Capitolato d'Appalto C2 — NEXUM Concierge:* documento di specifiche rilasciato da *Eggon S.r.l.*

=== Riferimenti informativi
- *Dichiarazione degli Impegni:* documento di candidatura del gruppo, versione `v1.0.0` del 2026-10-30 (`Candidatura/Dichiarazione_degli_Impegni.typ`), che fissa il preventivo di costo e il monte ore.
- *Analisi dei Requisiti:* versione `v0.10.0` (`RTB/Analisi_dei_Requisiti/Analisi_dei_Requisiti.typ`).
- *Glossario:* versione `v0.1.0` (`RTB/Glossario.typ`).
- *Verbali interni ed esterni* del gruppo (`RTB/Verbali/`).
- *Diari di Bordo#super[G]* del gruppo.

= Analisi e gestione dei rischi

Questa sezione descrive i rischi che possono emergere durante il progetto e le modalità per ridurne l'impatto. Sono individuate quattro famiglie di rischio.
- *Rischi tecnologici:* legati alla scelta e all'uso delle tecnologie adottate.
- *Rischi individuali:* legati a imprevisti o impegni personali dei componenti.
- *Rischi di comunicazione:* legati al coordinamento tra componenti, proponente e docenti.
- *Rischi organizzativi:* legati a un'organizzazione non adatta allo svolgimento delle attività.

I rischi RT1–RT4 e RO1 riprendono quelli già mappati nella Dichiarazione degli Impegni. Per ciascun rischio la tabella indica descrizione, livello e strategia di mitigazione. La tabella viene aggiornata alla fine di ogni sprint, nella fase delle misure correttive.

== Rischi tecnologici
#table(
  columns: (1.4cm, 5.4cm, 1.7cm, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Strategia di mitigazione*]),
  [RT1], [*Adozione di tecnologie poco note.* Il progetto richiede tecnologie nuove per il gruppo: Ruby on Rails, `pgvector` e Amazon Bedrock.], [Medio], [Realizzazione precoce di spike tecnici e del prototipo verticale (PoC#super[G]) nella Fase 1, per padroneggiare la toolchain prima della codifica intensiva dell'MVP#super[G].],
  [RT2], [*Integrazione con le API dei servizi NEXUM.* Le API NEXUM non sono ancora disponibili: il gruppo dispone del documento di specifiche, ma non di un ambiente di test. Le firme e i contratti possono ancora cambiare.], [Medio], [Formalizzazione tempestiva dei contratti di interfaccia e dei payload JSON in collaborazione con i tecnici di Eggon. Uso di mock conformi durante lo sviluppo locale, per evitare dipendenze bloccanti.],
  [RT3], [*Allucinazioni e accuratezza dell'assistente.* Il modello linguistico può produrre risposte non supportate dalle fonti aziendali.], [Alto], [Architettura RAG#super[G] con risposte che riportano riferimenti espliciti alle fonti. Gestione deterministica e astensione nei casi in cui l'informazione sia assente o ambigua.],
  [RT4], [*Integrità e sicurezza delle operazioni transazionali.* La registrazione di richieste di ferie e permessi può produrre invii errati o duplicati.], [Alto], [Riepilogo e richiesta di conferma esplicita prima dell'invio. Uso delle chiavi di idempotenza previste da Eggon. Verifica delle autorizzazioni.],
)

== Rischi individuali
#table(
  columns: (1.4cm, 5.4cm, 1.7cm, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Strategia di mitigazione*]),
  [RI1], [*Impegni personali e universitari.* Altri esami e impegni personali dei componenti possono ridurre la disponibilità di ore in alcuni sprint.], [Medio], [Pianificazione delle attività tenendo conto delle disponibilità. Rotazione dei ruoli e condivisione delle conoscenze per evitare colli di bottiglia su una sola persona. Tracciamento di ogni attività con una issue su GitHub, per ridistribuire subito il carico.],
)

== Rischi di comunicazione
#table(
  columns: (1.4cm, 5.4cm, 1.7cm, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Strategia di mitigazione*]),
  [RC1], [*Divergenza tra proponente e gruppo.* Requisiti o aspettative possono essere interpretati in modo diverso da Eggon e dal gruppo.], [Medio], [Incontri periodici con Eggon e canale Telegram dedicato. Invio anticipato dei documenti per un riscontro puntuale. Verbali esterni firmati dall'azienda.],
)

== Rischi organizzativi
#table(
  columns: (1.4cm, 5.4cm, 1.7cm, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*ID*], [*Descrizione*], [*Livello*], [*Strategia di mitigazione*]),
  [RO1], [*Scostamento rispetto al monte ore preventivato.* Le ore effettive possono discostarsi da quelle preventivate, per eccesso o per difetto.], [Medio], [Tracciamento delle ore effettive rispetto a quelle preventivate, con soglia tra 80 e 95 ore per componente. Delimitazione rigorosa del perimetro dell'MVP al solo ambito ferie e permessi, evitando estensioni fuori ambito. Ripianificazione a fine sprint sulla base dei dati raccolti.],
)

= Previsioni a lungo termine

== Modello di sviluppo
Il gruppo adotta un modello di sviluppo iterativo e agile, organizzato in sprint#super[G] di due settimane. Lo sviluppo procede per revisioni e correzioni successive: ogni sprint può modificare quanto prodotto in quelli precedenti.
- I ruoli ruotano con la stessa cadenza degli sprint e il cambio avviene alla chiusura di ciascuno.
- La riunione interna è settimanale, anche in forma rapida, per controllare l'avanzamento.
- Le ore effettive sono registrate nel foglio condiviso, indicando lo sprint di appartenenza.
- L'autore apre una Pull Request solo quando ritiene concluso il lavoro. Il Verificatore#super[G] la rifiuta indicando cosa correggere, finché il lavoro non è conforme.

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

== Macro-periodi
#table(
  columns: (3.4cm, 1fr, 3cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Macro-periodo*], [*Obiettivi*], [*Finestra temporale*]),
  [Fase 1: PoC e RTB], [Analisi di dettaglio dei requisiti e dei casi d'uso con il proponente. PoC verticale per validare la consultazione documentale (RAG su `pgvector`), le chiamate ai modelli linguistici (Amazon Bedrock e `ruby_llm`) e il setup infrastrutturale.], [Novembre 2026 – Febbraio 2027],
  [Fase 2: sviluppo dell'MVP], [Flusso conversazionale completo e operazioni su ferie e permessi: fonti documentali, connessione con i servizi NEXUM, conferma esplicita e autorizzazioni.], [Febbraio 2027 – Marzo 2027],
  [Fase 3: validazione, collaudo e rilascio (PB#super[G])], [Test di sistema, di regressione e di sicurezza, rifinitura, manuali utente e manutentore, ambiente di collaudo e consegna della Product Baseline.], [Marzo 2027 – 2027-03-26],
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
La tabella riporta chi ha ricoperto, o ricopre, ciascun ruolo negli sprint della fase RTB, secondo i verbali interni.

#table(
  columns: (3cm, 1fr, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Ruolo*], [*Sprint 1* \ 2026-11-04 – 2026-11-18], [*Sprint 2* \ 2026-11-18 – 2026-12-02]),
  [Responsabile], [Francesco Furin], [Sara Stefani],
  [Amministratore], [Dorde Blagojevic], [Luka Lacic],
  [Analista], [Luka Lacic (Norme di Progetto), Alessandro Rasia dal Polo (casi d'uso)], [Nicola Bonetto, Jatin Bajaj],
  [Progettista], [Non assegnato], [Alessandro Rasia dal Polo, Francesco Furin],
  [Programmatore], [Non assegnato], [Non assegnato],
  [Verificatore], [Sara Stefani], [Dorde Blagojevic],
)

= Controllo economico

Alla fine di ogni sprint il Responsabile calcola gli indicatori della gestione del valore guadagnato (EVM#super[G]) e li confronta con il cruscotto del Piano di Qualifica, con cui devono coincidere al centesimo.

- *Budget At Completion (BAC):* budget complessivo, pari a 12.845,00 €.
- *Planned Value (PV#super[G]):* valore del lavoro pianificato fino al termine dello sprint.
- *Earned Value (EV#super[G]):* valore del lavoro effettivamente completato e verificato.
- *Actual Cost (AC#super[G]):* costo effettivamente sostenuto, ricavato dal consuntivo delle ore.
- *Cost Performance Index (CPI#super[G]):* rapporto EV / AC. Un valore pari o superiore a 1 indica un costo in linea o inferiore al previsto.
- *Schedule Performance Index (SPI#super[G]):* rapporto EV / PV. Un valore pari o superiore a 1 indica un avanzamento in linea o in anticipo.
- *Estimate At Completion (EAC) ed Estimate To Complete (ETC):* costo finale stimato e costo ancora da sostenere, ricalcolati nel preventivo a finire.
- *Rapporto tra ore produttive e ore di orologio:* rilevato per ogni sprint dalla colonna «Ore orologio» del foglio condiviso, per stimare con realismo l'impegno residuo fino alla consegna finale.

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

*Costi.* Distribuzione dei ruoli e rendicontazione delle ore dello sprint.

#table(
  columns: (3cm, 1fr, 2.6cm, 2.6cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Ruolo*], [*Membro*], [*Ore previste*], [*Ore reali*]),
  [Responsabile], [Francesco Furin], [—], [—],
  [Amministratore], [Dorde Blagojevic], [—], [—],
  [Analista], [Luka Lacic, Alessandro Rasia dal Polo], [—], [—],
  [Verificatore], [Sara Stefani], [—], [—],
)

=== Retrospettiva
Il livello di avanzamento atteso è stato raggiunto solo in parte: Norme di Progetto e Glossario esistono, ma restano fuori dal ramo principale. Sono emersi due attriti concreti.
- *Versionamento dei documenti:* nella candidatura il registro delle modifiche non era coerente con la versione del documento. L'errore è stato rilevato nell'analisi delle valutazioni ricevute.
- *Ore di lavoro:* la registrazione delle ore non indicava ancora lo sprint di appartenenza, e questo rende difficile il consuntivo per periodo.

Rispetto al rischio RT1, il confronto con Eggon e la ricerca di esempi hanno permesso di proseguire, ma l'integrazione completa delle tecnologie resta da dimostrare con il PoC.

=== Misure correttive
Il gruppo ha deciso di correggere il versionamento prima di caricare altri documenti, di aggiungere ai documenti il campo del Responsabile dello sprint e di togliere il registro delle modifiche dall'indice, con una modifica al template. Dallo Sprint 2 le ore vengono riportate sul foglio condiviso indicando anche lo sprint di appartenenza. La tabella dei rischi non cambia.

=== Aggiornamento della pianificazione
*Breve termine:* nello Sprint 2 si completano i casi d'uso, si recepiscono i chiarimenti di Eggon e si avviano il Piano di Progetto, il Piano di Qualifica e la progettazione del PoC. *Lungo termine:* le fasi del calendario di massima restano invariate fino alla consegna del 2027-03-26.

=== Preventivo a finire
Il preventivo a finire parte dal budget residuo, cioè BAC meno AC, con AC calcolato sulle ore del consuntivo. Il rapporto tra ore produttive e ore di orologio viene rilevato dalla colonna «Ore orologio» del foglio condiviso.

== Sprint 2 (2026-11-18 – 2026-12-02)

=== Preventivo di periodo
*Attività programmate.*
- Completamento dell'Analisi dei Requisiti.
- Consegna a Eggon delle specifiche delle API NEXUM e recepimento dei riscontri.
- Avvio del Piano di Progetto e del Piano di Qualifica.
- Definizione dell'architettura del PoC (Ruby on Rails, Amazon Bedrock e `pgvector`) e dei contratti JSON verso NEXUM.

*Rischi attesi.* RT2, integrazione con le API dei servizi NEXUM.

=== Consuntivo di periodo
Lo sprint è in corso. Alla data del presente documento sono state svolte queste attività.
- Analisi dei Requisiti: modellati i casi d'uso (UC1–UC15) in cinque macroaree, con requisiti e tracciamento.
- Specifiche delle API NEXUM: definiti i dati attesi dal Concierge e ricevuto il documento di Eggon con endpoint ed errori.
- Organizzazione del repository per Analisi dei Requisiti e diagrammi.
- Terzo incontro con Eggon il 2026-11-24: chiarite idempotenza, flusso OAuth, assenza di paginazione, backoffice minimale e perimetro di PoC e MVP. Verbale approvato il 2026-11-25 e firmato il 2026-11-26.
- Avvio della struttura del Piano di Progetto.

*Rischi manifestati.* RT2: mancanza di documentazione NEXUM da cui ricavare le API. Risposta: specifiche definite dal gruppo, confronto con Eggon e documento di specifiche fornito dall'azienda.

*Costi.* Distribuzione dei ruoli e rendicontazione delle ore dello sprint.

#table(
  columns: (3cm, 1fr, 2.6cm, 2.6cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Ruolo*], [*Membro*], [*Ore previste*], [*Ore reali*]),
  [Responsabile], [Sara Stefani], [—], [—],
  [Amministratore], [Luka Lacic], [—], [—],
  [Analista], [Nicola Bonetto, Jatin Bajaj], [—], [—],
  [Progettista], [Alessandro Rasia dal Polo, Francesco Furin], [—], [—],
  [Verificatore], [Dorde Blagojevic], [—], [—],
)

La retrospettiva, le misure correttive, l'aggiornamento della pianificazione e il preventivo a finire dello Sprint 2 vengono compilati alla chiusura dello sprint.

== Sprint 3 (2026-12-02 – 2026-12-16)

=== Preventivo di periodo
Lo sprint non è ancora iniziato. Le attività programmate sono:
- analisi tecnica ed economica su Amazon Bedrock Knowledge Base, da presentare a Eggon;
- recepimento del riscontro di Eggon sulla bozza dell'Analisi dei Requisiti;
- completamento del Piano di Progetto e avvio del Piano di Qualifica.

I ruoli dello sprint vengono assegnati alla riunione di rotazione che chiude lo Sprint 2. Consuntivo e fasi successive vengono compilati alla chiusura dello sprint.

= Preventivo a finire complessivo

Il budget complessivo è di 12.845,00 € per 630 ore produttive. Alla data del presente documento il consuntivo delle ore degli sprint non è ancora stato chiuso: gli indicatori AC, EV, CPI, SPI, EAC ed ETC non sono quindi calcolati. Vengono riportati in questo documento alla chiusura del consuntivo, con gli stessi valori del cruscotto del Piano di Qualifica.
