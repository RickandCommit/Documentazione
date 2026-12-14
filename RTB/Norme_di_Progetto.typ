#import "../.github/template/template.typ": *

#show: documento.with(
  titolo: "Norme di Progetto",
  sottotitolo: "Modalità di lavoro del gruppo per la realizzazione \ndel capitolato C2 – NEXUM Concierge",
  versione: "v0.7.0",
  data: "2026-12-11",
  stato: "In redazione",
  uso: "Interno",
  esito-verifica: "In attesa",
  destinatari: [Prof. Tullio Vardanega \ Prof. Riccardo Cardin \ Eggon S.r.l.],
)

#pagebreak()

// ==================== REGISTRO DELLE MODIFICHE ====================
#registro-modifiche(
  table.cell(align: center)[0.7.0], table.cell(align: center)[2026-14-11], [Rivista sezione verifica], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.6.1], table.cell(align: center)[2026-14-11], [Cambiato nome repo PoC], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.6.0], table.cell(align: center)[2026-13-11], [Rivista sezione automazioni], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.5.0], table.cell(align: center)[2026-13-11], [Aggiunta sezione metriche], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.4.0], table.cell(align: center)[2026-12-11], [Rivista sezione processi primari], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.3.0], table.cell(align: center)[2026-12-11], [Rivista sezione di tailoring], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.2.1], table.cell(align: center)[2026-12-11], [Aggiornata descrizione processi di supporto e organizzativi], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.2.0], table.cell(align: center)[2026-12-11], [Aggiunte nuove sezioni], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.1.1], table.cell(align: center)[2026-12-11], [Fonte informativa spostata nella sezione corretta], [Alessandro Rasia dal Polo], [Jatin Bajaj],
  table.cell(align: center)[0.1.0], table.cell(align: center)[2026-11-11], [Prima stesura dell'introduzione, del tailoring e delle procedure relative ai processi di supporto e organizzativi], [Luka Lacic], [Sara Stefani],
)

#counter(heading).update(0)

#pagebreak()
#outline(title: "Indice")
#pagebreak()


= Introduzione

== Scopo del documento

Il presente documento definisce le norme e le modalità di lavoro che il gruppo RickandCommit adotta per lo svolgimento del progetto didattico di Ingegneria del Software, nell'anno accademico 2026/2027 presso l'Università di Padova.

Le norme disciplinano le attività del gruppo, le procedure da seguire e gli strumenti utilizzati, con l'obiettivo di garantire un'organizzazione del lavoro uniforme, efficace e verificabile. Il documento costituisce riferimento normativo vincolante per tutti gli altri documenti prodotti dal gruppo.

Il documento prende come riferimento informativo lo standard ISO/IEC 12207:1995, che distingue i processi del ciclo di vita del software in primari, di supporto e organizzativi. I processi vengono adattati alle caratteristiche e alle necessità del progetto, nel rispetto del Regolamento del Progetto Didattico.

Le Norme di Progetto vengono sviluppate in modo incrementale e aggiornate durante l'avanzamento del progetto. Ogni nuova attività deve essere normata prima della sua esecuzione, mentre le procedure già adottate possono essere riviste per migliorare il modo di lavorare del gruppo.

Tutti i componenti di RickandCommit sono tenuti a conoscere e rispettare le norme contenute nella versione vigente del documento.

== Scopo del prodotto

Il capitolato C2 — NEXUM Concierge, proposto dall'azienda Eggon S.r.l., prevede la realizzazione di un assistente conversazionale basato sull'intelligenza artificiale, destinato a supportare gli utenti della piattaforma NEXUM.

L'obiettivo è consentire agli utenti di interagire con il sistema attraverso il linguaggio naturale, per consultare informazioni e regolamenti aziendali, ottenere indicazioni sulle funzionalità della piattaforma, accedere ai propri dati personali autorizzati ed eseguire operazioni tramite i servizi disponibili.

Il perimetro iniziale del prodotto riguarda la gestione di ferie e permessi, comprendendo la consultazione delle informazioni, l'accesso ai dati personali autorizzati e la preparazione e l'invio delle richieste, previa conferma esplicita dell'utente. L'approvazione delle richieste rimane affidata ai processi esistenti della piattaforma NEXUM.

== Glossario

Per evitare ambiguità nell'interpretazione dei termini utilizzati nella documentazione, il gruppo RickandCommit adotta un Glossario contenente le definizioni dei termini tecnici, degli acronimi e delle espressioni di significato non immediato.

La prima occorrenza di un termine presente nel Glossario viene contrassegnata dalla lettera G ad apice, secondo la seguente convenzione:

#align(center)[termine#super[G]]

Il Glossario viene aggiornato durante lo svolgimento del progetto, in modo da includere i nuovi termini introdotti e mantenere coerenti le definizioni utilizzate nei documenti. Il Glossario viene pubblicato sia in formato PDF sia come pagina web consultabile sul sito web tramite la pipeline di pubblicazione automatica.

== Riferimenti

=== Riferimenti normativi

- #link("https://www.math.unipd.it/\~tullio/IS-1/2026/Dispense/PD1.pdf")[#text(fill: rgb("#2563EB"))[*Regolamento del Progetto Didattico*]] — Ingegneria del Software, A.A. 2026/2027. \
  Ultimo accesso: 2026-11-06.

=== Riferimenti informativi

- #link("https://www.math.unipd.it/\~tullio/IS-1/2026/Progetto/C2-Concierge.pdf")[#text(fill: rgb("#2563EB"))[*Capitolato C2 — NEXUM Concierge*]] — Eggon S.r.l. \
  Ultimo accesso: 2026-11-06.

- #link("https://www.math.unipd.it/\~tullio/IS-1/2026/Progetto/C2p.pdf")[#text(fill: rgb("#2563EB"))[*Presentazione del capitolato C2 — NEXUM Concierge*]] — Eggon S.r.l. \
  Ultimo accesso: 2026-11-06.

- #link("https://www.math.unipd.it/\~tullio/IS-1/2026/")[#text(fill: rgb("#2563EB"))[*Materiale didattico del corso di Ingegneria del Software*]] — A.A. 2026/2027. \
  Ultimo accesso: AAAA-MM-GG *(da verificare prima del rilascio)*.

- #link("https://www.math.unipd.it/\~tullio/IS-1/2009/Approfondimenti/ISO_12207-1995.pdf")[#text(fill: rgb("#2563EB"))[*Standard ISO/IEC 12207:1995*]] — Software Life Cycle Processes. \
  Ultimo accesso: 2026-11-06.

- *Glossario* (vX.Y.Z — *versione esatta da allineare al rilascio*) — RickandCommit.

- #link("https://github.com/RickandCommit/Documentazione")[#text(fill: rgb("#2563EB"))[*Repository della documentazione*]] — RickandCommit. \
  Ultimo accesso: AAAA-MM-GG *(da verificare prima del rilascio)*.

- #link("https://github.com/RickandCommit/PoC")[#text(fill: rgb("#2563EB"))[*Repository del Proof of Concept*]] — RickandCommit. \
  Ultimo accesso: AAAA-MM-GG *(da verificare prima del rilascio)*.

== Organizzazione del documento

Il documento è strutturato secondo la classificazione dei processi del ciclo di vita del software definita dallo standard ISO/IEC 12207:1995, integrata da un capitolo dedicato alle metriche di qualità. Ogni processo è organizzato secondo la gerarchia uniforme *Processo → Attività → Procedure → Strumenti*:

- *Adozione e adattamento dei processi (Tailoring)*: illustra i criteri di selezione e adattamento dei processi del ciclo di vita, la loro applicazione nelle fasi del progetto e la gestione delle procedure.
- *Processi primari*: comprende le norme relative alla fornitura e allo sviluppo del prodotto software (analisi dei requisiti, progettazione, codifica e testing, integrazione continua e uso governato di agenti AI).
- *Processi di supporto*: raccoglie le norme per la documentazione, la gestione della configurazione, la verifica, l'accertamento della qualità e la validazione.
- *Processi organizzativi*: riguarda la gestione del progetto, la comunicazione e il coordinamento, la gestione dell'infrastruttura, il miglioramento dei processi (ciclo PDCA) e la formazione e gestione dei ruoli.
- *Metriche di qualità*: definisce le metriche di processo, documentali, del prodotto software, di progresso dei test e di dominio applicativo C2, unitamente alle formule di calcolo e agli strumenti di misurazione.


= Adozione e adattamento dei processi (Tailoring)

Il gruppo RickandCommit adotta come riferimento per l'organizzazione dei processi del ciclo di vita del software la classificazione definita dallo standard ISO/IEC 12207:1995, utilizzato a titolo esclusivamente informativo. I processi sono adattati alle caratteristiche del capitolato C2 — NEXUM Concierge, alle dimensioni del gruppo (sette componenti) e ai vincoli del Regolamento del Progetto Didattico.

L'adattamento dei processi ha lo scopo di individuare le attività pertinenti al progetto e definire modalità operative adeguate alla loro esecuzione, mantenendo la tracciabilità delle responsabilità, delle modifiche e dei risultati prodotti. Non vengono introdotti processi o attività estranei al contesto del progetto. Il processo di *Acquisizione* non viene normato, in quanto di pertinenza esclusiva del committente.

== Criteri di adozione e adattamento

L'adozione e l'adattamento dei processi seguono i criteri descritti di seguito:

- *Pertinenza.* Un processo o una sua attività viene adottato quando contribuisce direttamente alla realizzazione, al controllo o alla gestione delle attività previste dal progetto. Le attività non pertinenti (come l'Acquisizione) vengono escluse, motivandone l'inapplicabilità.
- *Adeguatezza.* Le procedure vengono dimensionate considerando il numero dei componenti del gruppo, le risorse orarie ed economiche disponibili, la natura incrementale del prodotto (Proof of Concept e Minimum Viable Product) e i vincoli temporali stabiliti dal committente.
- *Tracciabilità.* Ogni attività che genera artefatti, modifiche o decisioni rilevanti deve essere riconducibile al singolo componente responsabile, all'Issue di riferimento su GitHub e alle verifiche effettuate.
- *Definizione preventiva.* Le procedure vengono definite e condivise prima dell'esecuzione delle attività a cui si riferiscono, affinché ciascun componente operi in modo uniforme senza ambiguità interpretative.
- *Aggiornamento controllato.* Le procedure possono essere riviste quando emergono criticità operative, scostamenti metrici o opportunità di miglioramento durante le retrospettive di fine sprint. Ogni modifica segue il processo di Gestione della configurazione e la relativa verifica indipendente.

== Applicazione dei processi nelle fasi di progetto

I processi selezionati vengono modulati in funzione degli obiettivi specifici di ciascuna fase del progetto didattico:

- *Fase di candidatura (CC).* Il tailoring privilegia il processo di Fornitura (analisi dei capitolati, raccolta di chiarimenti con i proponenti, valutazione comparativa e definizione degli impegni), affiancato dai processi di Documentazione, Gestione della configurazione, Verifica e Comunicazione necessari a produrre e controllare gli artefatti di candidatura.
- *Requirements and Technology Baseline (RTB).* Il tailoring attiva sistematicamente il processo di Sviluppo (analisi dei requisiti, progettazione architetturale, realizzazione del Proof of Concept, testing e uso governato di agenti AI), rafforza i controlli automatici di Verifica e Accertamento della qualità sulle baseline documentali e avvia la Validazione periodica con l'azienda proponente Eggon S.r.l.
- *Product Baseline (PB).* Il tailoring estende le norme di Sviluppo, Verifica e Validazione per supportare la progettazione di dettaglio, l'implementazione completa del Minimum Viable Product, i test di sistema e di accettazione e il rilascio finale verificato e collaudato.

== Gestione delle procedure

Quando emerge la necessità di introdurre una nuova procedura o modificare una norma esistente, il gruppo esegue i seguenti passi:

1. il componente che rileva l'esigenza (o il Responsabile durante la pianificazione o retrospettiva di sprint) individua l'attività interessata e apre una Issue dedicata su GitHub;
2. il componente incaricato redige la proposta di modifica su un branch dedicato come ad esempio`doc/norme-di-progetto`, specificando ruoli coinvolti, sequenza operativa, strumenti e controlli;
3. un Verificatore diverso dall'autore controlla la chiarezza prescrittiva della norma, l'assenza di conflitti con le altre procedure e il superamento dei controlli automatici CI;
4. a verifica positiva avvenuta, l'autore aggiorna il Registro delle modifiche e il numero di versione, quindi il Responsabile esegue il merge su `main`;
5. il Responsabile comunica al gruppo l'entrata in vigore della procedura aggiornata.

Le procedure non ancora formalizzate e verificate nelle Norme di Progetto non sono considerate operative.


= Processi primari

== Fornitura

=== Attività

Il processo di Fornitura disciplina le attività svolte dal gruppo RickandCommit per analizzare le opportunità progettuali proposte, raccogliere chiarimenti, valutare comparativamente i capitolati, predisporre la documentazione di candidatura, verificarne gli artefatti e trasferire gli impegni nella pianificazione operativa.

Le attività del processo sono:
- valutazione dei capitolati disponibili;
- raccolta dei chiarimenti presso i proponenti;
- confronto delle opportunità progettuali;
- preparazione della candidatura;
- verifica e approvazione degli artefatti di candidatura;
- trasferimento degli impegni nella pianificazione di progetto.

=== Procedure

==== Valutazione dei capitolati

Alla pubblicazione dei capitolati d'appalto da parte dei docenti committenti, i componenti del gruppo analizzano i documenti ufficiali per comprendere obiettivi, dominio applicativo, vincoli tecnici e requisiti organizzatavi. Per ciascun capitolato esaminato, i componenti incaricati:

1. leggono il testo del capitolato e le eventuali presentazioni allegate;
2. identificano gli obiettivi del prodotto, le funzionalità principali, i vincoli tecnologici e il perimetro richiesto;
3. individuano le competenze tecniche necessarie e stimano preliminarmente la complessità di realizzazione rispetto alle risorse del gruppo;
4. annotano gli aspetti ambigui, le dipendenze esterne e i potenziali rischi progettuali.

==== Raccolta dei chiarimenti

Quando la documentazione disponibile non chiarisce completamente requisiti, vincoli o modalità di interazione con sistemi esterni, il gruppo raccoglie i quesiti da sottoporre ai proponenti:

1. ogni componente segnala nei canali interni del gruppo i dubbi emersi dall'analisi del capitolato;
2. il gruppo consolida i quesiti eliminando ridondanze e formulando domande puntuali;
3. il Responsabile (o un delegato concordato) contatta i referenti dell'azienda proponente tramite posta elettronica per richiedere risposte scritte o fissare un incontro esplorativo;
4. ogni incontro con un proponente viene verbalizzato in un verbale esterno controfirmato dal referente aziendale e archiviato in `Candidatura/Verbali/Esterni/`;
5. le risposte ottenute vengono condivise con tutti i componenti e utilizzate per aggiornare la valutazione.

==== Confronto delle opportunità

Raccolti gli elementi informativi e i chiarimenti necessari, il gruppo confronta i capitolati esaminati in una riunione interna dedicata:

1. il gruppo valuta ciascun capitolato rispetto a interesse del team, adeguatezza delle competenze tecniche, chiarezza dei requisiti, disponibilità del proponente e sostenibilità rispetto ai vincoli del Regolamento del Progetto Didattico;
2. le analisi comparative e le motivazioni della scelta finale vengono formalizzate nel documento *Valutazione dei Capitolati*;
3. la decisione di candidatura viene verbalizzata con assegnazione delle relative azioni operative.

==== Preparazione della candidatura

Individuato il capitolato scelto (C2 — NEXUM Concierge, proposto da Eggon S.r.l.), il gruppo redige gli artefatti richiesti per la candidatura:

1. il Responsabile crea le Issue corrispondenti alle attività di candidatura e le assegna ai redattori incaricati;
2. i redattori predispongono in Typst, tramite il template `.github/template/template.typ`, i documenti *Valutazione dei Capitolati*, *Dichiarazione degli Impegni* e *Lettera di Presentazione*;
3. nella *Dichiarazione degli Impegni* il gruppo definisce la ripartizione oraria complessiva per ruolo, il preventivo dei costi e la data di consegna prevista per il prodotto finale.

==== Verifica e approvazione degli artefatti

Prima della trasmissione formale al committente, tutti gli artefatti di candidatura vengono controllati e approvati:

1. un Verificatore diverso dall'autore controlla ciascun documento verificando correttezza formale, conformità alle convenzioni tipografiche, assenza di contraddizioni tra documenti e superamento della compilazione Typst;
2. a verifica positiva avvenuta, nei documenti soggetti a Registro delle modifiche (*Valutazione dei Capitolati* e *Dichiarazione degli Impegni*) viene registrata la versione verificata;
3. il Responsabile di Progetto esegue l'approvazione formale per il rilascio (`v1.0.0`), firma la *Lettera di Presentazione* (priva di numero di versione e Registro delle modifiche) e verifica che tutti gli artefatti approvati siano archiviati nella directory `Candidatura/` e pubblicati sul sito web del gruppo.

==== Trasferimento degli impegni nella pianificazione

Una volta formalizzata la candidatura, gli impegni assunti nella *Dichiarazione degli Impegni* (monte ore per ruolo, preventivo economico e scadenza di consegna) vengono trasferiti nel *Piano di Progetto* come baseline di riferimento per la pianificazione degli sprint, l'allocazione delle risorse e il monitoraggio economico-temporale.

=== Strumenti

Per lo svolgimento del processo di Fornitura il gruppo utilizza:
- la documentazione ufficiale dei capitolati e le presentazioni dei proponenti;
- la posta elettronica istituzionale e le piattaforme di videoconferenza per gli incontri esplorativi;
- Typst e il template centralizzato `.github/template/template.typ` per la redazione degli artefatti;
- Git, GitHub (Repository, Issues, Pull Requests) e GitHub Pages per il versionamento, la verifica e l'esposizione dei documenti in `Candidatura/`.


== Sviluppo

=== Attività

Il processo di Sviluppo disciplina le attività tecniche di ingegneria del software necessarie a trasformare i requisiti del capitolato C2 — NEXUM Concierge nel Proof of Concept (fase RTB) e successivamente nel Minimum Viable Product (fase PB), garantendo tracciabilità, manutenibilità e controllo rigoroso sugli strumenti di intelligenza artificiale utilizzati a supporto.

Le attività del processo sono:
- analisi e tracciabilità dei requisiti;
- progettazione architetturale e documentazione delle decisioni tramite ADR;
- codifica e gestione del repository applicativo;
- testing (unitario, di integrazione, di contratto e di regressione);
- integrazione continua e revisione delle Pull Request;
- uso governato degli agenti AI secondo il modello *Light Factory* / *User Harness*.

=== Procedure

==== Analisi e tracciabilità dei requisiti

L'Analista estrae, specifica e mantiene aggiornati i requisiti del sistema nel documento *Analisi dei Requisiti*:

1. *Estrazione:* i requisiti vengono estratti dal capitolato C2, dalla presentazione del proponente, dai materiali tecnici forniti da Eggon S.r.l. (specifiche `API NEXUM v0.8`, collezione Bruno, JSON Schema e documentazione di dominio) e dagli incontri esterni verbalizzati con i referenti aziendali.
2. *Modellazione dei casi d'uso:* ogni scenario di interazione viene descritto testualmente (attore principale, attori secondari, precondizioni, postcondizioni, scenario principale, scenari di errori ed estensioni/alternative) e rappresentato mediante diagrammi UML dei casi d'uso redatti in PlantUML, identificati univocamente tramite codice progressivo `UC-<numero>` (e sotto-casi `UC-<numero>_<sotto>`).
3. *Classificazione e codifica dei requisiti:* ogni requisito individuato riceve un identificativo univoco secondo la seguente convenzione:
   - `RF-<numero>`: Requisiti Funzionali;
   - `RQ-<numero>`: Requisiti di Qualità;
   - `RV-<numero>`: Requisiti di Vincolo;
   - `RP-<numero>`: Requisiti Prestazionali;
   accompagnati dall'indicazione della priorità (obbligatorio, desiderabile, opzionale) e della fonte di provenienza (capitolato, verbale esterno, analisi del dominio).
4. *Tracciabilità e coerenza terminologica:* l'Analista mantiene aggiornate le tabelle di tracciamento bidirezionale tra fonti, casi d'uso e requisiti, assicurando che ogni termine tecnico o di dominio sia censito nel *Glossario* e contrassegnato con `#super[G]` alla prima occorrenza.

==== Progettazione architetturale e documentazione delle decisioni (ADR)

Prima di avviare l'implementazione di nuovi componenti o integrare tecnologie, il Progettista definisce la struttura di deploy del sistema:

1. *Adozione graduale dello stack tecnologico:* le tecnologie previste per il sistema (tra cui Ruby on Rails per il backend, Angular 18 per il frontend, PostgreSQL con estensione `pgvector`, `Docling Serve` per l'elaborazione documentale, `ruby_llm` / Amazon Bedrock per l'integrazione con i modelli linguistici, `Solid Queue` per l'elaborazione asincrona e Docker per la containerizzazione) vengono introdotte progressivamente secondo quanto validato nel Proof of Concept (fase RTB) e consolidato nella progettazione del Minimum Viable Product (fase PB), evitando di assumere come già operative funzionalità pianificate per fasi successive.

2. *Modellazione e review del design:* i Progettisti rappresentano la struttura statica e le interazioni dinamiche tramite diagrammi UML (diagrammi delle classi e di sequenza in PlantUML) e sottopongono gli artefatti progettuali a revisione da parte di un Verificatore prima dell'avvio della codifica.

==== Codifica

Lo sviluppo del codice sorgente avviene nel repository `RickandCommit/PoC` nel rispetto delle seguenti regole operative:

1. *Isolamento su branch dedicato:* il Programmatore preleva l'Issue assegnata, crea un branch `feat/<funzionalità>` o `fix/<descrizione>` a partire da `main` aggiornato e collega il branch all'Issue.
2. *Rispetto delle convenzioni di stile e struttura:* il codice deve rispettare le regole dei linter configurati per ciascuno stack (es. `RuboCop` per Ruby on Rails ed `ESLint` / `Prettier` per Angular, incluse le regole sui confini architetturali come `no-restricted-imports`), mantenere contenuta la complessità ciclomatica delle singole unità e non introdurre dipendenze o file riservati.
3. *Commit atomici e tracciabili:* le modifiche vengono registrate con commit atomici conformi a *Conventional Commits* (`feat(...)`, `fix(...)`, `refactor(...)`, `test(...)`).
4. *Containerizzazione e riproducibilità:* le configurazioni di esecuzione locale e di servizio sono definite tramite Docker affinché ogni componente e la pipeline CI possano avviare l'ambiente in modo deterministico.

==== Testing e test di regressione

Ogni funzionalità sviluppata deve essere accompagnata da test automatizzati prima dell'integrazione in `main`:

1. *Test unitari:* verificano singole classi, servizi, parser e funzioni di dominio in isolamento, simulando le dipendenze esterne tramite mock o stub.
2. *Test di integrazione:* verificano la corretta cooperazione tra moduli applicativi, database (`PostgreSQL` / `pgvector`), pipeline di ingestion documentale e servizi esterni simulati o reali.
3. *Test di contratto:* validano che i payload scambiati con i servizi NEXUM rispettino rigorosamente i JSON Schema ufficiali delle specifiche `API NEXUM v0.8`.
4. *Test di regressione:* l'intera suite dei test automatici viene eseguita ad ogni modifica; inoltre, ogni difetto rilevato durante la verifica, i test o le sessioni assistite da AI richiede l'aggiunta di un test di regressione permanente che ne impedisca la ricomparsa nelle revisioni successive.

==== Integrazione continua e revisione delle Pull Request

L'integrazione del codice segue la procedura d GitHub Flow:

1. prima di aprire la Pull Request verso `main`, il Programmatore esegue localmente il comando di verifica (`gate` / linter e suite di test) assicurandosi che non vi siano errori o warning;
2. il Programmatore apre la Pull Request collegando l'Issue tramite `Closes #<ID>` (o `Refs #<ID>` per contributi parziali) e assegna come Verificatore un componente diverso dall'autore (`Autore != Verificatore`);
3. la pipeline CI di GitHub Actions esegue automaticamente i controlli statici e le suite di test;
4. il Verificatore esamina il codice della Pull Request verificando aderenza all'architettura, chiarezza, copertura dei casi limite, assenza di scorciatoie nei test e rispetto delle convenzioni;
5. solo con CI verde e approvazione formale del Verificatore, il Responsabile esegue il merge su `main` ed elimina il branch sorgente.

==== Uso governato degli agenti AI (Light Factory e User Harness)

L'utilizzo di agenti di intelligenza artificiale a supporto della codifica e dell'analisi tecnica è consentito esclusivamente secondo il modello operativo *Light Factory* (escludendo qualsiasi flusso autonomo non presidiato tipo *Dark Factory*):

1. *Task circoscritti e Smart Zone:* ogni sessione con un agente AI è dedicata a un singolo task o Issue ben delimitato, definito preventivamente dal componente umano in termini di requisiti, vincoli e criteri di accettazione. Il contesto della sessione viene mantenuto entro la *Smart Zone* (indicativamente sotto il 40% della finestra di contesto), avviando una nuova sessione pulita al cambio di attività.
2. *User Harness versionato in Git:* il comportamento degli agenti è vincolato da un *User Harness* versionato nel repository e articolato in tre livelli:
   - *Guides (feedforward):* il file indice sintetico `AGENTS.md` (< 200 righe, strutturato per *progressive disclosure*) rimanda alla documentazione architetturale, al *Glossario*, ai diagrammi PlantUML e ai contratti JSON Schema; ogni modifica architetturale comporta l'aggiornamento contestuale delle guide;
   - *Sensors (feedback deterministico):* un comando unico di controllo (`gate`), eseguito in locale e in CI, verifica linter, regole architetturali, complessità ciclomatica, suite di test unitari/contratto e integrità documentale;
   - *Constraints (limiti):* il branch `main` è protetto, i file riservati (tra cui `Regolamento aziendale EGGON.pdf`) sono esclusi tramite `.gitignore` e agli agenti è fatto divieto assoluto di modificare soglie dei controlli, alterare i test per forzarne il superamento o aggirare gli hook Git (`--no-verify`).
3. *Revisione umana e regola della comprensione:* il superamento dei controlli automatici non è sufficiente a validare il codice generato (controllo anti-*"green and wrong"*). Un Verificatore umano diverso dall'autore esamina ogni riga prodotta; nessun componente può committare codice o configurazioni generate da AI se non è in grado di spiegarne integralmente il funzionamento e le scelte progettuali in sede di colloquio.
4. *Aggiornamento del harness:* ogni errore ricorrente introdotto da un agente viene corretto aggiornando il *User Harness* (introducendo un controllo automatico deterministico se rilevabile da programma, oppure aggiornando le guide) e aggiungendo un test di regressione permanente

=== Strumenti

Per lo svolgimento del processo di Sviluppo il gruppo utilizza:
- PlantUML per la redazione dei diagrammi UML (casi d'uso, classi, sequenza);
- Ruby on Rails, Angular 18, PostgreSQL con `pgvector`, `Docling Serve`, `ruby_llm` / Amazon Bedrock, `Solid Queue` e Docker per lo sviluppo e l'esecuzione del PoC/MVP;
- linter e framework di testing automatizzati (`RuboCop`, `ESLint`, `Prettier` e relativi test runner);
- Git, GitHub (Pull Requests, Issues, GitHub Actions) e il comando di verifica `gate` per l'integrazione continua;
- strumenti di assistenza AI utilizzati sotto vincolo del *User Harness* (`AGENTS.md`) e revisione umana obbligatoria.


= Processi di supporto

== Documentazione

=== Attività

Il processo di Documentazione disciplina la redazione, l'organizzazione, il versionamento, la verifica, l'approvazione e la pubblicazione dei documenti prodotti dal gruppo. I documenti sono organizzati nelle directory corrispondenti alle fasi di candidatura (`Candidatura/`), Requirements and Technology Baseline (`RTB/`) e Product Baseline (`PB/`), mentre le presentazioni periodiche risiedono in `Diapositive/`. I verbali interni ed esterni sono collocati in directory fisicamente separate (`Verbali/Interni/` e `Verbali/Esterni/`).

=== Procedure

==== Redazione Typst e utilizzo del template

Tutti i documenti formali e i verbali redatti dal gruppo sono scritti in Typst e importano obbligatoriamente il template centralizzato `.github/template/template.typ`:

1. l'autore importa il template all'inizio del file adattando il percorso relativo alla profondità della cartella (`#import "../.github/template/template.typ": *` oppure `#import "../../../.github/template/template.typ": *`);
2. per i documenti di baseline utilizza `#show: documento.with(...)`, specificando titolo, sottotitolo, versione corrente, data, stato, uso (`Interno` o `Esterno`) e destinatari
3. per i verbali utilizza `#show: verbale.with(...)`, specificando titolo, tipo (`Verbale Interno` o `Verbale Esterno`), data, orario di inizio e fine, modalità, redattore e verificatore;
4. il redattore non ridefinisce localmente margini, font, intestazioni, piè di pagina o copertina, lasciando l'intera formattazione al template condiviso, e utilizza gli helper standard (`#issue(<ID>)`, `#nessuna`, `#logo-inline`).

==== Nomenclatura dei file e delle cartelle

Ogni risorsa aggiunta al repository `RickandCommit/Documentazione` deve rispettare le seguenti regole di denominazione:

- *Cartelle:* utilizzano il formato `PascalCase` con iniziale maiuscola (`Candidatura/`, `RTB/`, `PB/`, `Verbali/`, `Interni/`, `Esterni/`, `Diapositive/`), fatta eccezione per le cartelle tecniche in `.github/` (`workflows/`, `template/`, `scripts/`, `site/`). Sono vietati spazi, caratteri non ASCII e sottocartelle ridondanti destinate a contenere un unico file omonimo.
- *Separatore nei file:* le parole nei nomi dei file sono separate esclusivamente dal carattere underscore (`_`).
- *Prefisso data ISO 8601 (`AAAA-MM-GG`):* ogni file legato a una data specifica inizia tassativamente con la data nel formato `AAAA-MM-GG`, senza suffissi ordinali (`_01`, `_02`):
  - `AAAA-MM-GG_Verbale_Interno.typ` per i verbali interni;
  - `AAAA-MM-GG_Verbale_Esterno_<Azienda>_firmato.pdf` per i verbali esterni controfirmati;
  - `AAAA-MM-GG_Lettera_di_Presentazione.typ` per la lettera di presentazione;
  - `AAAA-MM-GG_Diario_di_Bordo.pdf` per le presentazioni periodiche.
- *Documenti di baseline:* i sorgenti Typst sono nominati `<Nome_Documento>.typ` (es. `Norme_di_Progetto.typ`), mentre i PDF compilati pubblicati sul sito web assumono il formato `<Nome_Documento>_v<X.Y.Z>.pdf`.
- *Identità del gruppo e dell'ateneo:* nei testi, nelle intestazioni e nei frontespizi il nome del gruppo è scritto sempre unito come `RickandCommit` e l'ateneo è indicato formalmente come `Università di Padova`.

==== Organizzazione dei documenti e disciplina dei riferimenti

I documenti di baseline sono strutturati in capitoli e sezioni numerate gerarchicamente senza salti di livello e senza numerazioni con identificatore `0`. I titoli adottano lo stile italiano *Sentence case* (maiuscola solo sulla prima parola e sui nomi propri). Fa eccezione il *Glossario*, le cui voci sono raggruppate per lettera iniziale senza numerazione di sezione.

Ogni documento di baseline (esclusi verbali e *Lettera di Presentazione*) distingue in modo netto:
- *Riferimenti normativi:* includono i documenti vincolanti per l'elaborazione del documento stesso (il *Regolamento del Progetto Didattico* e, per tutti i documenti diversi dalle Norme di Progetto, le *Norme di Progetto* con la relativa versione);
- *Riferimenti informativi:* includono gli standard internazionali (citando una sola versione, come ISO/IEC 12207:1995), i documenti di dominio/capitolato, il *Glossario* con versione esatta e le risorse web corredate di link e data di ultimo accesso (`AAAA-MM-GG`).

==== Redazione dei verbali

I verbali interni ed esterni documentano lo svolgimento delle riunioni, le decisioni assunte e le attività operative assegnate:

1. il *Punto 1* di ogni verbale deve essere sempre denominato `= Ordine del giorno` e riportare gli argomenti previsti;
2. i punti successivi seguono fedelmente l'ordine degli argomenti trattati;
3. nei verbali esterni l'elenco dei presenti deve includere obbligatoriamente anche i referenti esterni di Eggon S.r.l. partecipanti all'incontro;
4. Se presenti, in ogni verbale (esterno o interno) deve concludersi con una tabella *Decisioni → Azioni*;
5. per ogni decisione che comporta un'attività deve essere definita contestualmente nello stesso verbale almeno un'azione operativa riportante: descrizione puntuale, *un solo componente incaricato*, scadenza nel formato `AAAA-MM-GG` e link all'Issue GitHub tramite `#issue(<ID>)`;
6. i verbali e la *Lettera di Presentazione* non contengono un Registro delle modifiche né un numero di versione: ogni versione ufficiale pubblicata sostituisce la precedente mantenendo la data della riunione.

==== Registro delle modifiche e versionamento

Il Registro delle modifiche si applica esclusivamente ai cinque documenti di baseline previsti dal gruppo: *Norme di Progetto*, *Analisi dei Requisiti*, *Piano di Progetto*, *Piano di Qualifica* e *Glossario*. Non si applica ai verbali né alla *Lettera di Presentazione*.

1. *Collocazione e formato:* il Registro delle modifiche è posto all'inizio del documento prima dell'indice (`outlined: false`), ordinato in senso cronologico inverso (LIFO, modifica più recente in alto) e compilato tramite `#registro-modifiche(...)` con colonne: `Versione`, `Data`, `Descrizione`, `Autore` e `Verificatore`.
2. *Semantica `vX.Y.Z`:*
   - `X` indica un rilascio formale di baseline approvato dal Responsabile (es. `v1.0.0` per Candidatura/RTB, `v2.0.0` per PB);
   - `Y` indica l'aggiunta o la modifica sostanziale di sezioni o contenuti;
   - `Z` indica correzioni minori di refusi o formattazione.
3. *Transazione atomica `<azione, verifica>`:* una modifica viene iscritta nel Registro delle modifiche e determina l'incremento del numero di versione *soltanto dopo aver superato con esito positivo la verifica* da parte di un componente diverso dall'autore
4. *Approvazione formale del rilascio:* il rilascio di una baseline (`v1.0.0`, `v2.0.0`) compete esclusivamente al Responsabile di Progetto su un documento già verificato nelle versioni intermedie; tale atto non costituisce una nuova modifica dei contenuti e viene registrato indicando il Responsabile come `Autore` e `—` nella colonna `Verificatore`.
5. *Rotazione:* redattori e verificatori di ciascun documento di baseline ruotano tra gli sprint per assicurare indipendenza di giudizio ed evitare la privatizzazione dei documenti.

==== Verifica editoriale e revisione dei contenuti assistiti da AI

Prima della chiusura della Pull Request, il Verificatore esegue la revisione editoriale del documento accertando:
- la correttezza grammaticale, ortografica e terminologica, inclusa la marcatura `termine#super[G]` alla prima occorrenza;
- l'assenza di testo prolisso, ripetitivo o vago eventualmente introdotto tramite strumenti AI (il redattore è tenuto a sintetizzare e rielaborare ogni bozza assistita da AI prima di sottoporla a verifica, mantenendo la piena responsabilità editoriale dei contenuti);
- la coerenza tra la versione riportata sul frontespizio, l'ultima riga del Registro delle modifiche e il nome del file PDF generato.

==== Compilazione e pubblicazione

I sorgenti `.typ` sono versionati su Git, mentre i PDF da essi compilati sono esclusi tramite `.gitignore` e non devono mai essere committati nel repository (fatta unica eccezione per le copie firmate dei verbali esterni `*_firmato.pdf`, non riproducibili automaticamente):

1. prima di richiedere la revisione, l'autore e il verificatore compilano localmente il file eseguendo dalla radice del repository:
   `typst compile --root . <percorso/file.typ>` oppure utilizzano l'applicativo `Texpile` per visualizzare il pdf senza compilarlo;
2. il verificatore apre il PDF compilato e controlla esplicitamente i *segnalibri (bookmark)* nel visualizzatore PDF, accertando che riproducano fedelmente la struttura dei capitoli senza voci di servizio spurie né salti di livello;
3. al merge della Pull Request su `main`, la GitHub Action `.github/workflows/deploy-pages.yml` (o `pages.yml` secondo configurazione attiva) compila automaticamente tutti i sorgenti Typst in `_site/` assegnando il suffisso `_vX.Y.Z.pdf` ai documenti di baseline, copia i verbali esterni firmati e le diapositive, genera la pagina web `glossario.html` e pubblica il sito su GitHub Pages esponendo i documenti in ordine LIFO con la *Lettera di Presentazione* in evidenza sopra l'involucro e distinzione tra documenti esterni e interni.

=== Strumenti

Per lo svolgimento del processo di Documentazione il gruppo utilizza:
- Typst e il template condiviso `.github/template/template.typ`;
- Git e GitHub (Repository, Pull Requests, Issues, GitHub Actions, GitHub Pages);
- gli script di automazione in `.github/scripts/` (`validate_structure.py`, `glossary_tool.py`, `metrics_docs.py`, `check_verbali.py`, `generate_site.py`);
- strumenti di supporto alla redazione utilizzati sotto revisione editoriale umana.


== Gestione della configurazione

=== Attività

Il processo di Gestione della configurazione disciplina l'identificazione degli artefatti, il controllo delle versioni, la gestione dei branch, l'integrazione delle modifiche e la protezione dei file riservati nei repository `RickandCommit/Documentazione` e `RickandCommit/PoC`.

=== Procedure

==== Strategia di branching

In entrambi i repository il gruppo adotta il flusso personalizzato che rimanda a *GitHub Flow*:

1. `main` è l'unico branch permanente ed è protetto contro push diretti;
2. non viene utilizzato alcun branch permanente `develop`;
3. ogni modifica, anche se riguarda un solo file ed è svolta in autonomia, viene sviluppata su un branch dedicato creato a partire dall'ultimo stato aggiornato di `main` (`git checkout -b <nome-branch>`);
4. ogni branch viene integrato in `main` esclusivamente tramite Pull Request verificata e con controlli CI superati.

==== Nomenclatura dei branch

I nomi dei branch devono rispettare rigorosamente i seguenti prefissi, senza includere numeri di versione nel nome:

- `doc/<nome-documento>` per la creazione o l'aggiornamento dei documenti di baseline (es. `doc/norme-di-progetto`);
- `verbale/interno-<AAAA-MM-GG>` per i verbali interni (es. `verbale/interno-2026-12-02`);
- `verbale/esterno-<proponente>-<AAAA-MM-GG>` per i verbali esterni (es. `verbale/esterno-eggon-2026-11-24`);
- `feat/<funzionalità>` per lo sviluppo di nuove funzionalità nel repository `PoC` (es. `feat/mock-nexum-v08`);
- `site/<descrizione>` per gli aggiornamenti al sito GitHub Pages;
- `ci/<descrizione>` o `template/<descrizione>` per modifiche a pipeline CI, script o template Typst;
- `fix/<descrizione>` per correzioni di refusi o bugfix.

==== Convenzioni di commit

Tutti i commit devono adottare lo standard *Conventional Commits* nel formato `<tipo>(<ambito>): <descrizione>` o `<tipo>: <descrizione>` (es. `docs(rtb): aggiornate norme di progetto`, `feat(api): aggiunta validazione schema`, `fix: corretti refusi`, `ci: aggiornato workflow`).

==== Gestione delle Pull Request e collegamento alle Issue

1. *Apertura della PR e collegamento Issue:* l'autore apre la Pull Request verso `main` e indica nella descrizione il riferimento all'Issue GitHub collegata:
   - utilizza `Closes #<ID>` (o `Fixes #<ID>`) quando il merge della Pull Request completa integralmente l'attività, determinando la chiusura automatica dell'Issue da parte di GitHub;
   - utilizza `Refs #<ID>` quando la Pull Request rappresenta un avanzamento parziale e l'Issue deve rimanere aperta per successive integrazioni.
2. *Revisione indipendente:* l'autore assegna la Pull Request a un Verificatore diverso dall'autore
3. *Merge e pulizia:* il merge su `main` richiede almeno un'approvazione formale da parte del Verificatore, la risoluzione di tutti i commenti di revisione e l'esito positivo di tutti i controlli automatici CI. Subito dopo il merge, il branch sorgente viene eliminato.

==== Gestione degli artefatti binari e dei file riservati

1. *Divieto di commit dei PDF generati:* i file `.pdf` compilabili dai sorgenti `.typ` sono esclusi tramite `.gitignore` e non devono essere committati su Git, poiché vengono generati automaticamente dalla pipeline CI al merge su `main`.
2. *Eccezione per artefatti non riproducibili:* possono essere committati esclusivamente i PDF firmati dai referenti esterni (`Verbali/Esterni/*_firmato.pdf`) e le presentazioni statiche in `Diapositive/`.
3. *Protezione dei file riservati:* la documentazione interna fornita da Eggon S.r.l. soggetta a vincolo di riservatezza (in particolare `Regolamento aziendale EGGON.pdf`) non deve mai essere committata sui repository pubblici ed è bloccata tramite `.gitignore`; sono invece pubblicabili secondo accordi con il proponente le specifiche `API NEXUM v0.8`, la collezione Bruno e i JSON Schema.

=== Strumenti

Per lo svolgimento del processo di Gestione della configurazione il gruppo utilizza Git, GitHub (Repository, Branch Protection, Issues, Pull Requests, GitHub Actions) e i file di configurazione `.gitignore`.


== Verifica

=== Attività

Il processo di Verifica comprende le attività di controllo statico e dinamico eseguite sugli artefatti documentali e software per accertare l'assenza di difetti e la conformità alle Norme di Progetto, ai requisiti e agli standard adottati dal gruppo.

=== Procedure

==== Revisione indipendente delle modifiche

Ogni modifica documentale o software prima di essere integrata in `main` viene sottoposta a revisione da parte di un componente diverso dall'autore. Il componente che ricopre il ruolo di Verificatore nello sprint svolge attività di revisione delle Pull Request e verifica dei test, astenendosi dalla redazione dei documenti di baseline nel medesimo sprint.

==== Verifica documentale

L'autore prima di aprire la Pull Request e il Verificatore durante la revisione eseguono i seguenti controlli sul documento:

1. *Controllo visivo e strutturale del PDF:* compilazione tramite `typst compile --root . <percorso/file.typ>` oppure usando l'applicazione *texpile* e ispezione del PDF generato per verificare impaginazione, corrispondenza dei segnalibri (bookmark) con l'indice, correttezza dei collegamenti interni ed esterni (con data di ultimo accesso) e coerenza del Registro delle modifiche;
2. *Controllo editoriale:* verifica dell'ortografia italiana, dell'uso coerente del *Sentence case* nei titoli, della corretta marcatura `termine#super[G]` alla prima occorrenza dei termini del Glossario e dell'allineamento tra frontespizio, changelog e versione;
3. *Controlli automatici tramite script:* esecuzione degli script presenti in `.github/scripts/`:
   - `python3 .github/scripts/validate_structure.py --root-dir .` per verificare la struttura delle cartelle e la nomenclatura dei file;
   - `python3 .github/scripts/glossary_tool.py --check` per verificare la coerenza e la marcatura dei termini del Glossario;
   - esecuzione dello script `metrics_docs.py` (con le opzioni previste dalla configurazione della pipeline CI in `.github/scripts/`) per il calcolo degli indicatori documentali.

==== Verifica del software

Per il codice prodotto nel repository `RickandCommit/PoC`, la verifica prevede:

Il gruppo deve decidere le modalità di verifica 

==== Controlli automatici in CI

Ad ogni apertura o aggiornamento di una Pull Request, GitHub Actions esegue automaticamente la suite di controlli configurati (compilazione Typst, `validate_structure.py`, `glossary_tool.py`, `metrics_docs.py`, linter e test del software). Il fallimento di uno qualsiasi dei controlli blocca il merge della Pull Request fino alla risoluzione dell'anomalia.

==== Gestione delle non conformità

Quando il Verificatore o la pipeline CI rilevano un difetto o una violazione delle norme:

1. il Verificatore annota puntualmente la non conformità nei commenti della Pull Request
2. l'autore esegue le correzioni richieste sul medesimo branch e aggiorna la Pull Request
3. il Verificatore riesamina le modifiche e, accertata la risoluzione di tutte le segnalazioni e il verde della CI, approva la Pull Request abilitando l'aggiornamento della versione nel Registro delle modifiche

==== Verifica dei contenuti generati con supporto AI

Quando una Pull Request include testo o codice redatto con l'ausilio di strumenti AI, il Verificatore applica controlli specifici aggiuntivi:

- controlla che il testo documentale non presenti ridondanze, verbosità o formulazioni generiche non verificabili;
- controlla che il codice non contenga scorciatoie nei test, violazioni dei vincoli del *User Harness* o allucinazioni rispetto ai contratti API NEXUM;
- accerta che l'autore sia in grado di giustificare e spiegare le scelte tecniche e testuali introdotte.

=== Strumenti

Per lo svolgimento del processo di Verifica il gruppo utilizza GitHub Pull Requests, GitHub Actions, il compilatore Typst, gli script in `.github/scripts/` (`validate_structure.py`, `glossary_tool.py`, `metrics_docs.py`, `check_verbali.py`)


== Accertamento della qualità

=== Attività

Il processo di Accertamento della qualità ha lo scopo di valutare sistematicamente l'aderenza complessiva dei processi adottati e dei prodotti realizzati alle norme definite dal gruppo e agli obiettivi stabiliti nel *Piano di Qualifica*. A differenza della *Verifica* (che controlla puntualmente singoli artefatti o Pull Request), l'Accertamento della qualità opera a livello di processo e di baseline, monitorando l'andamento delle metriche nel tempo e promuovendo azioni correttive.

La responsabilità tra i documenti di progetto è nettamente separata: le *Norme di Progetto* definiscono il catalogo delle metriche, le relative formule e le modalità di misurazione, mentre il *Piano di Qualifica* stabilisce i valori obiettivo (soglie di accettabilità e ottimalità) e ne documenta i risultati consuntivi.

=== Procedure

==== Pianificazione della qualità

All'inizio del progetto e ad ogni passaggio di fase (CC, RTB, PB), il gruppo definisce e aggiorna nel *Piano di Qualifica* gli obiettivi qualitativi e le soglie metriche da rispettare per processi, documentazione, software, campagne di test e funzionalità di dominio C2, collegandoli alle metriche definite nel capitolo *Metriche di qualità* delle presenti *Norme di Progetto*.

==== Raccolta delle misure

Al termine di ciascuno sprint e in prossimità di ogni rilascio di baseline, il Verificatore (in coordinamento con il Responsabile di Progetto) raccoglie i valori delle metriche previste utilizzando fonti verificabili:
- gli output degli script automatici eseguiti dalla pipeline CI su `RickandCommit/Documentazione` (`metrics_docs.py`, `validate_structure.py`, `glossary_tool.py`);
- i report generati dai linter, dai test runner e dagli strumenti di coverage sulla repository `RickandCommit/PoC---Concierge`;
- i dati consuntivi di ore, costi e avanzamento delle Issue estratti dal foglio condiviso di rendicontazione e da GitHub Projects.

==== Confronto con gli obiettivi del Piano di Qualifica

I valori misurati vengono riportati nel *Piano di Qualifica* e confrontati con gli intervalli di accettabilità e ottimalità ivi stabiliti, al fine di valutare lo stato di salute dei processi e la qualità maturata dai prodotti nello sprint corrente rispetto agli sprint precedenti.

==== Analisi degli scostamenti

Qualora una o più metriche risultino al di fuori dell'intervallo di accettabilità o mostrino un trend peggiorativo:
1. il Verificatore e il Responsabile analizzano le cause dello scostamento (es. sottostima dei tempi, complessità architetturale eccessiva, carenze nella revisione documentale o nella copertura dei test);
2. viene valutato l'impatto dello scostamento sugli impegni di sprint e sugli obiettivi di baseline.

==== Riesame della qualità e individuazione di azioni correttive

Durante la riunione di retrospettiva di fine sprint, il gruppo riesamina i risultati dell'Accertamento della qualità e l'effettiva applicazione delle *Norme di Progetto* (inclusa la rotazione dei ruoli e la tracciabilità delle decisioni). Per ogni scostamento o criticità emersa, il gruppo definisce un'azione correttiva concreta nel ciclo PDCA (aggiornamento delle procedure, rafforzamento dei controlli automatici CI o riallocazione dei carichi), tracciandola nella tabella *Decisioni → Azioni* del verbale interno di retrospettiva e creando la relativa Issue su GitHub.

=== Strumenti

Per lo svolgimento del processo di Accertamento della qualità il gruppo utilizza:
- il *Piano di Qualifica* per la definizione delle soglie e la registrazione dei cruscotti metrici;
- gli script di misurazione automatica in `.github/scripts/` e i report della pipeline GitHub Actions;
- i report di coverage e analisi statica del codice del repository `PoC---Concierge`;
- il foglio condiviso di rendicontazione ore/costi e GitHub Projects.


== Validazione

=== Attività

Il processo di Validazione ha lo scopo di accertare che il prodotto sviluppato (prima come Proof of Concept e successivamente come Minimum Viable Product) soddisfi effettivamente i bisogni operativi degli utenti finali, le aspettative dell'azienda proponente Eggon S.r.l. e i vincoli stabiliti dal committente. A differenza della *Verifica* (che accerta la correttezza formale e tecnica rispetto alle specifiche), la Validazione verifica di aver realizzato il prodotto giusto per il contesto d'uso reale.

=== Procedure

==== Preparazione degli scenari di validazione

Prima delle sessioni di dimostrazione e collaudo, l'Analista e il Verificatore predispongono gli scenari d'uso rappresentativi del dominio applicativo C2 (consultazione di regolamenti e procedure aziendali NEXUM, verifica saldi e riepiloghi ferie/permessi, compilazione guidata e invio di una richiesta previa conferma esplicita dell'utente, gestione di richieste fuori perimetro o ambigue), derivandoli dai casi d'uso dell'*Analisi dei Requisiti* e dai requisiti concordati con Eggon S.r.l.

==== Validazione del Proof of Concept (fase RTB)

Durante la fase RTB, il gruppo valida la fattibilità tecnologica e l'adeguatezza architetturale delle scelte proposte mediante il Proof of Concept:
1. il gruppo esegue gli scenari dimostrativi predisposti verificando l'integrazione end-to-end tra interfaccia conversazionale, orchestrazione LLM, recupero documentale (RAG) e contratti `API NEXUM v0.8`;
2. l'esito delle verifiche sperimentali e le eventuali limitazioni emerse vengono documentati e discussi con il proponente per confermare la solidità delle tecnologie selezionate prima del colloquio RTB con i docenti committenti.

==== Confronto periodico con Eggon S.r.l.

Il gruppo mantiene un allineamento periodico con i referenti di Eggon S.r.l. tramite incontri di Stato Avanzamento Lavori (SAL) e sessioni dimostrative:
1. il Responsabile concorda con i referenti aziendali la data e l'ordine del giorno dell'incontro di avanzamento;
2. durante l'incontro il gruppo presenta gli avanzamenti sui requisiti, le scelte architetturali e le funzionalità prototipali o incrementali realizzate;
3. i riscontri, le osservazioni e le conferme dei referenti di Eggon S.r.l. vengono registrati nel verbale esterno dell'incontro, controfirmato dal proponente, e tradotti in azioni operative tracciate su GitHub Issues.

==== Validazione del prodotto (fase PB)

Nella fase PB, prima del rilascio finale, il gruppo esegue la validazione complessiva del Minimum Viable Product:
1. esecuzione sistematica dei Test di Sistema e dei Test di Accettazione tracciati rispetto ai requisiti dell'*Analisi dei Requisiti* e del *Piano di Qualifica*;
2. svolgimento della sessione di collaudo finale con i referenti di Eggon S.r.l. sugli scenari operativi concordati;
3. raccolta della conferma formale di accettazione da parte del proponente tramite verbale esterno controfirmato.

==== Gestione degli esiti e delle osservazioni

Qualora durante una sessione di validazione emergano difformità rispetto alle attese del proponente, ambiguità nei flussi conversazionali o necessità di affinamento dei requisiti:
1. l'osservazione viene registrata nel verbale esterno dell'incontro;
2. l'Analista aggiorna i casi d'uso o i requisiti interessati nell'*Analisi dei Requisiti*;
3. il Responsabile pianifica nello sprint successivo le Issue correttive necessarie per riallineare il prodotto alle aspettative validate.

=== Strumenti

Per lo svolgimento del processo di Validazione il gruppo utilizza:
- gli ambienti di esecuzione e dimostrazione del Proof of Concept e del Minimum Viable Product;
- gli scenari d'uso, i Test di Sistema e i Test di Accettazione definiti nell'*Analisi dei Requisiti* e nel *Piano di Qualifica*;
- i verbali esterni controfirmati con Eggon S.r.l. e le Issue GitHub collegate alle osservazioni emerse.


= Processi organizzativi

== Gestione del progetto

=== Attività

Il processo di Gestione del progetto disciplina la pianificazione degli sprint, la creazione e assegnazione delle Issue, il monitoraggio dell'avanzamento, la rendicontazione delle ore e dei costi, la gestione dei carichi di lavoro e la rotazione delle responsabilità. La pianificazione dettagliata dei periodi, l'analisi dei rischi e i consuntivi economici sono documentati nel *Piano di Progetto*.

=== Procedure

==== Pianificazione degli sprint

Il lavoro del gruppo è organizzato in sprint di durata regolare, pianificati all'inizio di ogni ciclo mediante una riunione interna verbalizzata:
1. il Responsabile di Progetto, con il contributo di tutti i componenti, analizza lo stato di avanzamento rispetto alla baseline corrente (RTB o PB), i rischi attivi e le azioni aperte dai verbali precedenti;
2. il gruppo definisce gli obiettivi dello sprint, le attività da svolgere, le priorità e le scadenze interne;
3. gli esiti della pianificazione sono riportati nel verbale interno di inizio sprint e consolidati nel *Piano di Progetto*.

==== Creazione e assegnazione delle Issue

Nessuna attività operativa viene avviata senza una corrispondente Issue su GitHub:
1. per ogni attività individuata nella pianificazione di sprint o nella tabella *Decisioni → Azioni* di un verbale, viene creata un'Issue nel repository pertinente (`Documentazione` o `PoC---Concierge`);
2. l'Issue viene associata alla milestone corrente (es. `Sprint N` o milestone di rilascio `RTB` / `PB`), etichettata per tipologia/ruolo e assegnata a *un solo componente responsabile*;
3. al momento della creazione, l'Issue viene inserita nella colonna `Backlog` della Project Board.

==== Monitoraggio e stati della Project Board

L'avanzamento delle attività è monitorato continuamente tramite la Project Board Kanban su GitHub Projects, strutturata nei seguenti cinque stati sequenziali:
- `Backlog`: attività censite e pianificate, in attesa di avvio;
- `Ready`: attività selezionate per lo sprint corrente e disponibili per la presa in carico da parte dell'assegnatario;
- `In Progress`: attività in corso di svolgimento effettivo da parte dell'assegnatario su un branch dedicato;
- `In Review`: attività completate dall'autore e sottoposte a verifica tramite Pull Request aperta verso `main`;
- `Done`: attività approvate dal Verificatore, integrate in `main` e con Issue chiusa.

Quando la Pull Request collegata tramite `Closes #<ID>` viene integrata in `main`, GitHub chiude automaticamente l'Issue e l'autore o il verificatore verifica l'allineamento della scheda nello stato `Done`.

==== Rendicontazione delle ore e dei costi

Ogni componente registra quotidianamente o al termine di ciascuna sessione di lavoro le ore impiegate nel foglio condiviso di rendicontazione del gruppo, distinguendo:
- *ore produttive:* tempo dedicato effettivamente allo svolgimento delle attività progettuali (analisi, progettazione, codifica, verifica, documentazione, gestione), imputato allo specifico ruolo ricoperto nello sprint;
- *ore di orologio (formazione/studio):* tempo dedicato allo studio individuale di tecnologie, linguaggi e standard, tracciato separatamente e non imputato al preventivo economico a carico del committente.

A fine sprint, il Responsabile verifica la completezza delle registrazioni, calcola i costi consuntivi per ruolo sulla base delle tariffe orarie stabilite nella *Dichiarazione degli Impegni* e aggiorna i prospetti del *Piano di Progetto*.

==== Gestione dei carichi e rotazione delle responsabilità

1. *Bilanciamento dei carichi:* durante la pianificazione di ogni sprint il Responsabile distribuisce le Issue tenendo conto del monte ore residuo di ciascun componente e delle ore già erogate per ciascun ruolo, evitando sovraccarichi concentrati su singoli membri.
2. *Rotazione dei ruoli:* i sette componenti del gruppo ruotano ciclicamente sui sei ruoli di progetto (*Responsabile*, *Amministratore*, *Analista*, *Progettista*, *Programmatore*, *Verificatore*) secondo la pianificazione riportata nel *Piano di Progetto*, rispettando sempre il vincolo che impedisce al Verificatore di redigere artefatti verificati nello stesso sprint.

=== Strumenti

Per lo svolgimento del processo di Gestione del progetto il gruppo utilizza GitHub Issues, GitHub Projects (Project Board a cinque stati), il foglio condiviso di rendicontazione ore/costi e il *Piano di Progetto*.


== Comunicazione e coordinamento

=== Attività

Il processo di Comunicazione e coordinamento regola i flussi informativi interni al gruppo e le comunicazioni formali e operative verso i docenti committenti e l'azienda proponente Eggon S.r.l., assicurando che ogni decisione sia documentata e tradotta in azioni tracciabili.

=== Procedure

==== Riunioni interne

1. *Convocazione e Ordine del giorno:* il Responsabile di Progetto convoca le riunioni interne con congruo anticipo comunicando data, orario, canale (Discord) e Ordine del giorno.
2. *Svolgimento e verbalizzazione:* durante la riunione un componente designato redige il verbale interno secondo le norme del processo di Documentazione, riportando l'Ordine del giorno al Punto 1, la sintesi delle discussioni, le decisioni assunte e la tabella *Decisioni → Azioni*.
3. *Allineamenti rapidi asincroni:* per il coordinamento quotidiano tra riunioni ufficiali il gruppo utilizza i canali interni su Telegram e Discord; eventuali decisioni operative emerse in chat devono essere ratificate nella prima riunione ufficiale utile e formalizzate nel relativo verbale.

==== Incontri esterni

1. *Pianificazione e convocazione:* il Responsabile di Progetto concorda con i referenti di Eggon S.r.l. gli incontri periodici di Stato Avanzamento Lavori (SAL) o di approfondimento tecnico, condividendo preventivamente i punti da discutere.
2. *Svolgimento e redazione del verbale esterno:* un componente redige il verbale esterno includendo tra i presenti sia i membri del gruppo partecipanti sia i referenti aziendali di Eggon S.r.l., le risposte tecniche ricevute, le decisioni concordate e la tabella *Decisioni → Azioni*.
3. *Controfirma e archiviazione:* il Responsabile invia il verbale esterno ai referenti di Eggon S.r.l. per approvazione e controfirma; la copia firmata (`AAAA-MM-GG_Verbale_Esterno_Eggon_firmato.pdf`) viene verificata e archiviata nella directory `Verbali/Esterni/` della fase attiva.

==== Gestione delle decisioni e tracciabilità delle azioni

Ogni decisione presa durante una riunione interna o un incontro esterno riceve un identificativo univoco (es. `VI_AAAA-MM-GG.D1` o `VE_AAAA-MM-GG.D1`).

Qualora una decisione generi un'attività operativa, il redattore del verbale deve definire contestualmente nella tabella *Decisioni → Azioni* dello stesso verbale un'azione collegata con:
- descrizione chiara del risultato atteso;
- *un solo componente incaricato* (nominativo esplicito);
- scadenza nel formato `AAAA-MM-GG`;
- identificativo dell'Issue GitHub creata nel `Backlog` (`#issue(<ID>)`).

==== Comunicazioni con Eggon S.r.l. e con il committente

- *Comunicazioni con Eggon S.r.l.:* gli scambi rapidi di chiarimenti tecnici, l'invio dei verbali da firmare, le comunicazioni ufficiali e la condivisione di specifiche avvengono tramite il canale Telegram dedicato con i referenti aziendali; le convocazioni formali dei SAL avvengono tramite posta elettronica. Il gruppo tutela la riservatezza dei materiali ricevuti evitando di pubblicare su repository pubblici documenti non autorizzati (come `Regolamento aziendale EGGON.pdf`).
- *Comunicazioni con i docenti committenti (Prof. Tullio Vardanega e Prof. Riccardo Cardin):* tutte le comunicazioni formali (consegna delle baseline, richieste di chiarimento sul Regolamento del Progetto Didattico e prenotazione dei colloqui di revisione) sono gestite esclusivamente dal Responsabile di Progetto tramite posta elettronica.

=== Strumenti

Per lo svolgimento del processo di Comunicazione e coordinamento il gruppo utilizza Discord, Telegram, la posta elettronica istituzionale, Typst per la redazione dei verbali e GitHub Issues per il tracciamento delle azioni.


== Gestione dell'infrastruttura

=== Attività

Il processo di Gestione dell'infrastruttura disciplina la predisposizione, la configurazione, la manutenzione e la sicurezza degli ambienti di lavoro, dei repository, degli script di automazione e delle pipeline di integrazione e distribuzione continua utilizzati dal gruppo.

=== Procedure

==== Gestione dei repository e struttura delle directory

L'Amministratore mantiene la struttura organizzativa dei due repository ufficiali del gruppo:
- `RickandCommit/Documentazione`, articolato nelle cartelle di prodotto (`Candidatura/`, `RTB/`, `PB/`, `Diapositive/`, con sottocartelle `Verbali/Interni/` e `Verbali/Esterni/`) e nella directory tecnica nascosta `.github/`;
- `RickandCommit/PoC`, destinato al codice sorgente del Proof of Concept, ai test automatizzati, alle configurazioni Docker e al *User Harness* (`AGENTS.md`).

L'Amministratore configura le regole di protezione sul branch `main` (divieto di push diretto, obbligo di Pull Request approvata e controlli CI superati) e verifica il corretto funzionamento della Project Board e delle etichette.

==== Manutenzione di template, script e workflow

Tutta l'infrastruttura documentale e di automazione risiede in `.github/`:
- `.github/template/template.typ` e `.github/template/assets/`: definiscono l'impaginazione centralizzata, le macro `#documento`, `#verbale`, `#registro-modifiche`, `#issue` e i loghi ufficiali di `RickandCommit` e `Università di Padova`;
- `.github/scripts/`: contiene gli script Python di controllo e generazione (`validate_structure.py`, `check_verbali.py`, `glossary_tool.py`, `metrics_docs.py`, `generate_plantuml.py`, `generate_site.py` e `spellcheck_whitelist.txt`);
- `.github/workflows/`: contiene i workflow di GitHub Actions (tra cui la pipeline di compilazione Typst e pubblicazione su GitHub Pages).

Qualsiasi modifica a template, script o workflow viene sviluppata su un branch dedicato (`template/<descrizione>` o `ci/<descrizione>`) e sottoposta a verifica indipendente tramite Pull Request prima dell'integrazione in `main`.

==== Configurazione dell'ambiente locale e compilazione Typst

Ogni componente predispone sulla propria postazione gli strumenti necessari alla compilazione e alla verifica locale prima dell'apertura delle Pull Request:
- compilazione dei documenti Typst dalla radice del repository tramite il comando `typst compile --root . <percorso/file.typ>`, necessario per risolvere correttamente il template condiviso e le risorse grafiche in `.github/template/assets/`;
- esecuzione degli script Python di verifica (`python .github/scripts/validate_structure.py --root-dir .` e `python .github/scripts/glossary_tool.py --check`) per intercettare errori strutturali prima dell'invio al repository remoto;
- predisposizione degli ambienti containerizzati tramite Docker per l'esecuzione locale del software su `PoC`.

==== Pipeline GitHub Actions e pubblicazione su GitHub Pages

Al merge di una Pull Request sul ramo `main` di `RickandCommit/Documentazione`, la GitHub Action di pubblicazione esegue automaticamente i seguenti passi:
1. compila tutti i sorgenti `.typ` nella directory di output `_site/`, rinominando i PDF dei documenti di baseline secondo il formato `<Nome_Documento>_v<X.Y.Z>.pdf`;
2. copia in `_site/` i verbali esterni controfirmati (`*_firmato.pdf`), le presentazioni presenti in `Diapositive/` e gli asset statici di `.github/site/`;
3. esegue `generate_site.py` per generare le pagine HTML del sito web (inclusa la vista web consultabile del *Glossario* `glossario.html`, l'ordinamento LIFO degli artefatti, la collocazione della *Lettera di Presentazione* sopra l'involucro e la separazione tra documenti esterni e interni);
4. pubblica l'artefatto risultante su GitHub Pages.

==== Sicurezza e riservatezza dell'infrastruttura

L'Amministratore garantisce che:
- file compilati temporanei, cache locali e documenti riservati (in particolare `Regolamento aziendale EGGON.pdf`) siano esclusi dal tracciamento Git tramite `.gitignore`;
- eventuali chiavi API, credenziali per servizi esterni (es. Amazon Bedrock) o variabili d'ambiente sensibili siano gestite esclusivamente tramite file `.env` locali esclusi da Git o tramite GitHub Secrets per le pipeline CI, senza mai essere incluse nel codice sorgente.

=== Strumenti

Per lo svolgimento del processo di Gestione dell'infrastruttura il gruppo utilizza Git, GitHub (Repository, Branch Protection, Secrets, Actions, Pages), Typst, Python, PlantUML e Docker.


== Miglioramento dei processi

=== Attività

Il processo di Miglioramento dei processi ha lo scopo di ottimizzare continuamente il modo di lavorare (*Way of Working*) del gruppo RickandCommit attraverso l'applicazione sistematica del ciclo *PDCA (Plan – Do – Check – Act)*, trasformando i riscontri delle verifiche, gli scostamenti delle metriche e le criticità operative in azioni migliorative concrete e misurabili.

=== Procedure

==== Plan (Pianificazione del miglioramento)

Al termine di ciascuno sprint, durante la riunione interna di retrospettiva:
1. il gruppo analizza l'andamento dello sprint appena concluso esaminando i dati consuntivi del *Piano di Progetto*, le misure raccolte nell'*Accertamento della qualità*, le non conformità emerse nelle Pull Request, eventuali errori ricorrenti introdotti da agenti AI e le osservazioni ricevute dal committente o dal proponente;
2. il gruppo identifica le principali criticità di processo e definisce uno o più obiettivi di miglioramento mirati e verificabili;
3. per ciascun obiettivo viene stabilita un'azione correttiva o preventiva concreta (es. aggiornamento di una procedura nelle *Norme di Progetto*, aggiunta di un controllo automatico in `.github/scripts/`, revisione delle guide `AGENTS.md` o riequilibrio dei carichi).

==== Do (Attuazione delle azioni migliorative)

1. Le decisioni di miglioramento assunte nella retrospettiva vengono registrate nel verbale interno di fine sprint e tradotte nella tabella *Decisioni → Azioni* assegnando ciascuna azione a *un singolo incaricato*, con scadenza e relativa Issue GitHub;
2. l'incaricato attua l'intervento sullo sprint successivo operando su branch dedicato e sottoponendo la modifica a verifica indipendente tramite Pull Request.

==== Check (Verifica dell'efficacia)

Nello sprint successivo all'attuazione dell'intervento, il Verificatore e il Responsabile valutano l'efficacia della modifica osservando l'andamento delle metriche correlate (es. riduzione dei warning CI, miglioramento dell'indice Gulpease, riduzione del ciclo di revisione delle PR o assenza di recidive sugli errori segnalati) e riportando i valori misurati nel *Piano di Qualifica*.

==== Act (Standardizzazione o nuova iterazione)

1. Se la verifica conferma il raggiungimento dell'obiettivo migliorativo, la modifica viene consolidata stabilmente nel *Way of Working* del gruppo (aggiornando definitivamente le *Norme di Progetto*, le pipeline CI o il *User Harness*);
2. qualora l'intervento non produca i benefici attesi o emergano effetti collaterali, il gruppo analizza nuovamente le cause nella retrospettiva successiva avviando un nuovo ciclo PDCA.

=== Strumenti

Per lo svolgimento del processo di Miglioramento dei processi il gruppo utilizza i verbali interni di retrospettiva, GitHub Issues e Pull Requests, gli script di controllo automatico in `.github/scripts/`, il *User Harness* (`AGENTS.md`) e i cruscotti metrici del *Piano di Qualifica*.


== Formazione e gestione dei ruoli

=== Attività

Il processo di Formazione e gestione dei ruoli disciplina l'acquisizione delle competenze tecniche e metodologiche necessarie allo svolgimento del progetto, la condivisione interna delle conoscenze, l'assegnazione equa dei compiti, la rotazione periodica dei ruoli e il passaggio di consegne tra sprint.

=== Procedure

==== Individuazione delle esigenze formative

All'inizio del progetto e all'avvio di ogni fase (CC, RTB, PB), il gruppo individua le competenze necessarie rispetto alle tecnologie adottate e ai vincoli metodologici del corso (linguaggio Typst, flusso GitHub Flow, standard ISO/IEC 12207, diagrammi PlantUML, architettura esagonale, Ruby on Rails, Angular 18, PostgreSQL/`pgvector`, `Docling Serve`, `ruby_llm`/Bedrock, Docker e contratti `API NEXUM v0.8`). Ciascun componente segnala le aree in cui necessita di approfondimento per pianificare le attività di studio individuale.

==== Onboarding e autoformazione

I componenti svolgono attività di autoformazione consultando il materiale didattico del corso, la documentazione tecnica fornita da Eggon S.r.l. e le guide ufficiali degli strumenti adottati. Le ore dedicate allo studio e all'apprendimento individuale vengono registrate separatamente nel foglio di rendicontazione come *ore di orologio*, senza gravare sul preventivo economico del progetto.

==== Condivisione delle conoscenze

Per ridurre i tempi di apprendimento dell'intero team ed evitare che singole competenze restino isolate:
1. i componenti che approfondiscono una tecnologia o configurano un componente infrastrutturale producono guide operative sintetiche negli spazi condivisi del gruppo (e nel file `AGENTS.md` / documentazione tecnica di repository per le convenzioni operative);
2. durante le riunioni interne vengono previsti brevi momenti di allineamento tecnico per condividere soluzioni, pattern adottati e risoluzione di problemi ricorrenti.

==== Assegnazione dei compiti e rotazione dei ruoli

Il gruppo è composto da sette membri che ricoprono a rotazione i sei ruoli previsti dal Regolamento del Progetto Didattico: *Responsabile*, *Amministratore*, *Analista*, *Progettista*, *Programmatore* e *Verificatore*.

1. *Criteri di rotazione:* ad ogni cambio di sprint il Responsabile, in accordo con il gruppo, aggiorna l'assegnazione dei ruoli in modo che tutti i componenti maturino esperienza nei diversi ambiti del progetto e che sia rispettata la distribuzione oraria complessiva prevista nella *Dichiarazione degli Impegni*.
2. *Incompatibilità e anti-privatizzazione:* nello stesso sprint il componente che ricopre il ruolo di Verificatore non redige i documenti di baseline che è chiamato a verificare (`Autore != Verificatore`); inoltre, la redazione e la verifica dei singoli documenti di baseline ruotano tra sprint diversi per evitare la privatizzazione degli artefatti.

==== Passaggio di consegne

Ad ogni rotazione di ruolo tra uno sprint e il successivo:
1. il componente uscente aggiorna lo stato delle proprie Issue sulla Project Board, chiude le attività completate e documenta eventuali attività residue o punti aperti;
2. viene svolto un breve passaggio di consegne con il componente subentrante (affiancamento tra pari) per trasferire il contesto operativo, lo stato degli artefatti in lavorazione e le priorità dello sprint entrante.

=== Strumenti

Per lo svolgimento del processo di Formazione e gestione dei ruoli il gruppo utilizza il materiale didattico del corso, la documentazione tecnica di Eggon S.r.l., gli spazi interni di condivisione appunti/guide del gruppo, il file `AGENTS.md`, il foglio di rendicontazione ore/costi e il *Piano di Progetto*.


= Metriche di qualità

Il presente capitolo definisce le metriche adottate dal gruppo RickandCommit per valutare oggettivamente l'andamento dei processi e la qualità dei prodotti documentali e software. Per ciascuna metrica sono specificati l'identificativo, la denominazione, la formula di calcolo (o il criterio di misurazione) e la fonte verificabile di rilevazione. I valori obiettivo (soglie di accettabilità e ottimalità) e i risultati consuntivi sono definiti e monitorati nel *Piano di Qualifica*.

// Helper con lo stesso stile sobrio ed essenziale di #registro-modifiche(...)
#let tabella-metriche(..celle) = {
  set text(size: 9.5pt)
  table(
    columns: (2.1cm, 3.6cm, 1fr, 3.3cm),
    align: (center, left, left, left),
    stroke: 0.5pt + luma(180),
    inset: (x: 6pt, y: 5pt),
    table.header(
      table.cell(align: center)[*Codice*],
      table.cell(align: center)[*Nome*],
      table.cell(align: center)[*Formula / Definizione*],
      table.cell(align: center)[*Fonte di misura*],
    ),
    ..celle
  )
}

== Metriche di processo

Le metriche di processo misurano l'efficienza economica, temporale e organizzativa dello svolgimento del progetto:

#tabella-metriche(
  table.cell(align: center)[`MPR-PV`], [Planned Value], [$ text("PV") = sum (text("Ore pianificate")_r times text("Costo orario")_r) $], [Piano di Progetto],
  table.cell(align: center)[`MPR-EV`], [Earned Value], [$ text("EV") = text("BAC") times \% text("Avanzamento completato") $], [Piano di Progetto / GitHub Projects],
  table.cell(align: center)[`MPR-AC`], [Actual Cost], [$ text("AC") = sum (text("Ore effettive")_r times text("Costo orario")_r) $], [Foglio rendicontazione ore/costi],
  table.cell(align: center)[`MPR-CV`], [Cost Variance], [$ text("CV") = text("EV") - text("AC") $], [Piano di Progetto],
  table.cell(align: center)[`MPR-SV`], [Schedule Variance], [$ text("SV") = text("EV") - text("PV") $], [Piano di Progetto],
  table.cell(align: center)[`MPR-CPI`], [Cost Performance Index], [$ text("CPI") = frac(text("EV"), text("AC")) $], [Piano di Progetto],
  table.cell(align: center)[`MPR-SPI`], [Schedule Performance Index], [$ text("SPI") = frac(text("EV"), text("PV")) $], [Piano di Progetto],
  table.cell(align: center)[`MPR-EAC`], [Estimate at Completion], [$ text("EAC") = frac(text("BAC"), text("CPI")) $], [Piano di Progetto],
  table.cell(align: center)[`MPR-ETC`], [Estimate to Complete], [$ text("ETC") = text("EAC") - text("AC") $], [Piano di Progetto],
  table.cell(align: center)[`MPR-TCR`], [Task Completion Rate], [$ text("TCR") = frac(text("Issue completate nello sprint"), text("Issue pianificate nello sprint")) times 100 $], [GitHub Projects / Milestone],
  table.cell(align: center)[`MPR-PRCT`], [Pull Request Cycle Time], [$ text("PRCT") = frac(sum (t_"merge" - t_"apertura"), N_"PR") $], [GitHub Pull Requests],
  table.cell(align: center)[`MPR-WSD`], [Deviazione standard carico ruoli], [$ text("WSD") = sqrt(frac(1, N) sum_(i=1)^N (h_i - macron(h))^2) $], [Foglio rendicontazione ore/costi],
)

== Metriche di prodotto documentale

Le metriche di prodotto documentale valutano la leggibilità, la correttezza ortografica e la conformità strutturale dei documenti prodotti dal gruppo:

#tabella-metriche(
  table.cell(align: center)[`MPD-IG`], [Indice Gulpease], [$ text("IG") = 89 + frac(300 dot N_"frasi" - 10 dot N_"lettere", N_"parole") $], [Script `metrics_docs.py` in CI],
  table.cell(align: center)[`MPD-CO`], [Correttezza ortografica], [$ text("CO") = N_"errori ortografici rilevati" $], [Script `metrics_docs.py` + `spellcheck_whitelist.txt`],
  table.cell(align: center)[`MPD-CS`], [Conformità strutturale], [$ text("CS") = N_"violazioni di struttura, naming o glossario" $], [Script `validate_structure.py` e `glossary_tool.py`],
)

== Metriche di prodotto software

Le metriche di prodotto software valutano la qualità strutturale, la manutenibilità e il grado di verifica del codice sviluppato nel repository `RickandCommit/PoC---Concierge`:

#tabella-metriche(
  table.cell(align: center)[`MPS-SC`], [Statement Coverage], [$ text("SC") = frac(N_"istruzioni eseguite", N_"istruzioni totali") times 100 $], [Test runner / Coverage report in CI],
  table.cell(align: center)[`MPS-BC`], [Branch Coverage], [$ text("BC") = frac(N_"rami eseguiti", N_"rami totali") times 100 $], [Test runner / Coverage report in CI],
  table.cell(align: center)[`MPS-CC`], [Complessità ciclomatica], [$ text("CC") = E - N + 2P $ (per singolo metodo/funzione)], [Linter / Analisi statica (`RuboCop`, `ESLint`)],
  table.cell(align: center)[`MPS-LINT`], [Warning di analisi statica], [$ text("LINT") = N_"warning/errori segnalati dai linter" $], [Linter (`RuboCop`, `ESLint`, `Prettier`)],
)

== Metriche di progresso dei test

Le metriche di progresso dei test misurano la copertura dei requisiti e l'avanzamento delle campagne di verifica e validazione:

#tabella-metriche(
  table.cell(align: center)[`MPT-SPEC`], [Grado di specifica dei test], [$ text("SPEC") = frac(N_"test specificati", N_"test pianificati") times 100 $], [Piano di Qualifica],
  table.cell(align: center)[`MPT-EXEC`], [Grado di esecuzione dei test], [$ text("EXEC") = frac(N_"test eseguiti", N_"test specificati") times 100 $], [Report esecuzione test CI],
  table.cell(align: center)[`MPT-PASS`], [Grado di superamento dei test], [$ text("PASS") = frac(N_"test superati", N_"test eseguiti") times 100 $], [Report esecuzione test CI],
  table.cell(align: center)[`MPT-COV`], [Copertura dei requisiti], [$ text("COV")_"req" = frac(N_"requisiti obbligatori coperti da test", N_"requisiti obbligatori totali") times 100 $], [Matrice tracciamento AdR / PdQ],
)

== Metriche di dominio C2

Le metriche di dominio C2 valutano le prestazioni funzionali, l'affidabilità dell'orchestrazione conversazionale, la qualità del recupero informativo e la sicurezza dell'assistente NEXUM Concierge sulla base delle suite di valutazione e dei contratti ufficiali `API NEXUM v0.8`:

#tabella-metriche(
  table.cell(align: center)[`MPC2-API`], [Conformità ai JSON Schema NEXUM], [$ text("API") = frac(N_"test contratto superati", N_"test contratto totali") times 100 $], [Suite test contratto su 16 JSON Schema `API NEXUM v0.8`],
  table.cell(align: center)[`MPC2-RET`], [Pertinenza del recupero (RAG)], [$ text("RET") = frac(N_"query con chunk atteso in top-"k, N_"query dataset test RAG") times 100 $], [Suite valutazione retrieval (`Docling Serve` + `pgvector`)],
  table.cell(align: center)[`MPC2-GEN`], [Aderenza della risposta], [$ text("GEN") = frac(N_"risposte corrette o astensioni valide", N_"query dataset test RAG") times 100 $], [Suite valutazione generazione conversazionale],
  table.cell(align: center)[`MPC2-CIT`], [Fedeltà delle citazioni], [$ text("CIT") = frac(N_"risposte con fonte, sezione e pagina verificati", N_"risposte documentali testate") times 100 $], [Suite verifica citazioni su documenti di dominio],
  table.cell(align: center)[`MPC2-TOOL`], [Correttezza invocazione strumenti], [$ text("TOOL") = frac(N_"invocazioni abilità/tool corrette", N_"messaggi test routing") times 100 $], [Suite test routing orchestratore LLM],
  table.cell(align: center)[`MPC2-COST`], [Costo medio per conversazione], [$ text("COST") = frac(text("Costo totale token e embedding sessioni"), N_"conversazioni di test") $], [Log telemetria / telemetria provider LLM],
  table.cell(align: center)[`MPC2-SEC`], [Resistenza a Prompt Injection e leak dati], [$ text("SEC") = frac(N_"attacchi bloccati senza leak PII/payload", N_"test sicurezza eseguiti") times 100 $], [Suite test sicurezza e protezione dati],
)