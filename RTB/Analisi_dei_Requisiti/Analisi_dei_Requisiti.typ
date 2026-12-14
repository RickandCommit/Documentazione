#import "../../.github/template/template.typ": *
#show: documento.with(
  titolo: "Analisi dei Requisiti",
  sottotitolo: "Specifica dei requisiti software per il capitolato C2 (NEXUM Concierge)",
  versione: "v0.15.0",
  data: "2026-12-14",
  stato: "In lavorazione",
  uso: "Esterno",
  destinatari: [Prof. Tullio Vardanega \ Prof. Riccardo Cardin \ Eggon S.r.l.],
)

#set table.cell(breakable: false)
#show heading: set block(sticky: true)
#show figure: set block(breakable: false)

#pagebreak()
#registro-modifiche(
  table.cell(align: center)[0.15.0], table.cell(align: center)[2026-12-14], [Adeguamento all'uso di `<<extend>>` secondo UML 2.5.1, aggiunta degli scenari di errore e correzione delle fonti VE-4 e CE-1], [Sara Stefani], [Jatin Bajaj],
  table.cell(align: center)[0.14.0], table.cell(align: center)[2026-12-13], [Allineamento alle specifiche API NEXUM v0.8 (API-v0.8) e correzione della fonte delle risposte di Eggon], [Sara Stefani], [Jatin Bajaj],
  table.cell(align: center)[0.13.0], table.cell(align: center)[2026-12-10], [Allineamento alle risposte di Eggon del 2026-12-04 (CE-1): preavviso di 7 giorni solari anche per ferie di durata pari a 2 giorni e per i permessi a ore; consultazione informativa obbligatoria su ferie, permessi e malattia ed estesa all'intero regolamento come requisito desiderabile], [Sara Stefani], [Jatin Bajaj],
  table.cell(align: center)[0.12.0], table.cell(align: center)[2026-12-04], [Adeguamento al nuovo template e alle linee guida RTB; allineamento alle specifiche API NEXUM v0.6 (API-v0.6) e al Regolamento aziendale EGGON (REG-EGG)], [Sara Stefani], [Jatin Bajaj],
  table.cell(align: center)[0.11.0], table.cell(align: center)[2026-12-01], [Allineamento alle specifiche API NEXUM v0.4 (API-v0.4) e al Verbale Esterno 2026-11-24 (VE-3)], [Jatin Bajaj], [Dorde Blagojevic],
  table.cell(align: center)[0.10.0], table.cell(align: center)[2026-11-23], [Corretta formattazione tabelle, larghezze colonne e visualizzazione relazioni include/extend], [Jatin Bajaj], [Dorde Blagojevic],
  table.cell(align: center)[0.9.0], table.cell(align: center)[2026-11-23], [Completata Macroarea 5 (UC7-UC15)], [Nicola Bonetto], [Dorde Blagojevic],
  table.cell(align: center)[0.8.0], table.cell(align: center)[2026-11-23], [Recepiti chiarimenti Verbale Esterno 2026-11-17, completate Macroaree 1-4 (UC1-UC6) e aggiornati requisiti e tracciamento], [Jatin Bajaj], [Dorde Blagojevic],
  table.cell(align: center)[0.7.0], table.cell(align: center)[2026-11-16], [Aggiunte tabelle di riepilogo dei requisiti], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.6.0], table.cell(align: center)[2026-11-16], [Scissione tabella dei requisiti in funzionali, qualità, prestazionali e di vincolo], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.5.0], table.cell(align: center)[2026-11-16], [Correzione diagrammi UML], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.4.0], table.cell(align: center)[2026-11-15], [Scissione di un caso d'uso in più casi atomici], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.3.0], table.cell(align: center)[2026-11-15], [Modificato il codice identificativo dei requisiti], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.2.2], table.cell(align: center)[2026-11-15], [Modifica nome attore secondario], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.2.1], table.cell(align: center)[2026-11-14], [Modifica formattazione delle tabelle], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.2.0], table.cell(align: center)[2026-11-14], [Rimosso attore secondario], [Alessandro Rasia dal Polo], [Sara Stefani],
  table.cell(align: center)[0.1.0], table.cell(align: center)[2026-11-13], [Bozza iniziale del documento], [Alessandro Rasia dal Polo], [Sara Stefani],
)

#pagebreak()
#outline(title: "Indice", depth: 3, indent: auto)
#pagebreak()


= Introduzione

== Scopo del documento
Lo scopo del documento è definire in modo formale, rigoroso e strutturato i requisiti software del sistema *NEXUM#super[G] Concierge#super[G]*, sviluppato dal gruppo *RickandCommit* per conto dell'azienda proponente#super[G] *Eggon S.r.l.*
All'interno del testo le funzionalità richieste comprese di casi d'uso sono classificate in requisiti obbligatori, desiderabili e opzionali, secondo le specifiche fornite dal capitolato#super[G] C2 e quelle emerse dagli incontri con l'azienda proponente.

== Scopo del prodotto
Il prodotto *NEXUM Concierge* è un assistente conversazionale pensato per integrarsi nell'ecosistema *NEXUM*. L'obiettivo primario è agevolare l'accesso dei dipendenti alle informazioni e ai servizi aziendali attraverso il linguaggio naturale.

L'assistente è in grado di rispondere a diverse richieste utilizzando delle abilità#super[G] specifiche:
1. *Conoscenza aziendale#super[G]:* consultazione documentale dei regolamenti e contratti interni tramite architettura RAG#super[G] (*Retrieval-Augmented Generation*), con citazione#super[G] esplicita delle fonti e astensione#super[G] formale in caso di carenza o contrasto informativo.
2. *Conoscenza del prodotto:* guida contestuale all'uso delle funzionalità dell'applicazione NEXUM sulla base dei manuali operativi ufficiali.
3. *Consultazione dei dati personali:* lettura certificata e deterministica dei dati di cartellino (ferie#super[G] e permessi#super[G] approvati già trascorsi, residui, storico richieste) tramite servizi applicativi autorizzati.
4. *Esecuzione di operazioni:* procedura guidata per la raccolta, riepilogo formale, conferma esplicita#super[G] e registrazione di richieste di assenza.
5. *Governo della conoscenza (Backoffice#super[G]):* ambiente amministrativo riservato al personale HR#super[G] per il caricamento, organizzazione in bucket#super[G], sostituzione e ritiro delle fonti informative.

== Glossario
Al fine di prevenire qualsiasi ambiguità, i termini tecnici, gli acronimi e i concetti specifici di dominio utilizzati nella documentazione sono raccolti e formalizzati nel *Glossario* del progetto. I termini definiti nel glossario sono contraddistinti alla prima occorrenza con una "G" ad apice (es. LLM#super[G]).

== Riferimenti

=== Riferimenti normativi
- *Norme di Progetto#super[G]:* documento interno del gruppo *RickandCommit*, versione `v0.1.0` (`RTB/Norme_di_Progetto.typ`).
- *Capitolato d'Appalto C2 — NEXUM Concierge:* documento di specifiche tecniche rilasciato da *Eggon S.r.l.*, #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C2-Concierge.pdf")[www.math.unipd.it/\~tullio/IS-1/2026/Progetto/C2-Concierge.pdf]. Ultimo accesso: 2026-12-04.
- *Verbale Esterno#super[G] 2026-11-10:* verbale del primo incontro tecnico di allineamento tra il gruppo *RickandCommit* e i referenti di *Eggon S.r.l.* (`VE-1`).
- *Verbale Esterno 2026-11-17:* verbale del secondo incontro tecnico di allineamento tra il gruppo *RickandCommit* e i referenti di *Eggon S.r.l.* (`VE-2`).
- *Verbale Esterno 2026-11-24:* verbale del terzo incontro tecnico di allineamento tra il gruppo *RickandCommit* e i referenti di *Eggon S.r.l.* (`VE-3`, approvato il 2026-11-25 e firmato il 2026-11-26).
- *Verbale Esterno 2026-12-01:* verbale del quarto incontro tecnico di allineamento tra il gruppo *RickandCommit* e i referenti di *Eggon S.r.l.* (`VE-4`).
- *Comunicazione di Eggon S.r.l. via Telegram 2026-12-04:* risposte di *Eggon S.r.l.* alle domande del gruppo su preavviso per ferie e permessi, perimetro informativo del Concierge, manuale NEXUM, ambiente di test e riservatezza dei documenti (`CE-1`).
- *Specifiche API#super[G] NEXUM v0.8 (`/v3/integrations/`):* contratto tecnico di integrazione rilasciato da *Eggon S.r.l.* (v0.8, 2026-12-10), che sostituisce la v0.6 del 2026-12-02 (`API-v0.8`).
- *Regolamento aziendale#super[G] EGGON (2025-10-13):* regolamento interno di Eggon S.r.l. sui doveri del personale, da cui derivano i vincoli di preavviso per le ferie (`REG-EGG`).

=== Riferimenti informativi
- *Standard ISO/IEC/IEEE 29148:2018:* _Systems and software engineering — Life cycle processes — Requirements engineering_, #link("https://www.iso.org/standard/72089.html")[www.iso.org/standard/72089.html]. Ultimo accesso: 2026-12-04.
- *UML 2.5.1:* specifica OMG del linguaggio di modellazione unificato (formal/17-12-05), #link("https://www.omg.org/spec/UML/2.5.1")[www.omg.org/spec/UML/2.5.1]. Ultimo accesso: 2026-12-14.
- *Writing Effective Use Cases:* A. Cockburn, Addison-Wesley, 2001, ISBN 978-0-201-70225-5.
- *UML Distilled:* M. Fowler, _UML Distilled: A Brief Guide to the Standard Object Modeling Language_, 3a edizione, Addison-Wesley, ISBN 0-321-19368-7.
- *Object-Oriented Software Engineering:* I. Jacobson et al., _Object-Oriented Software Engineering: A Use Case Driven Approach_, Addison-Wesley, 1992.
- *Glossario:* versione `v0.2.0` (`RTB/Glossario.typ`).
- *Lezioni del Prof. Riccardo Cardin:* slide _Diagrammi dei casi d'uso_ del corso di Ingegneria del Software su analisi dei requisiti#super[G] e casi d'uso, #link("https://www.math.unipd.it/~rcardin/swea/2022/Diagrammi%20Use%20Case.pdf")[www.math.unipd.it/\~rcardin/swea/2022/Diagrammi Use Case.pdf]. Ultimo accesso: 2026-12-04.
- *Verbale Interno#super[G] 2026-11-18:* verbale della riunione interna di avvio Sprint#super[G] 2 RTB#super[G].

#pagebreak()

= Descrizione generale

== Obiettivo del prodotto e contesto operativo
Il progetto prevede lo sviluppo del sistema *NEXUM Concierge*, un assistente integrato all'interno di una WebApp/PWA#super[G] per il personale aziendale e un Backoffice amministrativo dedicato per la gestione della conoscenza. L'obiettivo primario è agevolare l'accesso dei dipendenti alle informazioni e ai servizi aziendali attraverso il linguaggio naturale.

Lo sviluppo del software segue un approccio iterativo e agile a sprint: partendo da un prototipo verificativo (*Proof of Concept - PoC#super[G]*) per la validazione della fattibilità tecnologica, si prosegue poi verso il rilascio di un *Minimum Viable Product (MVP#super[G])* pienamente operativo e collaudabile focalizzato sul dominio verticale di *ferie e permessi*.
L'obiettivo a lungo termine, espresso dai requisiti opzionali, prevede di integrare Concierge all'interno della piattaforma NEXUM.

In particolare, per il perimetro dell'MVP sono stati concordati con l'azienda i seguenti limiti:
- gestione di una *singola azienda* (esclusa la gestione multi-azienda);
- *ruolo amministrativo unico* (HR/Amministrazione#super[G] e Responsabile Fonti coincidono) e visibilità predefinita dei Bucket estesa a tutti i dipendenti aziendali senza gestione obbligatoria di gruppi o permessi (`VE-3.3`);
- gestione esclusiva di *ferie e permessi*, entrambi richiedibili sia a giornata intera sia a ore (parziali), con campo note opzionale fino a 255 caratteri (esclusa la tipologia malattia; `VE-3.4`, `API-v0.8`);
- *consultazione informativa* dei regolamenti aziendali obbligatoria su ferie, permessi e malattia ed estesa all'intero regolamento come funzionalità desiderabile, senza ampliare le funzionalità operative (`CE-1.2`);
- *divieto di modifica diretta* delle richieste già inviate e gestione dell'eventuale cancellazione direttamente sul portale NEXUM.

== Confine del sistema
Il confine del sistema delimita in maniera non ambigua le responsabilità del software da realizzare rispetto agli attori e ai servizi esterni. Il sistema *NEXUM Concierge* comprende:
- L'interfaccia utente conversazionale (WebApp / PWA fruibile da browser desktop e mobile)
- L'interfaccia amministrativa di Backoffice per la gestione dei bucket e delle fonti
- L'orchestratore del dialogo e la logica di business applicativa per l'identificazione e il routing delle intenzioni dell'utente
- Il motore di integrazione documentale e ricerca semantica
- Il database interno per la persistenza delle conversazioni e della base di conoscenza vettoriale (`pgvector`) e i tool applicativi controllati in Ruby (`ruby_llm`)

== Modellazione degli attori
Prendendo a riferimento lo standard ISO/IEC/IEEE 29148:2018 e la notazione UML 2.5.1, un *Attore#super[G]* rappresenta un ruolo giocato da un'entità esterna non modificabile che interagisce direttamente con il sistema per raggiungere un obiettivo o per supportare l'erogazione di un servizio:
- *Attore Primario:* entità che avvia l'interazione per raggiungere un proprio obiettivo di business;
- *Attore Secondario:* sistema esterno, servizio o piattaforma di terze parti non modificabile che viene interpellato dal sistema durante l'interazione per completare l'obiettivo dell'attore primario;
- *Caso d'Uso#super[G] (UC):* insieme di scenari (principale ed estensioni/inclusioni/generalizzazioni) che descrivono la sequenza di interazioni tra uno o più attori e il sistema per produrre un risultato misurabile e di valore per l'attore.

#text(size: 9pt)[
#set par(justify: false)
#table(
  columns: (3.5cm, 2.1cm, 1fr, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 6pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Attore*], [*Tipologia*], [*Ruolo nel Dominio*], [*Motivazione di Esternalità al Sistema*]),
  
  [*Dipendente*\ (Personale)],
  [Primario],
  [Persona fisica autenticata facente parte dell'azienda. Utilizza la chat del Concierge per richiedere informazioni e gestire le richieste di ferie/permessi],
  [È l'utente finale umano che fornisce gli stimoli al sistema tramite l'interfaccia utente],

  [*Amministratore HR*\ (Responsabile Fonti)],
  [Primario],
  [Persona fisica con privilegi amministrativi. Accede al Backoffice per caricare, organizzare in bucket, aggiornare e ritirare le fonti aziendali],
  [È l'operatore umano responsabile del patrimonio informativo aziendale nel backoffice],

  [*Provider LLM*\ (AWS Bedrock)],
  [Secondario],
  [Servizio cloud esterno di inferenza per modelli linguistici (es. Claude) erogato tramite API da AWS su infrastruttura Eggon. Fornisce comprensione semantica e sintesi],
  [Sistema esterno proprietario; il software sviluppato invia prompt strutturati e riceve completamenti testuali senza controllarne la piattaforma],

  [*Servizi NEXUM*],
  [Secondario],
  [Insieme di API aziendali (reali o simulate per la fase PoC/MVP) che gestiscono l'accesso ai dati personali e la registrazione formale delle richieste di assenza],
  [Sistema enterprise preesistente con cui il Concierge dialoga per eseguire controlli deterministici e garantire la persistenza transazionale],
)
]


== Riservatezza dei dati, privacy (GDPR) e gestione token
- *Protezione dei dati personali:* i dati anagrafici, i saldi ferie e i dettagli delle richieste personali non vengono mai inviati ai modelli linguistici cloud a fini di addestramento o persistenza remota.
- *Gestione del budget AWS#super[G] Bedrock:* la piattaforma è soggetta a limiti di spesa concordati con Eggon. Il sistema ottimizza la lunghezza dei prompt#super[G], applica limiti massimi di token in input/output e traccia l'uso complessivo per preservare la sostenibilità economica del servizio.

== Fonti dei requisiti
I requisiti software sono stati ricavati ed elaborati a partire dalle seguenti fonti tracciate:
- *Capitolato d'Appalto C2:* documento di specifiche tecniche (requisiti di business#super[G] identificati dal codice `RB-xx`).
- *Verbale Esterno 2026-11-10:* primo incontro di allineamento tecnico con i referenti di Eggon S.r.l. (decisioni e vincoli identificati da `VE-1.x`).
- *Verbale Esterno 2026-11-17:* secondo incontro di allineamento tecnico con i referenti di Eggon S.r.l. (decisioni e vincoli identificati da `VE-2.x`).
- *Verbale Esterno 2026-11-24:* terzo incontro di allineamento tecnico con i referenti di Eggon S.r.l. (decisioni e vincoli identificati da `VE-3.x`).
- *Verbale Esterno 2026-12-01:* quarto incontro di allineamento tecnico con i referenti di Eggon S.r.l. (decisioni e vincoli identificati da `VE-4.x`).
- *Comunicazione di Eggon S.r.l. via Telegram 2026-12-04:* risposte di Eggon S.r.l. alle domande del gruppo su preavviso, perimetro informativo, manuale NEXUM, ambiente di test e riservatezza (decisioni e vincoli identificati da `CE-1.x`).
- *Specifiche API NEXUM v0.8 (`API-v0.8`):* contratto tecnico di integrazione `/v3/integrations/` rilasciato da Eggon S.r.l. (v0.8, 2026-12-10), che sostituisce la v0.6 del 2026-12-02.
- *Regolamento aziendale EGGON (`REG-EGG`):* regolamento interno di Eggon S.r.l. del 2025-10-13, fonte dei vincoli verificabili sulle richieste di ferie (preavviso).
- *Analisi del Dominio (AD):* requisiti impliciti riguardanti usabilità per WebApp/PWA e standard di sicurezza.

== Caratteristiche degli utenti
- *Dipendente#super[G]:* collaboratore aziendale senza competenze tecniche specifiche. Può formulare richieste composte o parziali.
- *Amministratore HR:* operatore con familiarità sui processi aziendali e sulla documentazione interna. Richiede controlli precisi su autorizzazioni, viste tabellari chiare, feedback asincrono sull'ingestione e log di audit verificabili.

== Piattaforma di esecuzione e vincoli generali
- *Fruibilità Web:* interfaccia fruibile tramite WebApp moderna (compatibile con browser desktop e mobile standard)
- *Database e Vettorializzazione:* adozione di PostgreSQL con estensione `pgvector` per il motore RAG
- *Autenticazione#super[G] e delega verso i Servizi NEXUM:* l'integrazione applicativa adotta il flusso OAuth 2.0 a due livelli definito in `API-v0.8` (credenziale aziendale da 60 minuti, lookup del dipendente tramite identificativo opaco e anonimizzato riutilizzabile, acquisizione del token delegato per dipendente valido 15 minuti); nell'ambiente dimostrativo PoC/RTB l'identità del dipendente lato interfaccia può essere selezionata tramite selettore di contesto per singola azienda, in conformità con quanto concordato
- *Persistenza intra-sessione e assenza di memoria cross-sessione:* come stabilito dal capitolato e confermato con l'azienda (`VE-2.3`), la conversazione corrente viene mantenuta all'interno della singola sessione anche in caso di ricaricamento della pagina o cambio schermata, finché l'utente non avvia esplicitamente una nuova sessione; tra sessioni distinte il sistema resta invece stateless e ogni nuova sessione parte da uno stato iniziale pulito

#pagebreak()

= Casi d'uso

== Convenzioni sui casi d'uso
In conformità alle norme di progetto concordate:
- *Regola di denominazione:* i casi d'uso adottano una forma nominale chiara (*Azione/Sostantivo + Oggetto*), formulati dal punto di vista dell'attore interagente.
- *Relazioni tra casi d'uso:*
  - *`<<include>>`:* la funzionalità inclusa è eseguita sempre e necessariamente durante l'esecuzione del caso d'uso base.
  - *`<<extend>>`:* la funzionalità estesa rappresenta una variante del flusso del caso d'uso base, attivata al verificarsi di una condizione in uno specifico punto di estensione (*extension point*); al termine, il flusso ritorna al caso d'uso base e ne raggiunge le postcondizioni (UML 2.5.1).
- *Scenari di errore:* i casi in cui il caso d'uso principale non può concludersi con successo (errori tecnici, rifiuti, blocchi) non sono modellati con `<<extend>>`, perché non ritornano alle postcondizioni del caso principale. Sono elencati nella voce *Scenari di errore* del caso d'uso principale e descritti in casi d'uso dedicati, indicati con tipo *Errore* nella tabella riassuntiva.
- *Casi d'uso autonomi:* i casi d'uso che non sono né varianti né errori di un altro caso d'uso (avvio di una nuova sessione, annullamento della preparazione di una richiesta) hanno tipo *Autonomo* nella tabella riassuntiva e sono indicati come *Casi d'uso autonomi correlati* nel caso d'uso principale.

== Tabella riassuntiva dei casi d'uso

#text(size: 8.5pt)[
#set par(justify: false)
#table(
  columns: (1.5cm, 1fr, 2.2cm, 3.0cm, 2.5cm, 2.5cm),
  align: (center, left, center, left, left, left),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header(
    [*Codice*],
    [*Titolo Caso d'Uso*],
    [*Tipo*],
    [*Attore Primario*],
    [*Attori Secondari*],
    [*Fonti*],
  ),

  [UC1], [Interazione chat testuale], [Base], [Dipendente], [Provider LLM], [RB-01, RB-02, RB-03, RB-04, VE-2.3],
  [UC1.1], [Chiarimento di informazioni ambigue], [\<\<extend\>\>], [Dipendente], [Provider LLM], [RB-04, VE-4.1],
  [UC1.2], [Visualizzazione errore di comunicazione LLM], [Errore], [Dipendente], [Provider LLM], [RB-14, VE-2.4],
  [UC1.3], [Visualizzazione errore di connessione lato client], [Errore], [Dipendente], [—], [RB-14, VE-2.4],
  [UC1.4], [Avvio nuova sessione di chat], [Autonomo], [Dipendente], [—], [RB-04, VE-2.3],
  [UC2], [Richiesta informazioni su regolamenti aziendali], [Base], [Dipendente], [Provider LLM], [RB-02, RB-08, VE-2.2, CE-1.2],
  [UC2.1], [Visualizzazione messaggio di astensione], [Errore], [Dipendente], [Provider LLM], [RB-08, VE-2.2],
  [UC3], [Richiesta istruzioni su funzionalità NEXUM], [Base], [Dipendente], [Provider LLM], [RB-02, RB-07, RB-08],
  [UC3.1], [Visualizzazione assenza istruzioni prodotto], [Errore], [Dipendente], [Provider LLM], [RB-08],
  [UC4], [Consultazione dati personali, ferie e permessi], [Base], [Dipendente], [Servizi NEXUM, Provider LLM], [RB-01, RB-02, RB-09, RB-10, API-v0.8],
  [UC4.1], [Visualizzazione errore recupero dati personali], [Errore], [Dipendente], [Servizi NEXUM], [RB-14, VE-2.4, API-v0.8],
  [UC4.2], [Visualizzazione indisponibilità funzionale di saldi o riepilogo assenze], [Errore], [Dipendente], [Servizi NEXUM], [API-v0.8, VE-3.1],
  [UC5], [Consultazione stato richieste presentate], [Base], [Dipendente], [Servizi NEXUM, Provider LLM], [RB-01, RB-09, RB-13, VE-2.5, AD],
  [UC5.1], [Visualizzazione errore recupero stato richieste], [Errore], [Dipendente], [Servizi NEXUM], [RB-14, VE-2.4, API-v0.8],
  [UC6], [Registrazione richiesta ferie o permessi], [Base], [Dipendente], [Servizi NEXUM, Provider LLM], [RB-01, RB-02, RB-04, RB-11, RB-12, RB-13, VE-1.4, VE-2.5, VE-3.4, CE-1.1, API-v0.8, REG-EGG, AD],
  [UC6.1], [Visualizzazione riepilogo dati richiesta], [\<\<include\>\>], [Dipendente], [Provider LLM], [RB-12, VE-1.4, VE-2.4, VE-3.4, API-v0.8],
  [UC6.2], [Conferma esplicita invio richiesta], [\<\<include\>\>], [Dipendente], [Servizi NEXUM, Provider LLM], [RB-12, VE-2.4, API-v0.8],
  [UC6.3], [Modifica dati della richiesta in preparazione], [\<\<extend\>\>], [Dipendente], [Provider LLM], [RB-12],
  [UC6.4], [Visualizzazione errore validazione o sovrapposizione], [Errore], [Dipendente], [Servizi NEXUM, Provider LLM], [RB-14, VE-1.4, VE-2.4, API-v0.8],
  [UC6.5], [Visualizzazione diniego per violazione regolamento aziendale], [Errore], [Dipendente], [Servizi NEXUM, Provider LLM], [RB-08, VE-2.4, VE-2.5, CE-1.1, API-v0.8, REG-EGG],
  [UC6.6], [Annullamento preparazione richiesta], [Autonomo], [Dipendente], [Provider LLM], [RB-12],
  [UC7], [Creazione Bucket di conoscenza], [Base], [Amministratore HR], [—], [RB-05, VE-2.2, VE-3.3],
  [UC7.1], [Visualizzazione errore validazione dati Bucket], [Errore], [Amministratore HR], [—], [RB-14],
  [UC8], [Visualizzazione elenco Bucket], [Base], [Amministratore HR], [—], [RB-05, VE-3.3],
  [UC9], [Modifica metadati Bucket], [Base], [Amministratore HR], [—], [RB-05, VE-3.3],
  [UC10], [Ritiro Bucket di conoscenza], [Base], [Amministratore HR], [—], [RB-05, VE-2.2],
  [UC11], [Caricamento nuova fonte documentale], [Base], [Amministratore HR], [—], [RB-05, RB-06, VE-2.2],
  [UC11.1], [Visualizzazione errore file non valido], [Errore], [Amministratore HR], [—], [RB-14],
  [UC12], [Sostituzione fonte documentale esistente], [Base], [Amministratore HR], [—], [RB-05, RB-06, VE-2.2],
  [UC13], [Ritiro fonte dalla consultazione], [Base], [Amministratore HR], [—], [RB-05, VE-2.2],
  [UC14], [Monitoraggio stato elaborazione fonti], [Base], [Amministratore HR], [—], [RB-06, RB-14],
  [UC14.1], [Visualizzazione dettaglio errore di elaborazione], [\<\<extend\>\>], [Amministratore HR], [—], [RB-14],
  [UC14.2], [Scaricamento file originale della fonte], [\<\<extend\>\>], [Amministratore HR], [—], [AD],
  [UC15], [Consultazione log operazioni e fonti consultate], [Base], [Amministratore HR], [—], [RB-15, VE-3.5, API-v0.8],
)
]

#pagebreak()

#show heading.where(level: 3): it => {
  pagebreak(weak: true)
  block(sticky: true, above: 0.4em, below: 0.6em)[#it]
}

== Macroarea 1: Interazione conversazionale e gestione del contesto
Gestisce l'invio di messaggi e la ricezione di risposte tramite interfaccia chat testuale. Il sistema mantiene il contesto dei messaggi scambiati per tutta la durata della singola sessione (anche in caso di ricaricamento della pagina o cambio schermata), identifica l'intento dell'utente e interviene proattivamente in caso di richieste ambigue o incomplete (`UC1.1`). Sono inoltre gestiti la comunicazione di eventuali errori del provider LLM (`UC1.2`), gli errori di connessione lato client (`UC1.3`) e l'avvio esplicito di una nuova sessione di chat priva di contesto pregresso (`UC1.4`).

#figure(image("Casi_Uso/out/macroarea1.svg", width: 85%), caption: [Diagramma panoramico – Macroarea 1])

=== UC1: Interazione chat testuale
#figure(image("Casi_Uso/out/UC1.svg", width: 70%), caption: [UC1 – Interazione chat testuale])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il dipendente invia una richiesta in linguaggio naturale tramite l'interfaccia chat e riceve una risposta pertinente, mantenendo il contesto della sessione corrente.
- *Precondizioni:* Il sistema è attivo; il dipendente è autenticato e si trova nella schermata della chat.
- *Trigger:* Il dipendente desidera porre una domanda o avviare un'operazione tramite l'assistente conversazionale.
- *Domini dei dati in ingresso:*
  - Messaggio: testo libero in linguaggio naturale, non vuoto; lunghezza massima stabilita in fase di progettazione di dettaglio.
- *Scenario Principale:*
  1. Il dipendente accede alla chat; se esiste una conversazione attiva nella sessione corrente (anche dopo un ricaricamento della pagina o un cambio schermata), il sistema la mantiene visibile.
  2. Il dipendente inserisce e invia un messaggio testuale in linguaggio naturale.
  3. Il sistema acquisisce il messaggio, lo interpreta nel contesto della sessione corrente con il supporto del Provider LLM e identifica la capacità richiesta (regolamenti aziendali, istruzioni NEXUM, dati personali o operazioni).
  4. Il sistema elabora la richiesta e mostra la risposta testuale nella chat, aggiornando la cronologia della sessione corrente.
- *Scenari Alternativi:*
  - Se il messaggio contiene elementi ambigui o incompleti, il sistema richiede un chiarimento (*UC1.1*).
  - Se il dipendente sceglie di iniziare da zero, avvia una nuova sessione di chat (*UC1.4*).
- *Scenari di errore:*
  - Se il Provider LLM non risponde o si verifica un errore tecnico persistente dopo i tentativi automatici di ripetizione, il sistema mostra un messaggio di errore non tecnico (*UC1.2*).
  - Se si verifica una caduta di rete o una disconnessione lato client, l'interfaccia segnala l'errore di connessione (*UC1.3*).
- *Postcondizioni:* Il dipendente visualizza la risposta del sistema e la cronologia della sessione corrente è aggiornata e mantenuta fino all'avvio esplicito di una nuova sessione.
- *Estensioni:* UC1.1.
- *Casi d'uso autonomi correlati:* UC1.4.

=== UC1.1: Chiarimento di informazioni ambigue
#figure(image("Casi_Uso/out/UC1_1.svg", width: 75%), caption: [UC1.1 – Chiarimento di informazioni ambigue])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il sistema rileva ambiguità o informazioni mancanti nel messaggio del dipendente e chiede un chiarimento mirato prima di procedere.
- *Precondizioni:* Il dipendente ha inviato un messaggio in `UC1` che ammette più interpretazioni o manca di parametri essenziali (es. una data priva di anno o di mese non deducibile dal contesto).
- *Condizione di estensione:* Nel contesto della richiesta sono presenti elementi ambigui o incompleti.
- *Domini dei dati in ingresso:*
  - Risposta di chiarimento: testo libero non vuoto; le date indicate sono normalizzate dal sistema nel formato AAAA-MM-GG e devono includere l'anno.
- *Scenario Principale:*
  1. Il sistema individua gli elementi mancanti o ambigui nella richiesta del dipendente con il supporto del Provider LLM.
  2. Il sistema sospende l'esecuzione della richiesta e formula nella chat una domanda di chiarimento chiara e mirata.
  3. Il dipendente risponde fornendo le precisazioni richieste, consentendo al dialogo di proseguire nel contesto corrente.
- *Postcondizioni:* Il dipendente ha ricevuto la richiesta di chiarimento e può completare i dati necessari per soddisfare la propria richiesta iniziale.

=== UC1.2: Visualizzazione errore di comunicazione LLM
#figure(image("Casi_Uso/out/UC1_2.svg", width: 75%), caption: [UC1.2 – Visualizzazione errore di comunicazione LLM])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il sistema informa il dipendente in modo comprensibile qualora la comunicazione con il Provider LLM fallisca in modo persistente.
- *Precondizioni:* Il dipendente ha inviato un messaggio in `UC1` e la comunicazione verso il Provider LLM ha generato un errore tecnico o un timeout anche dopo i tentativi automatici di ripetizione.
- *Condizione di errore:* Indisponibilità o errore tecnico persistente del Provider LLM.
- *Scenario Principale:*
  1. Il sistema rileva il fallimento persistente della comunicazione con il Provider LLM.
  2. Il sistema nasconde eventuali dettagli o codici tecnici interni e mostra nella chat un messaggio sintetico e comprensibile (es. servizio temporaneamente non disponibile, invitando a riprovare più tardi).
- *Postcondizioni:* Il dipendente è informato dell'impossibilità temporanea di ottenere risposta, senza esposizione di codici di errore tecnici e senza compromettere la sessione di chat.

=== UC1.3: Visualizzazione errore di connessione lato client
#figure(image("Casi_Uso/out/UC1_3.svg", width: 75%), caption: [UC1.3 – Visualizzazione errore di connessione lato client])
- *Attori:* Dipendente (Primario).
- *Descrizione:* L'interfaccia utente avvisa il dipendente in caso di perdita di connettività o interruzione della comunicazione lato client.
- *Precondizioni:* Il dipendente sta interagendo con la chat in `UC1` e si verifica una perdita di connessione di rete o una disconnessione verso il sistema.
- *Condizione di errore:* Perdita di connettività o disconnessione lato client.
- *Scenario Principale:*
  1. L'interfaccia utente rileva l'interruzione della connessione con il sistema.
  2. L'interfaccia mostra al dipendente un avviso chiaro sullo stato di disconnessione e sull'impossibilità temporanea di inviare o ricevere messaggi.
- *Postcondizioni:* Il dipendente è informato del problema di connettività lato client; i messaggi precedenti della sessione restano conservati fino al ripristino della connessione.

=== UC1.4: Avvio nuova sessione di chat
#figure(image("Casi_Uso/out/UC1_4.svg", width: 75%), caption: [UC1.4 – Avvio nuova sessione di chat])
- *Attori:* Dipendente (Primario).
- *Descrizione:* Il dipendente chiude esplicitamente la conversazione in corso per avviare una nuova sessione di chat priva del contesto precedente.
- *Precondizioni:* Il dipendente si trova in una sessione di chat attiva (`UC1`).
- *Trigger:* Il dipendente desidera iniziare una nuova conversazione senza mantenere il contesto di quella precedente.
- *Trigger:* Il dipendente seleziona la funzionalità di avvio di una nuova sessione di chat.
- *Scenario Principale:*
  1. Il dipendente richiede esplicitamente l'avvio di una nuova sessione di chat tramite l'interfaccia.
  2. Il sistema chiude la sessione conversazionale corrente.
  3. Il sistema apre una nuova sessione di chat pulita, pronta a ricevere nuovi messaggi senza memoria della conversazione precedente.
- *Postcondizioni:* La sessione precedente non è più attiva nella chat e il dipendente opera in una nuova sessione inizializzata da stato pulito.
#pagebreak()

== Macroarea 2: Consultazione della conoscenza (regolamenti e manuali)
Permette al dipendente di porre quesiti in linguaggio naturale relativi a due basi di conoscenza logicamente distinte:
1. *Regolamenti aziendali interni (`UC2`):* richieste su policy, preavvisi e regole aziendali caricate dal Backoffice. Il sistema consulta esclusivamente le fonti attive autorizzate (facendo prevalere la versione più recente in caso di aggiornamenti dello stesso regolamento) e indica sempre le fonti utilizzate nella risposta. In caso di carenza informativa o contrasti non risolvibili tra fonti diverse, il sistema si astiene esplicitamente (`UC2.1`).
2. *Manuali d'uso NEXUM (`UC3`):* istruzioni operative sul funzionamento della piattaforma applicativa, mantenute distinte dalle policy aziendali interne (conoscere come compilare una schermata non implica l'approvazione della richiesta). Se la funzionalità non è documentata nei manuali, il sistema lo comunica esplicitamente (`UC3.1`).

#figure(image("Casi_Uso/out/macroarea2.svg", width: 85%), caption: [Diagramma panoramico – Macroarea 2])

=== UC2: Richiesta informazioni su regolamenti aziendali
#figure(image("Casi_Uso/out/UC2.svg", width: 70%), caption: [UC2 – Richiesta informazioni su regolamenti aziendali])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il dipendente pone una domanda relativa alle regole e alle procedure aziendali su ferie, permessi e malattia (e, come funzionalità desiderabile, sull'intero regolamento aziendale, ad esempio smart working e riunioni) e riceve una risposta basata sui regolamenti attivi, completa di citazione delle fonti.
- *Precondizioni:* Il sistema è attivo; il dipendente è autenticato e si trova nella chat (`UC1`); esistono fonti aziendali attive autorizzate per il profilo del dipendente.
- *Trigger:* Il dipendente desidera chiarire una regola, un preavviso o una procedura prevista dal regolamento aziendale.
- *Scenario Principale:*
  1. Il dipendente formula in chat una domanda sulle regole o procedure aziendali (es. giorni minimi di preavviso o gestione del saldo negativo).
  2. Il sistema identifica l'intento come richiesta di conoscenza aziendale e ricerca le informazioni pertinenti esclusivamente tra le fonti attive autorizzate per il dipendente (escludendo le fonti ritirate/archiviate).
  3. Qualora siano presenti versioni successive di uno stesso regolamento, il sistema considera esclusivamente la versione più recente.
  4. Il sistema elabora la risposta in linguaggio naturale con il supporto del Provider LLM basandosi solo sulle evidenze recuperate.
  5. Il sistema mostra al dipendente la risposta in chat accompagnata dai riferimenti espliciti delle fonti utilizzate (nome del documento e sezione pertinente).
- *Scenari di errore:*
  - Se le fonti autorizzate risultano assenti, insufficienti o presentano contrasti non risolvibili tra documenti distinti, il sistema si astiene dal rispondere (*UC2.1*).
- *Postcondizioni:* Il dipendente visualizza una risposta accurata basata sui regolamenti aziendali attivi con i relativi riferimenti documentali.

=== UC2.1: Visualizzazione messaggio di astensione
#figure(image("Casi_Uso/out/UC2_1.svg", width: 75%), caption: [UC2.1 – Visualizzazione messaggio di astensione])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il sistema informa esplicitamente il dipendente che non può fornire una risposta affidabile perché le fonti aziendali autorizzate sono assenti, insufficienti o in contrasto non risolvibile.
- *Precondizioni:* Il dipendente ha inviato una domanda sui regolamenti aziendali (`UC2`), ma la ricerca sulle fonti attive autorizzate non ha prodotto informazioni sufficienti oppure ha rilevato un contrasto non risolvibile tra fonti diverse.
- *Condizione di errore:* Fonti autorizzate assenti, insufficienti o in contrasto non risolvibile.
- *Scenario Principale:*
  1. Il sistema verifica l'impossibilità di formulare una risposta supportata in modo certo dalle fonti aziendali attive.
  2. Il sistema evita di generare risposte non verificate e mostra in chat un messaggio esplicito di astensione, indicando chiaramente la carenza informativa o il contrasto riscontrato.
- *Postcondizioni:* Il dipendente è informato dell'impossibilità di rispondere con certezza e non riceve informazioni inventate o non supportate dai documenti aziendali.

=== UC3: Richiesta istruzioni su funzionalità NEXUM
#figure(image("Casi_Uso/out/UC3.svg", width: 70%), caption: [UC3 – Richiesta istruzioni su funzionalità NEXUM])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il dipendente chiede indicazioni operative su come utilizzare una funzionalità della piattaforma NEXUM (area ferie e permessi) e riceve istruzioni basate sui manuali ufficiali del prodotto.
- *Precondizioni:* Il sistema è attivo; il dipendente è autenticato e si trova nella chat (`UC1`); i manuali operativi NEXUM sono caricati e attivi nel sistema come fonte distinta dai regolamenti aziendali.
- *Trigger:* Il dipendente vuole sapere come utilizzare una schermata o una funzione dell'applicazione NEXUM.
- *Scenario Principale:*
  1. Il dipendente chiede in chat come eseguire un'operazione o dove trovare una funzione su NEXUM (es. come visualizzare o cancellare una richiesta sul portale).
  2. Il sistema identifica l'intento come richiesta di conoscenza del prodotto e ricerca le informazioni pertinenti esclusivamente nei manuali operativi NEXUM, mantenendoli separati dai regolamenti aziendali interni.
  3. Il sistema genera la guida operativa in linguaggio naturale con il supporto del Provider LLM.
  4. Il sistema mostra al dipendente le istruzioni richieste in chat indicando esplicitamente la fonte del manuale consultato (ed eventuale sezione pertinente).
- *Scenari di errore:*
  - Se nei manuali operativi NEXUM non sono presenti istruzioni relative alla funzionalità richiesta, il sistema lo segnala esplicitamente (*UC3.1*).
- *Postcondizioni:* Il dipendente visualizza le istruzioni operative richieste con indicazione della fonte del manuale NEXUM.

=== UC3.1: Visualizzazione assenza istruzioni prodotto
#figure(image("Casi_Uso/out/UC3_1.svg", width: 75%), caption: [UC3.1 – Visualizzazione assenza istruzioni prodotto])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il sistema comunica chiaramente al dipendente che la funzionalità NEXUM richiesta non è documentata nei manuali disponibili.
- *Precondizioni:* Il dipendente ha richiesto istruzioni operative su NEXUM (`UC3`), ma i manuali di prodotto caricati nel sistema non contengono informazioni pertinenti alla funzionalità domandata.
- *Condizione di errore:* Assenza di istruzioni pertinenti nei manuali operativi NEXUM.
- *Scenario Principale:*
  1. Il sistema rileva che nessun manuale operativo NEXUM copre la funzionalità richiesta dal dipendente.
  2. Il sistema mostra in chat un messaggio chiaro in cui dichiara l'assenza di istruzioni disponibili per la funzionalità indicata, evitando di formulare indicazioni non verificate.
- *Postcondizioni:* Il dipendente è informato che la funzionalità richiesta non è presente nei manuali operativi disponibili.

#pagebreak()

== Macroarea 3: Consultazione dei dati personali su ferie e permessi
Abilita la consultazione dei dati personali del dipendente tramite i Servizi NEXUM autorizzati. L'assistente conversazionale non esegue mai calcoli o deduzioni arbitrarie sui contatori.
- *Consultazione saldo e storico ferie/permessi (`UC4`):* il dipendente interroga il sistema sui propri contatori di ferie e permessi (maturati, approvati già trascorsi, in attesa e residui) con periodo e unità di misura espliciti. Gli errori tecnici di recupero sono gestiti in `UC4.1`. L'indisponibilità funzionale del servizio saldi o del riepilogo delle assenze su NEXUM è invece gestita in `UC4.2`.
- *Consultazione stato richieste presentate (`UC5`):* il dipendente visualizza l'elenco e lo stato aggiornato delle proprie richieste, classificate esclusivamente come *in attesa*, *approvata* o *rifiutata*. Eventuali errori tecnici di recupero sono gestiti in `UC5.1`.

#figure(image("Casi_Uso/out/macroarea3.svg", width: 85%), caption: [Diagramma panoramico – Macroarea 3])

=== UC4: Consultazione dati personali, ferie e permessi
#figure(image("Casi_Uso/out/UC4.svg", width: 70%), caption: [UC4 – Consultazione dati personali, ferie e permessi])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario), Servizi NEXUM (Secondario).
- *Descrizione:* Il dipendente consulta i propri saldi di ferie e permessi (con data di riferimento e ultimo aggiornamento) e il riepilogo delle proprie assenze in un periodo. I valori sono recuperati in modo deterministico dai Servizi NEXUM quando i relativi servizi sono disponibili.
- *Precondizioni:* Il sistema è attivo. Il dipendente è autenticato e si trova nella chat (`UC1`).
- *Trigger:* Il dipendente desidera conoscere il proprio saldo residuo#super[G] o il riepilogo di ferie e permessi per un determinato periodo.
- *Domini dei dati in ingresso:*
  - Tipologia: *ferie* oppure *permessi*.
  - Anno di riferimento (per i saldi): numero intero di quattro cifre.
  - Periodo (per il riepilogo delle assenze): data iniziale e data finale nel formato AAAA-MM-GG, da indicare insieme, per un massimo di 366 giorni.
- *Scenario Principale:*
  1. Il dipendente chiede in chat informazioni sui propri dati di ferie o permessi (es. ferie approvate già trascorse nell'anno corrente o ore di permesso residue).
  2. Il sistema interpreta la richiesta con il supporto del Provider LLM nel dialogo di `UC1` e individua tipologia e periodo. Se il periodo è ambiguo, richiede chiarimenti tramite `UC1.1`.
  3. Il sistema interroga i Servizi NEXUM nel contesto esclusivo del dipendente autenticato per recuperare i saldi e/o il riepilogo delle assenze del periodo richiesto (al massimo 366 giorni).
  4. I Servizi NEXUM verificano l'identità e restituiscono i dati personali certificati (tipologia, periodo, unità di misura e contatori).
  5. Il sistema presenta i dati ricevuti in linguaggio naturale, indicando periodo, tipologia e unità di misura (giorni o ore). Le assenze approvate già trascorse sono descritte come «approvate già trascorse» (mai come «fruite» o «godute»); per le assenze in corso il conteggio è «fino a ieri», escludendo la giornata corrente. Il sistema non converte mai ore in giorni (o viceversa) e non somma valori con unità diverse. In assenza di dati applicativi certi non esegue deduzioni arbitrarie e non mostra mai dati simulati di test come reali.
- *Scenari di errore:*
  - Se i Servizi NEXUM risultano indisponibili o restituiscono un errore tecnico persistente dopo i tentativi di ripetizione, il sistema notifica l'errore in modo non tecnico (*UC4.1*).
  - Se i Servizi NEXUM segnalano l'indisponibilità funzionale del servizio saldi o del riepilogo delle assenze, il sistema non effettua nuovi tentativi e informa chiaramente il dipendente (*UC4.2*).
- *Postcondizioni:* Il dipendente visualizza i propri saldi e il riepilogo delle assenze del periodo richiesto, aggiornati e certificati dai Servizi NEXUM.

=== UC4.1: Visualizzazione errore recupero dati personali
#figure(image("Casi_Uso/out/UC4_1.svg", width: 75%), caption: [UC4.1 – Visualizzazione errore recupero dati personali])
- *Attori:* Dipendente (Primario), Servizi NEXUM (Secondario).
- *Descrizione:* Il sistema informa il dipendente in modo chiaro e non tecnico se il recupero dei dati personali dai Servizi NEXUM fallisce per un errore tecnico persistente.
- *Precondizioni:* Il dipendente ha richiesto i propri dati personali (`UC4`). La comunicazione con i Servizi NEXUM è fallita anche dopo i tentativi automatici (al massimo 3, solo per errori transitori o limiti di frequenza).
- *Condizione di errore:* Errore tecnico persistente o indisponibilità temporanea dei Servizi NEXUM durante il recupero dei dati personali.
- *Scenario Principale:*
  1. Il sistema rileva il fallimento persistente nel recupero dei dati personali dai Servizi NEXUM.
  2. Il sistema filtra eventuali codici o dettagli tecnici interni e mostra in chat un messaggio sintetico e comprensibile, invitando il dipendente a riprovare più tardi.
- *Postcondizioni:* Il dipendente è avvisato dell'impossibilità temporanea di consultare i propri dati personali senza esposizione di dettagli tecnici.

=== UC4.2: Visualizzazione indisponibilità funzionale di saldi o riepilogo assenze
#figure(image("Casi_Uso/out/UC4_2.svg", width: 75%), caption: [UC4.2 – Visualizzazione indisponibilità funzionale di saldi o riepilogo assenze])
- *Attori:* Dipendente (Primario), Servizi NEXUM (Secondario).
- *Descrizione:* Il sistema informa il dipendente che il servizio di consultazione dei saldi o del riepilogo delle assenze non è disponibile sui Servizi NEXUM (ambiente di produzione). Evita nuovi tentativi automatici e garantisce che eventuali dati simulati di test non siano mai esposti come reali.
- *Precondizioni:* Il dipendente ha richiesto la consultazione dei propri saldi (`UC4`). I Servizi NEXUM hanno segnalato l'indisponibilità funzionale del servizio saldi o del riepilogo delle assenze.
- *Condizione di errore:* I Servizi NEXUM segnalano l'indisponibilità funzionale del servizio saldi o del riepilogo delle assenze.
- *Scenario Principale:*
  1. Il sistema riceve dai Servizi NEXUM la segnalazione di indisponibilità funzionale del servizio saldi o del riepilogo delle assenze.
  2. Il sistema riconosce la condizione come non ripetibile e non esegue alcun tentativo automatico di ripetizione.
  3. Il sistema comunica in linguaggio naturale al dipendente che i saldi o il riepilogo delle assenze non sono al momento disponibili tramite NEXUM. Invita quindi il dipendente a verificare tramite i canali aziendali dedicati.
- *Postcondizioni:* Il dipendente è informato dell'indisponibilità funzionale del servizio saldi o del riepilogo delle assenze. Nessun dettaglio tecnico né alcun dato stimato o simulato viene mostrato.

=== UC5: Consultazione stato richieste presentate
#figure(image("Casi_Uso/out/UC5.svg", width: 70%), caption: [UC5 – Consultazione stato richieste presentate])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario), Servizi NEXUM (Secondario).
- *Descrizione:* Il dipendente consulta l'elenco delle proprie richieste di ferie e permessi inviate e il relativo stato aggiornato (*in attesa*, *approvata* o *rifiutata*).
- *Precondizioni:* Il sistema è attivo. Il dipendente è autenticato e si trova nella chat (`UC1`).
- *Trigger:* Il dipendente vuole verificare l'esito o lo stato di avanzamento delle proprie richieste di ferie o permessi già presentate.
- *Domini dei dati in ingresso:*
  - Periodo: opzionale, data iniziale e data finale nel formato AAAA-MM-GG.
  - Stato: opzionale, uno tra *in attesa*, *approvata* e *rifiutata*.
- *Scenario Principale:*
  1. Il dipendente chiede in chat di visualizzare le proprie richieste di ferie o permessi presentate (eventualmente specificando un periodo o uno stato).
  2. Il sistema interpreta la richiesta con il supporto del Provider LLM e interroga i Servizi NEXUM nel contesto esclusivo del dipendente autenticato.
  3. I Servizi NEXUM restituiscono l'elenco aggiornato delle richieste del dipendente con tipologia, periodo e stato corrente.
  4. Il sistema mostra in chat le richieste distinguendo esplicitamente tra i tre stati previsti: *in attesa*, *approvata* e *rifiutata*.
- *Scenari Alternativi:*
  - Se non risultano richieste presenti per il dipendente nel periodo o filtro indicato, il sistema lo comunica esplicitamente in chat.
- *Scenari di errore:*
  - Se i Servizi NEXUM risultano indisponibili o falliscono in modo persistente dopo i tentativi automatici di ripetizione, il sistema mostra un messaggio di errore non tecnico (*UC5.1*).
- *Postcondizioni:* Il dipendente visualizza l'elenco e lo stato aggiornato delle proprie richieste di ferie e permessi.

=== UC5.1: Visualizzazione errore recupero stato richieste
#figure(image("Casi_Uso/out/UC5_1.svg", width: 75%), caption: [UC5.1 – Visualizzazione errore recupero stato richieste])
- *Attori:* Dipendente (Primario), Servizi NEXUM (Secondario).
- *Descrizione:* Il sistema informa il dipendente in modo comprensibile qualora il recupero dell'elenco delle richieste dai Servizi NEXUM fallisca in modo persistente.
- *Precondizioni:* Il dipendente ha chiesto di consultare lo stato delle proprie richieste (`UC5`). La chiamata ai Servizi NEXUM è fallita anche dopo i tentativi automatici (al massimo 3, solo per errori transitori o limiti di frequenza).
- *Condizione di errore:* Errore tecnico persistente o indisponibilità dei Servizi NEXUM durante il recupero dello stato delle richieste.
- *Scenario Principale:*
  1. Il sistema rileva il fallimento persistente nel recupero dell'elenco richieste dai Servizi NEXUM.
  2. Il sistema nasconde eventuali dettagli tecnici interni e mostra in chat un messaggio sintetico e comprensibile, invitando il dipendente a riprovare più tardi.
- *Postcondizioni:* Il dipendente è informato dell'impossibilità temporanea di consultare lo stato delle proprie richieste senza esposizione di errori tecnici.

#pagebreak()

== Macroarea 4: Registrazione di richieste di ferie e permessi (workflow guidato)
Rappresenta il flusso operativo dispositivo del sistema nell'ambito dell'MVP. Copre esclusivamente *ferie* e *permessi*, entrambi richiedibili sia a giornata intera sia a ore (parziali), con campo note opzionale fino a 255 caratteri. La malattia resta formalmente esclusa.
1. Il dipendente esprime in linguaggio naturale la volontà di inserire una richiesta di ferie o permesso, indicando modalità (giornata intera o fascia oraria), date ed eventuali note.
2. Il sistema raccoglie i parametri e risolve eventuali ambiguità in `UC1` (`UC1.1`). Verifica quindi i vincoli del regolamento aziendale (preavviso minimo e, se i saldi sono disponibili su NEXUM, le soglie di saldo negativo; in caso di violazione scatta `UC6.5`): poiché NEXUM non verifica tali regole e può approvare automaticamente, il controllo è bloccante e precede l'anteprima. Richiede poi ai Servizi NEXUM un'anteprima senza effetti (quantità calcolata, stato previsto, avvisi e sovrapposizioni) e mostra un *Riepilogo Formale Completo (`UC6.1`)*.
3. Il dipendente può modificare i dati prima dell'invio (`UC6.3`), annullare la preparazione (`UC6.6`) oppure fornire una *Conferma Esplicita (`UC6.2`)* per l'inoltro idempotente, associato all'anteprima confermata.
4. All'invio, i Servizi NEXUM verificano validità formale, completezza del profilo presenze, eventuali duplicati esatti e la corrispondenza con l'anteprima confermata (se non corrisponde più, il sistema ripete anteprima, riepilogo e conferma). Eventuali rifiuti definitivi o indisponibilità persistenti sono comunicati in modo non tecnico (`UC6.4`). A registrazione avvenuta, il sistema comunica lo stato effettivo (*in attesa* oppure *approvata* in caso di approvazione automatica), la quantità calcolata (giorni o ore) ed eventuali avvisi di sovrapposizione parziale. Non è prevista modifica diretta post-invio e l'eventuale cancellazione resta gestita sul portale NEXUM.

#figure(image("Casi_Uso/out/macroarea4.svg", width: 85%), caption: [Diagramma panoramico – Macroarea 4])

=== UC6: Registrazione richiesta ferie o permessi
#figure(image("Casi_Uso/out/UC6.svg", width: 70%), caption: [UC6 – Registrazione richiesta ferie o permessi])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario), Servizi NEXUM (Secondario).
- *Descrizione:* Il dipendente prepara, verifica, conferma e registra una nuova richiesta di ferie o permessi (a giornata intera oppure a ore) tramite il flusso conversazionale guidato.
- *Precondizioni:* Il sistema è attivo. Il dipendente è autenticato e si trova nella chat (`UC1`).
- *Trigger:* Il dipendente desidera inviare una nuova richiesta di ferie o di permesso.
- *Domini dei dati in ingresso:*
  - Tipologia: *ferie* oppure *permesso* (malattia esclusa nell'MVP).
  - Modalità: *giornata intera* oppure *a ore*.
  - Date: formato AAAA-MM-GG con anno obbligatorio; per più giorni la data iniziale non è successiva alla finale.
  - Fascia oraria (solo modalità *a ore*): HH:MM–HH:MM, con orario iniziale precedente a quello finale. L'orario di lavoro di riferimento è 9:00–13:00 e 14:00–18:00 (`REG-EGG`).
  - Note: testo opzionale, massimo 255 caratteri.
- *Scenario Principale:*
  1. Il dipendente esprime in chat l'intenzione di richiedere ferie o un permesso. Indica modalità (giornata intera o fascia oraria), periodo ed eventuali note opzionali (fino a 255 caratteri).
  2. Il sistema estrae i parametri della richiesta con il supporto del Provider LLM nel dialogo avviato in `UC1`. Se mancano dati essenziali o vi sono ambiguità (es. data priva di anno), richiede chiarimenti (`UC1.1`).
  3. Il sistema verifica i vincoli del regolamento aziendale attivo (es. preavviso minimo e, se i saldi sono disponibili su NEXUM, i limiti di saldo negativo). Il controllo avviene prima dell'anteprima perché NEXUM non lo esegue e potrebbe approvare automaticamente la richiesta.
  4. Il sistema richiede ai Servizi NEXUM un'anteprima senza effetti della richiesta e ne ottiene quantità calcolata, stato previsto, avvisi (sovrapposizioni, quantità zero) ed elenco delle sovrapposizioni.
  5. Il sistema mostra il riepilogo formale completo dei dati (*UC6.1*), evidenziando gli avvisi ricevuti e l'eventuale non verificabilità del saldo.
  6. Il dipendente fornisce la conferma esplicita per l'invio definitivo della richiesta (*UC6.2*).
  7. Il sistema inoltra la richiesta ai Servizi NEXUM nel contesto del dipendente autenticato, garantendo l'idempotenza dell'invio e associando l'anteprima confermata, e riceve l'esito della registrazione.
  8. Il sistema comunica in chat lo stato effettivo restituito dai Servizi NEXUM (*in attesa* oppure *approvata* in caso di approvazione automatica), la quantità calcolata (giorni o ore) ed eventuali avvisi di sovrapposizione parziale.
- *Scenari Alternativi:*
  - Se il dipendente desidera correggere uno o più dati prima dell'invio, modifica la richiesta in preparazione (*UC6.3*) e ripete riepilogo e conferma.
  - Se il dipendente non conferma l'invio dopo il riepilogo, la preparazione viene annullata (*UC6.6*).
- *Scenari di errore:*
  - Se la richiesta viola un vincolo verificabile del regolamento aziendale, il sistema blocca l'invio e fornisce un diniego motivato (*UC6.5*).
  - Se i Servizi NEXUM respingono la richiesta per duplicato esatto, dati non validi o profilo presenze incompleto, oppure risultano indisponibili dopo i tentativi di ripetizione, il sistema notifica l'errore (*UC6.4*).
  - Se l'anteprima confermata non corrisponde più allo stato su NEXUM, il sistema non registra nulla, ottiene una nuova anteprima, mostra un nuovo riepilogo e richiede una nuova conferma (*UC6.4*).
- *Postcondizioni:* La richiesta di ferie o permesso è registrata presso i Servizi NEXUM. Il dipendente riceve in chat lo stato effettivo (*in attesa* o *approvata*), la quantità calcolata ed eventuali avvisi.
- *Inclusioni:* UC6.1, UC6.2.
- *Estensioni:* UC6.3.
- *Casi d'uso autonomi correlati:* UC6.6.

=== UC6.1: Visualizzazione riepilogo dati richiesta
#figure(image("Casi_Uso/out/UC6_1.svg", width: 70%), caption: [UC6.1 – Visualizzazione riepilogo dati richiesta])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Prima dell'invio definitivo, il sistema presenta al dipendente un riepilogo completo e strutturato dei dati della richiesta in preparazione, con eventuali avvisi preventivi.
- *Precondizioni:* Il dipendente ha avviato `UC6`. Tutti i parametri obbligatori sono stati raccolti, disambiguati e sottoposti ai controlli preventivi (regolamento aziendale e anteprima senza effetti ottenuta dai Servizi NEXUM).
- *Scenario Principale:*
  1. Il sistema compone il riepilogo completo dei dati raccolti: tipologia (*ferie* o *permesso*), modalità (*giornata intera* o *a ore*), date complete di anno, eventuale fascia oraria e note opzionali. Include la quantità calcolata, lo stato previsto alla creazione (*in attesa* o *approvata*) ed eventuali avvisi su sovrapposizioni, quantità zero o non verificabilità del saldo.
  2. Il sistema visualizza il riepilogo nella chat, evidenziando che la richiesta non è ancora stata inviata e invitando il dipendente a verificarne la correttezza.
- *Postcondizioni:* Il dipendente visualizza il riepilogo completo della richiesta con eventuali avvisi preventivi ed è pronto a confermare, modificare o annullare.

=== UC6.2: Conferma esplicita invio richiesta
#figure(image("Casi_Uso/out/UC6_2.svg", width: 70%), caption: [UC6.2 – Conferma esplicita invio richiesta])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario), Servizi NEXUM (Secondario).
- *Descrizione:* Il dipendente esprime una conferma esplicita e univoca sul riepilogo presentato, autorizzando il sistema a trasmettere la richiesta ai Servizi NEXUM.
- *Precondizioni:* Il sistema ha mostrato al dipendente il riepilogo completo e aggiornato della richiesta (`UC6.1`) e nessuna modifica successiva ha invalidato tale riepilogo.
- *Scenario Principale:*
  1. Il dipendente verifica i dettagli nel riepilogo e fornisce una conferma esplicita e inequivocabile all'invio.
  2. Il sistema registra l'avvenuta conferma esplicita, la associa all'anteprima mostrata e autorizza l'inoltro definitivo della richiesta verso i Servizi NEXUM.
- *Postcondizioni:* La conferma esplicita del dipendente è acquisita e la richiesta è pronta per la registrazione definitiva presso i Servizi NEXUM.

=== UC6.3: Modifica dati della richiesta in preparazione
#figure(image("Casi_Uso/out/UC6_3.svg", width: 75%), caption: [UC6.3 – Modifica dati della richiesta in preparazione])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il dipendente modifica uno o più dati della richiesta prima che venga inviata definitivamente, invalidando qualsiasi conferma precedente e imponendo un nuovo riepilogo.
- *Precondizioni:* Il dipendente sta visualizzando il riepilogo della richiesta in preparazione (`UC6.1`) e la richiesta non è ancora stata inoltrata ai Servizi NEXUM.
- *Trigger:* Il dipendente rileva un'imprecisione nei dati riepilogati o desidera cambiare periodo, orari o note prima dell'invio.
- *Condizione di estensione:* Il dipendente richiede di modificare uno o più campi della richiesta prima della conferma definitiva.
- *Domini dei dati in ingresso:* gli stessi di `UC6`, limitatamente ai campi modificati (tipologia, modalità, date nel formato AAAA-MM-GG, fascia oraria HH:MM–HH:MM, note fino a 255 caratteri).
- *Scenario Principale:*
  1. Il dipendente indica in chat le variazioni da apportare ai dati della richiesta in preparazione.
  2. Il sistema aggiorna i parametri della richiesta con il supporto del Provider LLM e invalida qualsiasi eventuale conferma precedente.
  3. Il sistema ripresenta obbligatoriamente un nuovo riepilogo completo aggiornato (`UC6.1`) e richiede una nuova conferma esplicita (`UC6.2`).
- *Postcondizioni:* I dati della richiesta in preparazione sono aggiornati e la procedura richiede un nuovo ciclo di riepilogo e conferma prima di qualsiasi invio.

=== UC6.4: Visualizzazione errore validazione o sovrapposizione
#figure(image("Casi_Uso/out/UC6_4.svg", width: 75%), caption: [UC6.4 – Visualizzazione errore validazione o sovrapposizione])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario), Servizi NEXUM (Secondario).
- *Descrizione:* Il sistema informa in modo chiaro e non tecnico il dipendente quando i Servizi NEXUM rifiutano la registrazione per duplicato esatto, dati non validi o profilo presenze incompleto, oppure in caso di indisponibilità tecnica persistente.
- *Precondizioni:* Il dipendente ha confermato la richiesta (`UC6.2`). I Servizi NEXUM hanno restituito un rifiuto definitivo (duplicato esatto, dati non validi o profilo presenze incompleto) oppure hanno fallito anche dopo i tentativi automatici (al massimo 3) preservando la chiave di idempotenza o rispettando l'attesa per limiti di frequenza; oppure l'anteprima confermata dal dipendente non corrisponde più allo stato corrente su NEXUM.
- *Condizione di errore:* Rifiuto definitivo della registrazione da parte dei Servizi NEXUM oppure errore tecnico persistente durante l'invio.
- *Scenario Principale:*
  1. Il sistema riceve il rifiuto definitivo dai Servizi NEXUM senza ripetere la chiamata, oppure rileva il fallimento persistente dopo i tentativi selettivi di ripetizione. Se l'anteprima confermata non corrisponde più allo stato corrente, il sistema non ripete l'invio ma ottiene una nuova anteprima, mostra un nuovo riepilogo e richiede una nuova conferma (con nuova chiave di idempotenza).
  2. Il sistema impedisce la registrazione parziale o duplicata e nasconde ogni dettaglio tecnico interno. Mostra quindi in chat un messaggio chiaro che distingue la causa del mancato invio (richiesta duplicata, parametri non validi, profilo presenze incompleto da verificare con l'ufficio HR o temporanea indisponibilità).
- *Postcondizioni:* La richiesta non viene registrata su NEXUM. Il dipendente riceve una spiegazione chiara e comprensibile dell'esito negativo.

=== UC6.5: Visualizzazione diniego per violazione regolamento aziendale
#figure(image("Casi_Uso/out/UC6_5.svg", width: 75%), caption: [UC6.5 – Visualizzazione diniego per violazione regolamento aziendale])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario), Servizi NEXUM (Secondario).
- *Descrizione:* Il sistema blocca la preparazione della richiesta quando viola un vincolo del regolamento aziendale attivo e spiega il motivo del diniego al dipendente.
- *Precondizioni:* Il dipendente ha avviato `UC6` e il confronto tra i parametri richiesti, il regolamento attivo e i saldi (quando disponibili su NEXUM) evidenzia una violazione (es. preavviso inferiore a 7 giorni solari per ferie di durata pari o inferiore a 2 giorni o per permessi a ore, oppure inferiore a 30 giorni solari per ferie di durata superiore a 2 giorni, secondo il Regolamento aziendale EGGON e le risposte di Eggon `CE-1.1`; oppure soglia di saldo negativo superata). Per i casi per cui non è indicato un preavviso (permessi a giornata intera) il sistema non nega l'invio e informa il dipendente che il preavviso non è definito, invitandolo a verificarlo con l'ufficio HR. Se i saldi non sono disponibili, il sistema verifica comunque tutti gli altri vincoli e informa il dipendente che il controllo sul saldo non è eseguibile.
- *Condizione di errore:* La richiesta viola una regola numerica o procedurale verificabile definita nel regolamento aziendale attivo.
- *Scenario Principale:*
  1. Il sistema rileva che la richiesta non rispetta uno o più vincoli verificabili previsti dal regolamento aziendale attivo.
  2. Il sistema interrompe la procedura di invio senza inoltrare la richiesta ai Servizi NEXUM.
  3. Il sistema formula in chat un diniego motivato e comprensibile, indicando la regola violata e citando il riferimento al regolamento aziendale applicato.
- *Postcondizioni:* Nessuna richiesta viene inoltrata ai Servizi NEXUM. Il dipendente comprende chiaramente quale regola aziendale impedisce la richiesta.

=== UC6.6: Annullamento preparazione richiesta
#figure(image("Casi_Uso/out/UC6_6.svg", width: 75%), caption: [UC6.6 – Annullamento preparazione richiesta])
- *Attori:* Dipendente (Primario), Provider LLM (Secondario).
- *Descrizione:* Il dipendente annulla la preparazione di una richiesta di ferie o permesso prima dell'invio definitivo.
- *Precondizioni:* Il dipendente ha avviato `UC6` e si trova nella fase di preparazione o visualizzazione del riepilogo (`UC6.1`) prima della conferma definitiva.
- *Trigger:* Il dipendente decide di non procedere più con l'invio della richiesta in preparazione.
- *Trigger:* Il dipendente rifiuta la conferma o chiede esplicitamente di annullare la preparazione della richiesta.
- *Scenario Principale:*
  1. Il dipendente comunica in chat di voler annullare la richiesta in preparazione (o nega la conferma al riepilogo).
  2. Il sistema scarta i dati della bozza in preparazione senza effettuare alcun invio ai Servizi NEXUM.
  3. Il sistema conferma in chat che la procedura è stata annullata e nessuna richiesta è stata registrata.
- *Postcondizioni:* La preparazione della richiesta è annullata, nessuna operazione è stata eseguita sui Servizi NEXUM e il dipendente può continuare a usare la chat.

#pagebreak()

== Macroarea 5: Gestione di fonti e knowledge base (Backoffice)
Fornisce all'Amministratore HR (ruolo amministrativo unico per l'MVP nell'ambito della singola azienda) gli strumenti essenziali per governare la conoscenza aziendale:
- Creazione dei Bucket con visibilità predefinita estesa all'intera azienda nell'MVP (eventuale restrizione per gruppi destinatari ove configurata/disponibile come estensione opzionale; `UC7`) e segnalazione di dati non validi (`UC7.1`).
- Visualizzazione dell'elenco dei Bucket registrati (`UC8`).
- Modifica dei metadati dei Bucket (`UC9`).
- Ritiro tramite archiviazione logica di un intero Bucket dalla consultazione (`UC10`).
- Caricamento di documenti in formato PDF, sia testuali sia scansionati con supporto OCR#super[G] (`UC11`), e segnalazione di file non validi (`UC11.1`).
- Sostituzione di una fonte esistente con una nuova versione (`UC12`).
- Ritiro tramite archiviazione logica di una singola fonte dalla consultazione (`UC13`).
- Monitoraggio asincrono dello stato di elaborazione delle fonti (`UC14`), con dettaglio degli errori di elaborazione (`UC14.1`) e scaricamento opzionale del file originale (`UC14.2`).
- Visualizzazione dei log di audit delle operazioni, degli identificativi di correlazione verso i Servizi NEXUM e delle fonti citate nelle risposte (`UC15`).

#figure(image("Casi_Uso/out/macroarea5.svg", width: 85%), caption: [Diagramma panoramico – Macroarea 5])

=== UC7: Creazione Bucket di conoscenza
#figure(image("Casi_Uso/out/UC7.svg", width: 65%), caption: [UC7 – Creazione Bucket di conoscenza])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR crea un nuovo Bucket (contenitore configurabile di fonti documentali nell'ambito della singola azienda), specificandone nome univoco e descrizione; per l'MVP la visibilità è predefinita sull'intera azienda (con eventuale restrizione per gruppi destinatari come funzionalità opzionale qualora resa disponibile).
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi e accede alla sezione del Backoffice dedicata ai Bucket.
- *Trigger:* L'Amministratore HR desidera creare un nuovo Bucket di conoscenza.
- *Domini dei dati in ingresso:*
  - Nome del Bucket: testo obbligatorio, univoco nell'azienda; lunghezza massima stabilita in fase di progettazione di dettaglio.
  - Descrizione: testo; lunghezza massima stabilita in fase di progettazione di dettaglio.
  - Visibilità: predefinita sull'intera azienda nell'MVP; la restrizione per gruppi è opzionale (`RF-054`).
- *Scenario Principale:*
  1. L'Amministratore HR richiede la creazione di un nuovo Bucket.
  2. Il sistema mostra il modulo di creazione con i campi nome e descrizione (e, ove abilitata l'estensione opzionale, i gruppi destinatari).
  3. L'Amministratore HR compila nome e descrizione e conferma la creazione.
  4. Il sistema valida i dati inseriti e registra il nuovo Bucket in stato attivo, visibile per impostazione predefinita a tutti i dipendenti dell'azienda e inizialmente privo di fonti.
  5. Il sistema notifica all'Amministratore HR l'esito positivo dell'operazione.
- *Scenari di errore:*
  - Se i dati inseriti non superano la validazione (es. nome mancante o duplicato), il sistema segnala l'errore (*UC7.1*).
- *Postcondizioni:* Il Bucket è registrato, attivo e visibile nell'elenco dei Bucket; non contiene ancora fonti ed è pronto ad accoglierne.

=== UC7.1: Visualizzazione errore validazione dati Bucket
#figure(image("Casi_Uso/out/UC7_1.svg", width: 70%), caption: [UC7.1 – Visualizzazione errore validazione dati Bucket])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* Il sistema segnala all'Amministratore HR che i dati inseriti per un Bucket non sono validi, indicando i campi da correggere senza registrare né modificare il Bucket.
- *Precondizioni:* L'Amministratore HR ha confermato la creazione (`UC7`) o la modifica (`UC9`) di un Bucket e almeno un controllo di validazione ha esito negativo (es. nome mancante o nome già utilizzato da un altro Bucket).
- *Condizione di errore:* I dati inseriti durante la creazione o la modifica del Bucket non superano la validazione.
- *Scenario Principale:*
  1. Il sistema interrompe l'operazione in corso.
  2. Il sistema mostra, per ciascun campo non valido, un messaggio comprensibile che ne spiega il motivo, mantenendo nel modulo i dati già inseriti per agevolarne la correzione.
- *Postcondizioni:* Nessun Bucket è stato creato o modificato; il modulo resta disponibile per la correzione dei dati.

=== UC8: Visualizzazione elenco Bucket
#figure(image("Casi_Uso/out/UC8.svg", width: 65%), caption: [UC8 – Visualizzazione elenco Bucket])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR consulta l'elenco dei Bucket configurati con le relative informazioni di sintesi.
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi nel Backoffice.
- *Trigger:* L'Amministratore HR desidera consultare i Bucket di conoscenza configurati.
- *Scenario Principale:*
  1. L'Amministratore HR accede alla sezione dei Bucket nel Backoffice.
  2. Il sistema recupera i Bucket configurati e mostra l'elenco indicando, per ciascuno, nome, descrizione, stato (*attivo* o *ritirato*), numero di fonti contenute ed eventuali ambiti di visibilità configurati.
- *Scenari Alternativi:*
  - Se non è presente alcun Bucket configurato, il sistema lo segnala con un apposito messaggio informativo.
- *Postcondizioni:* L'elenco dei Bucket è visualizzato; nessun dato è stato modificato.

=== UC9: Modifica metadati Bucket
#figure(image("Casi_Uso/out/UC9.svg", width: 65%), caption: [UC9 – Modifica metadati Bucket])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR modifica nome e/o descrizione (ed eventuali restrizioni opzionali di visibilità ove disponibili) di un Bucket esistente senza alterare le fonti in esso contenute.
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi nel Backoffice ed è presente almeno un Bucket.
- *Trigger:* L'Amministratore HR desidera aggiornare i metadati di un Bucket esistente.
- *Domini dei dati in ingresso:*
  - Nome del Bucket: testo obbligatorio, univoco nell'azienda; lunghezza massima stabilita in fase di progettazione di dettaglio.
  - Descrizione: testo; lunghezza massima stabilita in fase di progettazione di dettaglio.
  - Visibilità: predefinita sull'intera azienda nell'MVP; la restrizione per gruppi è opzionale (`RF-054`).
- *Scenario Principale:*
  1. L'Amministratore HR seleziona un Bucket dall'elenco (`UC8`) e richiede la modifica dei metadati.
  2. Il sistema mostra il modulo precompilato con i valori correnti.
  3. L'Amministratore HR modifica uno o più campi tra nome e descrizione (e, ove abilitati, eventuali gruppi destinatari opzionali) e conferma l'aggiornamento.
  4. Il sistema valida i dati, aggiorna i metadati del Bucket e notifica l'esito positivo.
- *Scenari di errore:*
  - Se i dati modificati non superano la validazione, il sistema interrompe l'aggiornamento e segnala i campi errati (*UC7.1*).
- *Postcondizioni:* I metadati del Bucket sono aggiornati e si applicano alle interrogazioni successive del Concierge; le fonti del Bucket restano invariate.

=== UC10: Ritiro Bucket di conoscenza
#figure(image("Casi_Uso/out/UC10.svg", width: 65%), caption: [UC10 – Ritiro Bucket di conoscenza])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR ritira un intero Bucket dalla consultazione attiva tramite archiviazione logica; il Bucket e le sue fonti diventano immediatamente non utilizzabili dal Concierge ma restano conservati nello storico.
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi nel Backoffice ed è presente almeno un Bucket attivo.
- *Trigger:* L'Amministratore HR desidera escludere un intero Bucket dalla consultazione del Concierge.
- *Scenario Principale:*
  1. L'Amministratore HR seleziona un Bucket attivo dall'elenco (`UC8`) e richiede il ritiro del Bucket.
  2. Il sistema mostra il nome del Bucket e il numero di fonti interessate, richiedendo una conferma esplicita.
  3. L'Amministratore HR conferma il ritiro.
  4. Il sistema archivia logicamente il Bucket e tutte le sue fonti, escludendoli immediatamente dal recupero documentale, e notifica l'esito positivo.
- *Scenari Alternativi:*
  - Se l'Amministratore HR annulla alla richiesta di conferma, l'operazione termina senza alcuna modifica.
- *Postcondizioni:* Il Bucket e le relative fonti risultano ritirati e non sono più accessibili al Concierge né per nuove conversazioni né per il proseguimento di quelle in corso; i record restano conservati per la storicizzazione e il monitoraggio della qualità.

=== UC11: Caricamento nuova fonte documentale
#figure(image("Casi_Uso/out/UC11.svg", width: 65%), caption: [UC11 – Caricamento nuova fonte documentale])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR carica un documento in formato PDF (testuale o scansionato con supporto OCR) in un Bucket attivo; il sistema registra la nuova fonte e ne avvia l'elaborazione asincrona in unità di conoscenza#super[G] consultabili.
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi nel Backoffice ed è presente almeno un Bucket attivo.
- *Trigger:* L'Amministratore HR desidera rendere consultabile dal Concierge un nuovo documento aziendale.
- *Domini dei dati in ingresso:*
  - File: formato PDF (testuale o scansionato, con riconoscimento ottico dei caratteri), non vuoto e leggibile; dimensione massima 10 MB. Altri formati (.md, .txt) solo se si adotta il requisito desiderabile `RF-039`.
  - Bucket di destinazione: un Bucket attivo.
- *Scenario Principale:*
  1. L'Amministratore HR seleziona il Bucket attivo di destinazione, richiede il caricamento di una nuova fonte e sceglie il file PDF dal proprio dispositivo.
  2. L'Amministratore HR conferma il caricamento.
  3. Il sistema verifica la validità del file e registra la fonte nel Bucket assegnandole versione e data di caricamento.
  4. Il sistema avvia l'elaborazione asincrona del documento (includendo il riconoscimento ottico dei caratteri qualora il PDF sia una scansione), imposta lo stato della fonte su *in corso* e notifica l'avvio dell'operazione.
- *Scenari di errore:*
  - Se il file selezionato non è in un formato supportato, è vuoto o illeggibile, il sistema rifiuta il caricamento e mostra un errore (*UC11.1*).
- *Postcondizioni:* La fonte è registrata nel Bucket in stato *in corso* e diventa consultabile dal Concierge al termine positivo dell'elaborazione asincrona (`UC14`).

=== UC11.1: Visualizzazione errore file non valido
#figure(image("Casi_Uso/out/UC11_1.svg", width: 70%), caption: [UC11.1 – Visualizzazione errore file non valido])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* Il sistema segnala all'Amministratore HR che il file selezionato non può essere accettato come fonte, spiegandone il motivo senza registrare o modificare alcuna fonte.
- *Precondizioni:* L'Amministratore HR ha confermato il caricamento (`UC11`) o la sostituzione (`UC12`) di una fonte, ma il file selezionato non rispetta il formato supportato, risulta vuoto oppure danneggiato/illeggibile.
- *Condizione di errore:* Il file selezionato durante il caricamento o la sostituzione non supera la verifica di validità.
- *Scenario Principale:*
  1. Il sistema interrompe l'operazione di caricamento o sostituzione.
  2. Il sistema mostra un messaggio chiaro che indica la causa del rifiuto del file, consentendo all'Amministratore HR di selezionarne un altro.
- *Postcondizioni:* Nessuna fonte è stata registrata o modificata; eventuali versioni già presenti restano invariate.

=== UC12: Sostituzione fonte documentale esistente
#figure(image("Casi_Uso/out/UC12.svg", width: 65%), caption: [UC12 – Sostituzione fonte documentale esistente])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR sostituisce una fonte esistente con una nuova versione del documento; a elaborazione completata, la nuova versione prevale esclusivamente e la precedente viene archiviata logicamente.
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi nel Backoffice ed è presente almeno una fonte attiva in un Bucket attivo.
- *Trigger:* L'Amministratore HR desidera aggiornare una fonte esistente con una versione più recente del documento (es. un regolamento aggiornato).
- *Domini dei dati in ingresso:*
  - File: formato PDF (testuale o scansionato, con riconoscimento ottico dei caratteri), non vuoto e leggibile; dimensione massima 10 MB.
  - Fonte da sostituire: una fonte attiva in un Bucket attivo; la nuova versione riceve un numero di versione incrementato.
- *Scenario Principale:*
  1. L'Amministratore HR seleziona la fonte da sostituire nell'elenco (`UC14`), richiede la sostituzione e seleziona il nuovo file PDF.
  2. L'Amministratore HR conferma la sostituzione.
  3. Il sistema verifica la validità del file, lo registra come nuova versione della medesima fonte (con numero di versione incrementato e data di caricamento) e ne avvia l'elaborazione asincrona in stato *in corso*.
  4. Al termine positivo dell'elaborazione, il sistema rende consultabile la nuova versione e ritira tramite archiviazione logica la versione precedente.
- *Scenari Alternativi:*
  - Se l'elaborazione asincrona della nuova versione fallisce (`UC14.1`), la versione precedente resta consultabile fino al caricamento di un file valido.
- *Scenari di errore:*
  - Se il nuovo file non supera la validazione, il sistema interrompe la sostituzione e segnala l'errore (*UC11.1*), lasciando invariata la versione attuale.
- *Postcondizioni:* Solo la versione più recente è consultabile dal Concierge; la versione precedente resta attiva fino al completamento positivo dell'elaborazione della nuova ed è poi archiviata logicamente, risultando inaccessibile sia per nuove conversazioni sia per quelle in corso.

=== UC13: Ritiro fonte dalla consultazione
#figure(image("Casi_Uso/out/UC13.svg", width: 65%), caption: [UC13 – Ritiro fonte dalla consultazione])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR ritira una singola fonte documentale dalla consultazione attiva tramite archiviazione logica, conservandone lo storico ma impedendone l'uso da parte del Concierge.
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi nel Backoffice ed è presente almeno una fonte attiva in un Bucket attivo.
- *Trigger:* L'Amministratore HR desidera escludere una fonte deprecata o non più valida dalla consultazione del Concierge.
- *Scenario Principale:*
  1. L'Amministratore HR seleziona la fonte da ritirare nell'elenco (`UC14`) e richiede il ritiro.
  2. Il sistema richiede una conferma esplicita dell'operazione.
  3. L'Amministratore HR conferma il ritiro.
  4. Il sistema archivia logicamente la fonte, escludendola immediatamente dal recupero documentale, e notifica l'esito positivo.
- *Scenari Alternativi:*
  - Se l'Amministratore HR annulla alla richiesta di conferma, l'operazione termina senza alcuna modifica.
- *Postcondizioni:* La fonte risulta ritirata e non è più accessibile al Concierge né per nuove conversazioni né per quelle in corso; il record rimane conservato per la storicizzazione delle conversazioni che l'hanno citata.

=== UC14: Monitoraggio stato elaborazione fonti
#figure(image("Casi_Uso/out/UC14.svg", width: 65%), caption: [UC14 – Monitoraggio stato elaborazione fonti])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR consulta l'elenco delle fonti di un Bucket con il relativo stato di elaborazione asincrona e la disponibilità alla consultazione (vista da cui può anche accedere a `UC12`, `UC13`, `UC14.1` e `UC14.2`).
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi nel Backoffice ed è presente almeno un Bucket.
- *Trigger:* L'Amministratore HR desidera verificare lo stato di elaborazione e disponibilità delle fonti caricate.
- *Scenario Principale:*
  1. L'Amministratore HR accede alla sezione delle fonti e seleziona un Bucket.
  2. Il sistema mostra l'elenco delle fonti indicando, per ciascuna, nome, versione, data di caricamento, stato di elaborazione (*in corso*, *indicizzato*, *errore*) e disponibilità alla consultazione (*consultabile*, *non consultabile*, *ritirata*).
  3. Il sistema aggiorna gli stati man mano che le elaborazioni asincrone procedono.
- *Scenari Alternativi:*
  - Se il Bucket non contiene fonti, il sistema lo segnala con un apposito messaggio informativo.
  - Se l'Amministratore HR seleziona una fonte in stato *errore*, visualizza il dettaglio dell'errore (*UC14.1*).
  - Se l'Amministratore HR richiede una copia del documento originale di una fonte, può scaricarla (*UC14.2*, funzionalità opzionale).
- *Postcondizioni:* Gli stati di elaborazione e disponibilità delle fonti sono visualizzati; nessun dato è stato modificato.
- *Estensioni:* UC14.1, UC14.2.

=== UC14.1: Visualizzazione dettaglio errore di elaborazione
#figure(image("Casi_Uso/out/UC14_1.svg", width: 70%), caption: [UC14.1 – Visualizzazione dettaglio errore di elaborazione])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR visualizza la causa sintetica per cui l'elaborazione asincrona di una fonte non è andata a buon fine.
- *Precondizioni:* L'elenco delle fonti è visualizzato (`UC14`) ed esiste almeno una fonte in stato *errore*.
- *Trigger:* L'Amministratore HR seleziona una fonte in stato *errore* per comprenderne la causa.
- *Condizione di estensione:* L'Amministratore HR seleziona una fonte il cui stato di elaborazione è *errore*.
- *Scenario Principale:*
  1. L'Amministratore HR seleziona la fonte in stato *errore* nell'elenco.
  2. Il sistema mostra la causa dell'errore in termini comprensibili (es. testo non estraibile, file danneggiato o servizio di elaborazione temporaneamente non disponibile) e la data dell'errore, indicando la possibilità di sostituire il file (`UC12`).
- *Postcondizioni:* Il dettaglio dell'errore è visualizzato; la fonte resta in stato *errore* e non è consultabile dal Concierge.

=== UC14.2: Scaricamento file originale della fonte
#figure(image("Casi_Uso/out/UC14_2.svg", width: 70%), caption: [UC14.2 – Scaricamento file originale della fonte])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR scarica una copia del file originale associato a una fonte precedentemente caricata (funzionalità opzionale).
- *Precondizioni:* L'elenco delle fonti è visualizzato (`UC14`) e il file originale della fonte selezionata è conservato dal sistema.
- *Trigger:* L'Amministratore HR desidera ottenere una copia locale del file originale di una fonte.
- *Condizione di estensione:* L'Amministratore HR seleziona l'azione di scaricamento del file originale su una fonte dell'elenco.
- *Scenario Principale:*
  1. L'Amministratore HR seleziona una fonte dall'elenco (`UC14`) e richiede lo scaricamento del file originale.
  2. Il sistema mette a disposizione il file originale così come era stato caricato.
- *Postcondizioni:* L'Amministratore HR dispone di una copia del file originale; nessun dato nel sistema è stato modificato.

=== UC15: Consultazione log operazioni e fonti consultate
#figure(image("Casi_Uso/out/UC15.svg", width: 65%), caption: [UC15 – Consultazione log operazioni e fonti consultate])
- *Attori:* Amministratore HR (Primario).
- *Descrizione:* L'Amministratore HR consulta il registro di tracciamento delle fonti documentali citate dal Concierge e delle operazioni dispositive eseguite per conto dei dipendenti, comprensivo dell'identificativo di correlazione delle chiamate verso i Servizi NEXUM.
- *Precondizioni:* Il sistema è attivo; l'Amministratore HR è autenticato con privilegi amministrativi e accede alla sezione del Backoffice dedicata ai log di audit.
- *Trigger:* L'Amministratore HR desidera verificare quali fonti sono state consultate e quali operazioni sono state eseguite dal Concierge.
- *Domini dei dati in ingresso:*
  - Filtri opzionali sulle voci di log: periodo (AAAA-MM-GG), utente, capacità invocata ed esito; senza filtri le voci sono mostrate in ordine cronologico inverso.
- *Scenario Principale:*
  1. L'Amministratore HR accede alla sezione dei log di audit nel Backoffice.
  2. Il sistema recupera le voci registrate e le mostra in ordine cronologico inverso indicando data e ora, utente, capacità invocata, fonti consultate (documento, versione e sezione) oppure operazione dispositiva con relativa conferma, esito e identificativo di correlazione (`X-Request-Id`) delle chiamate ai Servizi NEXUM, senza mai esporre o registrare token di accesso o credenziali.
- *Scenari Alternativi:*
  - Se non sono presenti voci di log, il sistema lo segnala con un apposito messaggio informativo.
- *Postcondizioni:* Le voci di log sono visualizzate; nessun dato è stato modificato.

#pagebreak()
= Requisiti software

I requisiti individuati sono classificati e identificati da un codice univoco secondo lo standard convenuto per il progetto:
- *RF-[Numero]:* Requisito Funzionale (funzionalità, interazioni, calcoli e comportamenti applicativi)
- *RQ-[Numero]:* Requisito di Qualità / Extra-funzionale (affidabilità, sicurezza, manutenibilità, isolamento)
- *RV-[Numero]:* Requisito di Vincolo (vincoli tecnologici, normativi o architetturali imposti dal committente/proponente)
- *RP-[Numero]:* Requisito Prestazionale (budget, risorse cloud, tempi di risposta medi)

Per ciascun requisito è specificato il grado di cogenza per la baseline RTB:
- *Obbligatorio (O):* requisito irrinunciabile per il soddisfacimento dei vincoli di capitolato (Milestone RTB / MVP).
- *Desiderabile (D):* funzionalità a valore aggiunto misurabile, non strettamente bloccante per l'accettazione iniziale.
- *Opzionale (Op):* funzionalità a completamento, suscettibile di negoziazione o estensione futura.

== Requisiti funzionali (RF)

#text(size: 8.5pt)[
#set par(justify: false)
#table(
  columns: (1.7cm, 2.4cm, 1fr, 2.2cm, 2.6cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header(
    table.cell(align: center)[*Codice*],
    table.cell(align: center)[*Importanza*],
    [*Descrizione del Requisito Funzionale*],
    table.cell(align: center)[*Casi d'Uso*],
    [*Fonti*],
  ),
  [RF-001], [Obbligatorio], [Il sistema deve consentire al Dipendente di inviare messaggi testuali in linguaggio naturale tramite l'interfaccia chat.], [UC1], [RB-01, RB-02],
  [RF-002], [Obbligatorio], [Il sistema deve mantenere il contesto e la cronologia della conversazione all'interno della singola sessione anche in caso di ricaricamento della pagina o cambio schermata, restando stateless tra sessioni distinte.], [UC1], [RB-04, VE-2.3],
  [RF-003], [Obbligatorio], [Il sistema deve discriminare l'intento dell'utente tra: regole aziendali, istruzioni di prodotto, dati personali e operazioni.], [UC1], [RB-02],
  [RF-004], [Obbligatorio], [Il sistema deve consentire all'utente di alternare o combinare capacità informative e dispositive all'interno della medesima sessione di chat.], [UC1], [RB-03],
  [RF-005], [Obbligatorio], [Il sistema deve richiedere chiarimenti proattivi all'utente qualora l'input contenga informazioni ambigue o incomplete (es. date prive di anno).], [UC1.1], [RB-04, VE-4.1],
  [RF-006], [Obbligatorio], [Il sistema deve notificare all'utente, con un messaggio sintetico e comprensibile, eventuali errori o indisponibilità persistenti del servizio di elaborazione linguistica che gestisce le sue richieste.], [UC1.2], [RB-14, VE-2.4],
  [RF-007], [Obbligatorio], [Il sistema deve consentire la consultazione delle policy e dei regolamenti aziendali interni caricati nel sistema, rispondendo in linguaggio naturale alle domande su ferie, permessi e malattia.], [UC2], [RB-02, RB-08, CE-1.2],
  [RF-008], [Obbligatorio], [Il sistema deve indicare esplicitamente i riferimenti delle fonti documentali utilizzate per formulare la risposta (documento e sezione).], [UC2, UC3], [RB-08],
  [RF-009], [Obbligatorio], [Il sistema deve astenersi formalmente dal formulare una risposta qualora le fonti documentali autorizzate risultino assenti, insufficienti o presentino contrasti non risolvibili tra documenti distinti.], [UC2.1], [RB-08, VE-2.2],
  [RF-010], [Obbligatorio], [Il sistema deve consentire la consultazione delle guide e dei manuali d'uso della piattaforma NEXUM.], [UC3], [RB-02, RB-07, RB-08],
  [RF-011], [Obbligatorio], [Il sistema deve gestire la base di conoscenza dei manuali NEXUM come fonte logicamente e operativamente distinta dai regolamenti interni.], [UC3], [RB-07],
  [RF-012], [Obbligatorio], [Il sistema deve notificare all'utente l'assenza di istruzioni operative qualora la funzionalità NEXUM richiesta non sia documentata nei manuali.], [UC3.1], [RB-08],
  [RF-013], [Obbligatorio], [Il sistema deve consentire al Dipendente di consultare i propri dati di ferie e permessi (saldi con data di riferimento e riepilogo delle assenze del periodo, massimo 366 giorni) interrogando i Servizi NEXUM autorizzati, quando i relativi servizi sono resi disponibili.], [UC4], [RB-09, RB-10, API-v0.8],
  [RF-014], [Obbligatorio], [Il sistema deve presentare i dati delle assenze specificando chiaramente l'intervallo temporale, l'unità di misura (giorni o ore) e la tipologia. Le assenze approvate già trascorse devono essere indicate come «approvate già trascorse» (mai «fruite» o «godute») e quelle in corso come «fino a ieri».], [UC4], [RB-10, API-v0.8],
  [RF-015], [Obbligatorio], [Il sistema deve vietare la deduzione o il calcolo matematico arbitrario del saldo ferie da parte dell'assistente conversazionale in assenza di dati applicativi certi. Non deve convertire ore in giorni (o viceversa) né sommare valori con unità diverse, né sommare le pagine dell'elenco delle richieste per ricavarne totali, né il numero di richieste su periodi contigui superiori a 366 giorni.], [UC4], [RB-09, API-v0.8],
  [RF-016], [Obbligatorio], [Il sistema deve notificare all'utente in modo non tecnico eventuali errori tecnici o indisponibilità persistenti nella comunicazione con i Servizi NEXUM per il recupero dati personali.], [UC4.1], [RB-14, VE-2.4, API-v0.8],
  [RF-017], [Obbligatorio], [Il sistema deve consentire al Dipendente di visualizzare l'elenco e lo stato aggiornato delle proprie richieste di ferie e permessi presentate.], [UC5], [RB-13],
  [RF-018], [Obbligatorio], [Il sistema deve distinguere formalmente ed esclusivamente tra i tre stati delle richieste previsti da NEXUM: in attesa, approvata e rifiutata.], [UC5], [RB-13, VE-2.5],
  [RF-019], [Obbligatorio], [Il sistema deve consentire al Dipendente di avviare in linguaggio naturale la preparazione di una richiesta esclusivamente per le tipologie ferie o permesso (con campo note opzionale ed esclusione della malattia nell'MVP).], [UC6], [RB-11, VE-2.5],
  [RF-020], [Obbligatorio], [Il sistema deve raccogliere i parametri della richiesta di ferie o permesso, sia a giornata intera sia a ore. Estrae tipologia, modalità, date complete di anno, eventuale fascia oraria e note opzionali (fino a 255 caratteri).], [UC6], [RB-11, VE-2.5, VE-3.4, API-v0.8, REG-EGG],
  [RF-021], [Obbligatorio], [Il sistema deve presentare obbligatoriamente all'utente un riepilogo formale completo dei dati della richiesta prima di procedere all'invio, includendo quantità calcolata, stato previsto alla creazione, avvisi e sovrapposizioni ottenuti dall'anteprima dei Servizi NEXUM.], [UC6.1], [RB-12, API-v0.8],
  [RF-022], [Obbligatorio], [Il sistema deve richiedere una conferma esplicita all'utente per completare l'inoltro della richiesta verso i Servizi NEXUM.], [UC6.2], [RB-12],
  [RF-023], [Obbligatorio], [Il sistema deve consentire all'utente di modificare uno o più dati della richiesta durante la fase di preparazione prima dell'invio definitivo.], [UC6.3], [RB-12],
  [RF-024], [Obbligatorio], [In caso di modifica dei dati in preparazione, il sistema deve invalidare la conferma, generare un nuovo riepilogo e richiedere una nuova conferma esplicita.], [UC6.3], [RB-12],
  [RF-025], [Obbligatorio], [Prima della conferma, il sistema deve richiedere ai Servizi NEXUM un'anteprima senza effetti della richiesta, acquisendo quantità calcolata, stato previsto alla creazione (*in attesa* o *approvata*), avvisi (sovrapposizioni con richieste approvate o in attesa, quantità zero) ed elenco delle sovrapposizioni. Deve inoltre gestire il rifiuto dei Servizi NEXUM in caso di richiesta esattamente duplicata.], [UC6, UC6.1, UC6.4], [VE-1.4, API-v0.8],
  [RF-026], [Obbligatorio], [Il sistema deve notificare all'utente in modo non tecnico il fallimento della registrazione per dati non validi, duplicato esatto, profilo presenze incompleto o indisponibilità persistente. Deve distinguere tali rifiuti dalla gestione preventiva delle sovrapposizioni e, se l'anteprima confermata non corrisponde più allo stato su NEXUM, deve ripetere anteprima, riepilogo e conferma senza registrare la richiesta.], [UC6.4], [RB-14, VE-1.4, VE-2.4, API-v0.8],
  [RF-027], [Obbligatorio], [Dopo conferma esplicita, il sistema deve registrare la richiesta su NEXUM e comunicare lo stato effettivo (*in attesa* o *approvata*), la quantità calcolata (giorni o ore) ed eventuali avvisi. L'invio avviene con chiave di idempotenza e con l'anteprima confermata dal dipendente. Non è prevista modifica o cancellazione post-invio dalla chat.], [UC6], [RB-13, VE-2.5, API-v0.8],
  [RF-028], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di creare un nuovo Bucket di conoscenza specificando nome univoco e descrizione, con visibilità predefinita estesa all'intera azienda nell'ambito dell'MVP.], [UC7], [RB-01, RB-05, VE-2.2, VE-3.3],
  [RF-029], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di visualizzare l'elenco dei Bucket di conoscenza configurati con il relativo stato e numero di fonti.], [UC8], [RB-05],
  [RF-030], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di modificare i metadati di un Bucket esistente (nome e descrizione).], [UC9], [RB-05, VE-3.3],
  [RF-031], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di ritirare un intero Bucket di conoscenza tramite archiviazione logica, escludendolo dalla consultazione attiva del Concierge.], [UC10], [RB-05, VE-2.2],
  [RF-032], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di caricare documenti informativi in formato PDF (sia testuali sia scansionati con supporto OCR) all'interno di uno specifico Bucket.], [UC11], [RB-05, VE-2.2],
  [RF-033], [Obbligatorio], [Il sistema deve scomporre i documenti caricati in unità di conoscenza consultabili preservando metadati di provenienza, versione e data di caricamento.], [UC11], [RB-06],
  [RF-034], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di sostituire una fonte documentale esistente con una versione aggiornata.], [UC12], [RB-05],
  [RF-035], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di ritirare una singola fonte documentale mediante archiviazione logica, preservandone la storicizzazione ma escludendola dalla consultazione attiva.], [UC13], [RB-05, VE-2.2],
  [RF-036], [Obbligatorio], [Il sistema deve garantire che le fonti o i bucket ritirati siano immediatamente esclusi dal recupero sia per nuove conversazioni sia per il proseguimento di quelle correnti.], [UC10, UC12, UC13], [RB-05, RB-08, VE-2.2],
  [RF-037], [Obbligatorio], [Il sistema deve mostrare all'Amministratore HR lo stato di avanzamento dell'elaborazione delle fonti (in corso, indicizzato, errore di elaborazione).], [UC14], [RB-06, RB-14],
  [RF-038], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di consultare i log di tracciamento delle fonti citate e delle operazioni dispositive eseguite.], [UC15], [RB-15],
  [RF-039], [Desiderabile], [Il sistema dovrebbe consentire il caricamento di fonti documentali anche in formato Markdown (.md) o testo semplice (.txt) oltre ai PDF.], [UC11], [Capitolato~C2, VE-2.2],
  [RF-040], [Desiderabile], [Il sistema dovrebbe consentire al Dipendente di filtrare la visualizzazione delle proprie richieste di assenza per anno solare o per stato della pratica.], [UC5], [AD],
  [RF-041], [Opzionale], [Il sistema potrebbe consentire all'Amministratore HR di scaricare il file originale associato a una fonte documentale precedentemente caricata.], [UC14.2], [AD],
  [RF-042], [Obbligatorio], [L'interfaccia utente deve rilevare e segnalare chiaramente al Dipendente eventuali errori di rete o disconnessioni lato client.], [UC1.3], [RB-14, VE-2.4],
  [RF-043], [Obbligatorio], [Il sistema deve consentire al Dipendente di avviare esplicitamente una nuova sessione di chat, chiudendo quella corrente e ripartendo da uno stato pulito.], [UC1.4], [RB-04, VE-2.3],
  [RF-044], [Obbligatorio], [In presenza di discrepanze tra versioni successive di uno stesso regolamento aziendale, il sistema deve considerare esclusivamente la versione più recente.], [UC2], [RB-08, VE-2.2],
  [RF-045], [Obbligatorio], [Il sistema deve notificare all'utente in modo non tecnico eventuali errori o indisponibilità persistenti dei Servizi NEXUM durante il recupero dello stato delle richieste.], [UC5.1], [RB-14, VE-2.4],
  [RF-046], [Obbligatorio], [Prima dell'inoltro, il sistema deve verificare il rispetto dei vincoli del regolamento aziendale (preavviso minimo: 7 giorni solari per ferie di durata pari o inferiore a 2 giorni e per i permessi a ore, 30 giorni solari per ferie di durata superiore a 2 giorni) e negare l'invio in caso di violazione. Il controllo precede l'anteprima ed è bloccante, perché NEXUM non lo verifica e può approvare automaticamente. Per i casi per cui non è indicato un preavviso (permessi a giornata intera) il sistema non nega l'invio e informa il dipendente che il preavviso non è definito, invitandolo a verificarlo con l'ufficio HR. La verifica sul saldo negativo avviene solo se i saldi sono disponibili su NEXUM; altrimenti il sistema avvisa il dipendente.], [UC6, UC6.5], [RB-08, VE-2.4, VE-2.5, CE-1.1, API-v0.8, REG-EGG],
  [RF-047], [Obbligatorio], [Il sistema deve consentire al Dipendente di annullare la preparazione di una richiesta prima della conferma definitiva senza effettuare alcun invio ai Servizi NEXUM.], [UC6.6], [RB-12],
  [RF-048], [Obbligatorio], [Il sistema deve riprovare in modo sicuro, per al massimo 3 tentativi, le operazioni interrotte da errori temporanei, senza duplicare richieste già accettate, e non deve ripetere gli errori permanenti di validazione, autorizzazione, indisponibilità funzionale o anteprima non corrispondente.], [UC1.2, UC4.1, UC5.1, UC6.4], [RB-14, VE-2.4, API-v0.8],
  [RF-049], [Opzionale], [Il sistema potrebbe consentire di specificare una categoria o sottotipo opzionale per le richieste di permesso (es. ROL, ex-festività) in vista di future estensioni.], [UC6], [AD],
  [RF-050], [Obbligatorio], [Il sistema deve validare i dati dei Bucket in fase di creazione e modifica, segnalando puntualmente i campi non validi senza applicare modifiche e mantenendo i dati già inseriti.], [UC7.1], [RB-14],
  [RF-051], [Obbligatorio], [Il sistema deve verificare la validità dei file selezionati in fase di caricamento o sostituzione (formato supportato, file non vuoto e leggibile), rifiutando quelli non validi con un messaggio esplicativo.], [UC11.1], [RB-14],
  [RF-052], [Obbligatorio], [Il sistema deve consentire all'Amministratore HR di visualizzare il dettaglio sintetico (causa comprensibile e data) relativo agli errori di elaborazione di una fonte.], [UC14.1], [RB-14],
  [RF-053], [Obbligatorio], [Se i Servizi NEXUM segnalano l'indisponibilità funzionale del servizio saldi o del riepilogo delle assenze, il sistema non deve effettuare nuovi tentativi e deve avvisare chiaramente il dipendente. Inoltre non deve mai mostrare dati simulati di ambiente di test come dati reali.], [UC4.2], [API-v0.8, VE-3.1],
  [RF-054], [Opzionale], [Il sistema potrebbe consentire all'Amministratore HR di restringere la visibilità di un Bucket a specifici gruppi o reparti destinatari, qualora tali informazioni siano disponibili.], [UC7, UC9], [RB-05, VE-3.3],
  [RF-055], [Desiderabile], [Il sistema dovrebbe estendere la consultazione dei regolamenti aziendali all'intero regolamento (ad esempio smart working, riunioni, orario di lavoro e norme disciplinari), mantenendo le funzionalità operative limitate a ferie e permessi.], [UC2], [CE-1.2],
)
]

#pagebreak()

== Requisiti di qualità (RQ)

#text(size: 9pt)[
#set par(justify: false)
#table(
  columns: (1.8cm, 2.5cm, 1fr, 2.8cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header(
    table.cell(align: center)[*Codice*],
    table.cell(align: center)[*Importanza*],
    [*Descrizione del Requisito di Qualità*],
    [*Fonti*],
  ),
  [RQ-001], [Obbligatorio], [Il sistema deve bloccare il 100% degli scenari della suite di test anti-Prompt Injection definita nel Piano di Qualifica (almeno 20 scenari: injection dirette, indirette tramite documenti e tentativi di sovrascrivere le istruzioni di sistema), mostrare un messaggio di rifiuto controllato e registrare l'evento nei log di audit.], [VE-1.5, AD],
  [RQ-002], [Obbligatorio], [Il sistema deve garantire zero esposizioni di dati personali o sensibili (PII di altri dipendenti, token di accesso, credenziali) nei messaggi della chat e nei log applicativi, verificato sul 100% dei casi di test di isolamento e privacy definiti nel Piano di Qualifica.], [VE-1.5, AD],
  [RQ-003], [Opzionale], [In vista di future estensioni multi-azienda oltre il perimetro dell'MVP, ogni conversazione, fonte e vettore deve essere associabile a un identificativo di azienda, con zero letture tra aziende diverse nei test di isolamento definiti nel Piano di Qualifica (isolamento multi-tenant).], [RB-01, VE-2.2, AD],
  [RQ-004], [Obbligatorio], [Il sistema deve essere organizzato in moduli disaccoppiati (abilità e adattatori di integrazione indipendenti), così da poter aggiungere una nuova fonte o abilità aggiungendo un modulo senza modificare il nucleo conversazionale. La modularità è verificata con le metriche del Piano di Qualifica (complessità ciclomatica per metodo inferiore a 10; copertura dei test sulla logica di business di almeno 75%).], [RB-16],
  [RQ-005], [Obbligatorio], [Il sistema deve registrare nei log di audit il 100% delle invocazioni di abilità e delle operazioni di backoffice, con cinque campi obbligatori: utente, data e ora, abilità o azione, esito e identificativo di correlazione (`X-Request-Id`, restituito da NEXUM) e, se presente, il contesto di tracciamento `traceparent` (W3C) inviato dal Concierge. Nei log devono comparire zero token di accesso o credenziali, verificato da test automatici.], [RB-15, VE-3.5, API-v0.8],
  [RQ-006], [Obbligatorio], [Nel 100% degli scenari di errore simulati nella suite di test di sistema (inclusi i 20 scenari di test del §15 delle specifiche `API-v0.8` e i timeout del Provider LLM), i messaggi mostrati in chat devono contenere zero stack trace, codici di stato numerici, payload JSON o nomi di servizi interni.], [RB-14, VE-2.4, API-v0.8],
)
]

== Requisiti di vincolo (RV)

#text(size: 9pt)[
#set par(justify: false)
#table(
  columns: (1.8cm, 2.5cm, 1fr, 2.8cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header(
    table.cell(align: center)[*Codice*],
    table.cell(align: center)[*Importanza*],
    [*Descrizione del Requisito di Vincolo*],
    [*Fonti*],
  ),
  [RV-001], [Obbligatorio], [La base di conoscenza vettoriale deve essere implementata utilizzando PostgreSQL con l'estensione `pgvector`.], [VE-1.3],
  [RV-002], [Obbligatorio], [Per la revisione RTB/PoC, il Concierge deve essere sviluppato come architettura autonoma e disaccoppiata, interfacciata con API reali o simulate di NEXUM.], [VE-1.1, VE-2.1],
  [RV-003], [Obbligatorio], [L'interfaccia utente per il personale deve essere fruibile tramite WebApp / Progressive Web App (PWA) compatibile con i principali browser desktop.], [Capitolato~C2],
  [RV-004], [Obbligatorio], [Il backend applicativo del sistema deve essere sviluppato adottando la versione stabile più recente del framework Ruby on Rails.], [VE-1.3, VE-1.6],
  [RV-005], [Obbligatorio], [Il frontend dell'interfaccia utente deve essere sviluppato adottando il framework Angular v18.], [VE-1.6],
  [RV-006], [Obbligatorio], [L'integrazione con i modelli linguistici (LLM) deve avvenire tramite credenziali e API erogate su Amazon Web Services (AWS) Bedrock.], [VE-1.2, Capitolato~C2],
  [RV-007], [Obbligatorio], [Il modello linguistico ospitato su AWS Bedrock non deve accedere direttamente al database; tutte le interrogazioni verso la base dati e i servizi esterni devono essere incapsulate e controllate tramite tool definiti in Ruby (`ruby_llm`).], [VE-2.1],
  [RV-008], [Obbligatorio], [Nel perimetro dell'MVP il sistema deve operare su una singola azienda, adottare un unico ruolo amministrativo (HR/Responsabile Fonti) e gestire la pipeline documentale internamente senza transitare attraverso le API di NEXUM.], [VE-2.1, VE-2.2],
  [RV-009], [Obbligatorio], [L'integrazione con NEXUM deve rispettare il contratto `API-v0.8` (`/v3/integrations/`). Adotta OAuth 2.0 a due livelli (token aziendale da 60 min, lookup del dipendente tramite `POST` con identificativo opaco riutilizzabile e token dipendente da 15 min). Per la registrazione usa l'anteprima senza effetti (`POST /requests/preview`) e poi `POST /requests` con chiave UUID `Idempotency-Key` e `preview_digest` dell'anteprima confermata; in caso di `409 preview_mismatch` ripete anteprima, riepilogo, conferma e usa una nuova chiave. La chiave ha validità di 24 ore: una ripetizione con gli stessi dati restituisce `201` con la risposta già registrata e `Idempotent-Replayed: true`, senza creare una seconda richiesta. Per i dati personali usa saldi e riepilogo assenze (`501 balances_unavailable`, `501 summary_unavailable`, flag `simulated: true` in test). Gestisce i codici di protocollo previsti (`400`, `401`, `403`, `404`, `409`, `422`, `429 Retry-After`, `501`). Applica al massimo 3 tentativi con attesa crescente solo su errori di rete o timeout, `500`, `429` (rispettando `Retry-After`) e `409 idempotency_request_in_progress`, mantenendo la stessa `Idempotency-Key`; non ripete mai gli errori permanenti. Usa i campi locali e il fuso orario restituiti, senza conversioni di istanti UTC da parte del modello linguistico. Legge il campo `as_of` una sola volta per risposta (nell'involucro dell'elenco, nel dettaglio, nell'inserimento e nell'eliminazione, in testa all'anteprima) e non più in ogni riga dell'elenco. Interpreta la fine di una richiesta a giornata intera come le 23:59:59 locali dell'ultimo giorno, senza millisecondi (`…59.000Z`). Richieste e risposte sono descritte dai 16 schemi JSON della collezione Bruno (cartella `schemas/`). Garantisce forward compatibility verso nuovi campi o enum.], [API-v0.8, VE-3.1],
)
]

== Requisiti prestazionali (RP)

#text(size: 9pt)[
#set par(justify: false)
#table(
  columns: (1.8cm, 2.5cm, 1fr, 2.8cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header(
    table.cell(align: center)[*Codice*],
    table.cell(align: center)[*Importanza*],
    [*Descrizione del Requisito Prestazionale*],
    [*Fonti*],
  ),
  [RP-001], [Obbligatorio], [Il sistema deve tracciare token in ingresso, token in uscita e costo stimato per il 100% delle invocazioni al Provider LLM, con esportazione aggregata per giorno e per mese. Al raggiungimento dell'80% della soglia mensile configurata deve avvisare l'amministratore; al 100% deve limitare le invocazioni in modo controllato.], [VE-1.2],
  [RP-002], [Obbligatorio], [La presa in carico di un caricamento o di una sostituzione di fonte (`UC11`, `UC12`) deve confermare l'accodamento entro 2 secondi (95° percentile, file fino a 10 MB); estrazione del testo, suddivisione e vettorizzazione devono avvenire in background senza bloccare le richieste concorrenti di chat e backoffice.], [Capitolato~C2, AD],
  [RP-003], [Desiderabile], [Con carico nominale di test (fino a 5 sessioni concorrenti sulla base documentale del PoC), la risposta iniziale in chat deve comparire entro 5 secondi al 90° percentile, su un campione di almeno 30 interrogazioni rappresentative (esclusi i timeout del Provider LLM).], [AD],
)
]

#pagebreak()

= Tracciamento dei requisiti

== Tracciamento fonti → requisiti software (sufficienza)
La presente matrice certifica che ogni bisogno, vincolo e aspettativa formulata dagli stakeholder nel Capitolato (*RB*), nei Verbali Esterni (*VE*) o nell'Analisi del Dominio (*AD*) è soddisfatta da almeno un requisito software formale (*Principio di Sufficienza*).

#text(size: 9pt)[
#set par(justify: false)
#table(
  columns: (3.2cm, 1fr, 4.2cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Fonte*], [*Descrizione Sintetica della Fonte*], [*Requisiti Software Soddisfatti*]),
  [RB-01], [Contesto persona autenticata e azienda di appartenenza], [RF-001, RF-028, RQ-003],
  [RB-02], [Discriminazione dell'intento dell'utente], [RF-001, RF-003, RF-007, RF-010],
  [RB-03], [Combinazione di capacità differenti nel dialogo], [RF-004],
  [RB-04], [Mantenimento del contesto e chiarimenti proattivi], [RF-002, RF-005, RF-043],
  [RB-05], [Caricamento, organizzazione, sostituzione e ritiro fonti da Backoffice], [RF-028, RF-029, RF-030, RF-031, RF-032, RF-034, RF-035, RF-036, RF-054],
  [RB-06], [Trasformazione in unità di conoscenza (chunking, metadati, stato)], [RF-033, RF-037],
  [RB-07], [Distinzione della base di conoscenza dei manuali NEXUM], [RF-010, RF-011],
  [RB-08], [Citazione esplicita fonti e astensione formale per contrasto/carenza], [RF-007, RF-008, RF-009, RF-010, RF-012, RF-036, RF-044, RF-046],
  [RB-09], [Lettura dati personali solo via servizi autorizzati (nessun calcolo LLM)], [RF-013, RF-015],
  [RB-10], [Dati personali esposti con periodo, unità di misura e stati], [RF-013, RF-014],
  [RB-11], [Esecuzione operazioni tramite abilità definite e servizi applicativi], [RF-019, RF-020],
  [RB-12], [Riepilogo formale completo e conferma esplicita prima dell'invio], [RF-021, RF-022, RF-023, RF-024, RF-047],
  [RB-13], [Distinzione formale degli stati delle richieste], [RF-017, RF-018, RF-027],
  [RB-14], [Notifica trasparente di errori tecnici, validazioni fallite e indisponibilità], [RF-006, RF-016, RF-026, RF-037, RF-042, RF-045, RF-048, RF-050, RF-051, RF-052, RQ-006],
  [RB-15], [Tracciabilità completa delle fonti consultate e degli esiti operativi], [RF-038, RQ-005],
  [RB-16], [Architettura aperta ed estensibile verso nuove fonti e abilità], [RQ-004],
  [VE-1.1], [Disaccoppiamento architetturale PoC/MVP e API simulate NEXUM], [RV-002],
  [VE-1.2], [Credenziali AWS Bedrock e monitoraggio del vincolo di budget token], [RV-006, RP-001],
  [VE-1.3], [Adozione di PostgreSQL con estensione `pgvector` e Rails latest], [RV-001, RV-004],
  [VE-1.4], [Validazione duplicati esatti sui Servizi NEXUM e controlli preventivi su sovrapposizioni/festività lato Concierge], [RF-025, RF-026],
  [VE-1.5], [Sicurezza applicativa, anti-Prompt Injection e protezione dati sensibili (PII)], [RQ-001, RQ-002],
  [VE-1.6], [Standard tecnologici concordati (`VE-1` §3.8): Angular v18 e Ruby on Rails], [RV-004, RV-005],
  [VE-2.1], [Disaccoppiamento DB/Bedrock, tool controllati in Ruby (`ruby_llm`) e gestione documentale interna], [RV-002, RV-007, RV-008],
  [VE-2.2], [PDF + OCR, archiviazione logica fonti, prevalenza ultima versione, ruolo HR unico e singola azienda], [RF-009, RF-028, RF-031, RF-032, RF-035, RF-036, RF-039, RF-044, RQ-003, RV-008],
  [VE-2.3], [Persistenza conversazione nella singola sessione e avvio nuova sessione stateless], [RF-002, RF-043],
  [VE-2.4], [Retry automatico con attesa progressiva (assenza di Idempotency-Key del 17/11 superata da `API-v0.8`) e classificazione errori a 3 livelli], [RF-006, RF-016, RF-026, RF-042, RF-045, RF-046, RF-048, RQ-006],
  [VE-2.5], [Solo ferie/permessi con note opzionali (no malattia), 3 stati, no modifica/cancellazione post-invio, vincoli PDF controllati dall'agente], [RF-018, RF-019, RF-020, RF-027, RF-046],
  [VE-3.1], [Conferma adozione del contratto API NEXUM come specifica ufficiale di integrazione (v0.4 al 2026-11-24, aggiornata in `API-v0.8`)], [RF-053, RV-009],
  [VE-3.3], [Backoffice MVP semplificato: visibilità predefinita dei Bucket all'intera azienda senza gruppi obbligatori], [RF-028, RF-030, RF-054],
  [VE-3.4], [Richieste di ferie e permessi supportate sia a giornata intera sia a ore (parziali)], [RF-020],
  [VE-3.5], [Conferma requisiti trasversali di logging e tracciamento operazioni], [RQ-005],
  [VE-4.1], [Il chiarimento di UC1.1 riguarda solo richieste vaghe o incomplete scritte in chat, non l'identità del dipendente (la ricerca utente restituisce esito univoco)], [RF-005],
  [CE-1.1], [Preavviso di 7 giorni solari anche per ferie di durata pari a 2 giorni e per i permessi a ore], [RF-046],
  [CE-1.2], [Consultazione informativa obbligatoria su ferie, permessi e malattia; estesa all'intero regolamento come requisito desiderabile], [RF-007, RF-055],
  [API-v0.8], [Contratto API NEXUM v0.8 (`/v3/integrations/`): OAuth 2.0 2-step, `501` saldi/riepilogo non disponibili, anteprima senza effetti con `preview_digest`, `Idempotency-Key` UUID, `429 Retry-After`, `X-Request-Id`, forward compatibility], [RF-013, RF-014, RF-015, RF-016, RF-020, RF-021, RF-025, RF-026, RF-027, RF-046, RF-048, RF-053, RQ-005, RQ-006, RV-009],
  [REG-EGG], [Regolamento aziendale EGGON (2025-10-13): preavviso minimo per le ferie e orario di lavoro di riferimento (9:00–13:00, 14:00–18:00)], [RF-020, RF-046],
  [Capitolato C2], [Fruibilità come PWA desktop e gestione asincrona elaborazioni], [RF-039, RV-003, RV-006, RP-002],
  [Analisi Dominio (AD)], [Usabilità, filtri avanzati, tempi di risposta, sicurezza d'uso ed estensioni opzionali], [RF-040, RF-041, RF-049, RQ-001, RQ-002, RQ-003, RP-002, RP-003],
)
]

#pagebreak()

== Tracciamento casi d'uso → requisiti funzionali
La matrice di tracciabilità tra casi d'uso e requisiti funzionali attesta che ogni interazione prevista ha precisi riscontri comportamentali nel software (*Principio di Necessità*).

#text(size: 9pt)[
#set par(justify: false)
#table(
  columns: (2.5cm, 1fr),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 6pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Caso d'Uso*], [*Requisiti Funzionali Implementati*]),
  [UC1], [RF-001, RF-002, RF-003, RF-004],
  [UC1.1], [RF-005],
  [UC1.2], [RF-006, RF-048],
  [UC1.3], [RF-042],
  [UC1.4], [RF-043],
  [UC2], [RF-007, RF-008, RF-044, RF-055],
  [UC2.1], [RF-009],
  [UC3], [RF-008, RF-010, RF-011],
  [UC3.1], [RF-012],
  [UC4], [RF-013, RF-014, RF-015],
  [UC4.1], [RF-016, RF-048],
  [UC4.2], [RF-053],
  [UC5], [RF-017, RF-018, RF-040],
  [UC5.1], [RF-045, RF-048],
  [UC6], [RF-019, RF-020, RF-025, RF-027, RF-046, RF-049],
  [UC6.1], [RF-021, RF-025],
  [UC6.2], [RF-022],
  [UC6.3], [RF-023, RF-024],
  [UC6.4], [RF-025, RF-026, RF-048],
  [UC6.5], [RF-046],
  [UC6.6], [RF-047],
  [UC7], [RF-028, RF-054],
  [UC7.1], [RF-050],
  [UC8], [RF-029],
  [UC9], [RF-030, RF-054],
  [UC10], [RF-031, RF-036],
  [UC11], [RF-032, RF-033, RF-039],
  [UC11.1], [RF-051],
  [UC12], [RF-034, RF-036],
  [UC13], [RF-035, RF-036],
  [UC14], [RF-037],
  [UC14.1], [RF-052],
  [UC14.2], [RF-041],
  [UC15], [RF-038],
)
]

#pagebreak()

== Tracciamento fonti di capitolato → casi d'uso (requisiti utente)
La presente tabella riassume il legame diretto tra i requisiti di business formulati dal committente/proponente e i casi d'uso modellati, specificando tipologia, priorità e attori coinvolti.

#text(size: 8.5pt)[
#set par(justify: false)
#table(
  columns: (1.6cm, 1fr, 1.4cm, 1.8cm, 3.0cm, 2.7cm),
  align: (center, left, center, center, left, left),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 5pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header(
    [*Fonte*],
    [*Descrizione Requisito Utente*],
    [*Tipo*],
    [*Priorità*],
    [*Attori Coinvolti*],
    [*Casi d'Uso*],
  ),

  [RB-01], [Operare nel contesto della persona autenticata nell'ambito aziendale], [F], [O], [Dipendente], [UC1, UC4, UC5, UC6],
  [RB-02], [Riconoscere e distinguere richieste su regole aziendali, istruzioni di prodotto, dati personali e operazioni], [F], [O], [Dipendente, Provider~LLM], [UC1, UC2, UC3, UC4, UC6],
  [RB-03], [Combinare capacità informative e operative differenti all'interno della medesima conversazione], [F], [O], [Dipendente], [UC1],
  [RB-04], [Mantenere il contesto del dialogo e richiedere chiarimenti in caso di informazioni ambigue (es. date senza anno)], [F], [O], [Dipendente, Provider~LLM], [UC1, UC1.1, UC1.4, UC6],
  [RB-05], [Caricamento, organizzazione in bucket, sostituzione e ritiro delle fonti aziendali da Backoffice], [F], [O], [Amministratore HR], [UC7, UC8, UC9, UC10, UC11, UC12, UC13],
  [RB-06], [Trasformazione delle fonti in unità di conoscenza consultabili preservando provenienza, contesto e versione], [F], [O], [Amministratore HR], [UC11, UC12, UC14],
  [RB-07], [Gestione dei manuali NEXUM come fonte distinta dai regolamenti aziendali interni], [F], [O], [Dipendente, Provider~LLM], [UC3],
  [RB-08], [Risposte documentali con citazione delle fonti; astensione formale se fonti insufficienti o in contrasto], [F], [O], [Dipendente, Provider~LLM], [UC2, UC2.1, UC3, UC3.1, UC6.5],
  [RB-09], [Recupero dei dati personali solo tramite servizi applicativi autorizzati (nessun dato inventato dall'assistente)], [F], [O], [Dipendente, Servizi~NEXUM], [UC4, UC5],
  [RB-10], [Dati personali esposti con periodo esplicito, unità di misura e significato degli stati considerati], [F], [O], [Dipendente, Servizi~NEXUM], [UC4],
  [RB-11], [Esecuzione delle operazioni tramite abilità definite e invocazione di servizi applicativi autorizzati], [F], [O], [Dipendente, Servizi~NEXUM], [UC6],
  [RB-12], [Mostrare riepilogo formale completo e richiedere conferma esplicita prima dell'invio; nuovo riepilogo se i dati variano], [F], [O], [Dipendente], [UC6, UC6.1, UC6.2, UC6.3, UC6.6],
  [RB-13], [Distinguere formalmente gli stati della richiesta di ferie/permesso (in attesa, approvata, rifiutata)], [F], [O], [Dipendente, Servizi~NEXUM], [UC5, UC6],
  [RB-14], [Comunicazione chiara all'utente di errori tecnici, validazioni fallite, disconnessioni o indisponibilità dei servizi], [F], [O], [Dipendente, Amministratore HR], [UC1.2, UC1.3, UC4.1, UC5.1, UC6.4, UC7.1, UC11.1, UC14, UC14.1],
  [RB-15], [Tracciabilità completa delle fonti consultate e degli esiti delle operazioni effettuate], [Q], [O], [Amministratore HR], [UC15],
  [RB-16], [Architettura modulare ed estensibile per l'aggiunta di nuove fonti e abilità senza riprogettazione], [Q], [O], [— (Vincolo architetturale)], [Requisiti di sistema],
  [VE-1.1], [Disaccoppiamento architetturale iniziale: Concierge autonomo interfacciato tramite simulatori/API NEXUM], [V], [O], [Servizi~NEXUM], [Requisiti di vincolo],
  [VE-1.2], [Accesso ad AWS Bedrock con monitoraggio del consumo di token e rispetto del budget prefissato], [P], [O], [Provider~LLM], [Requisiti prestazionali],
  [VE-1.3], [Adozione di PostgreSQL con estensione `pgvector` per la base di conoscenza vettoriale], [V], [O], [— (Vincolo tecnologico)], [Requisiti di vincolo],
  [VE-1.4], [Controlli di validità e duplicati esatti sui Servizi NEXUM; pre-check sovrapposizioni parziali e festività lato Concierge], [F], [O], [Servizi~NEXUM], [UC6, UC6.1, UC6.4],
  [VE-1.5], [Prevenzione da Prompt Injection, filtri di sicurezza per input/output e tutela dei dati sensibili (PII)], [Q], [O], [— (Qualità di sicurezza)], [Requisiti di qualità],
  [VE-1.6], [Standard tecnologici concordati (`VE-1` §3.8): framework Ruby on Rails (backend) e Angular v18 (frontend)], [V], [O], [— (Vincolo tecnologico)], [Requisiti di vincolo],
  [VE-2.1], [Disaccoppiamento DB/Bedrock, tool controllati in Ruby (`ruby_llm`) e gestione documentale interna], [V], [O], [Provider~LLM, Servizi~NEXUM], [Requisiti di vincolo],
  [VE-2.2], [PDF + OCR, archiviazione logica fonti, prevalenza ultima versione, ruolo HR unico e singola azienda], [F/V], [O], [Dipendente, Amministratore HR], [UC2, UC2.1, UC7, UC10, UC11, UC12, UC13],
  [VE-2.3], [Persistenza conversazione nella singola sessione al reload/cambio pagina e nuova sessione stateless], [F], [O], [Dipendente], [UC1, UC1.4],
  [VE-2.4], [Retry con attesa progressiva (assenza di Idempotency-Key superata da `API-v0.8`), errori a 3 livelli e divieto esposizione codici HTTP/JSON], [F/Q], [O], [Dipendente, Provider~LLM, Servizi~NEXUM], [UC1.2, UC1.3, UC4.1, UC5.1, UC6.1, UC6.2, UC6.4, UC6.5],
  [VE-2.5], [Perimetro MVP solo ferie/permessi con note opzionali, 3 stati, no modifica/cancellazione post-invio, vincoli PDF verificati dall'agente], [F], [O], [Dipendente, Servizi~NEXUM], [UC5, UC6, UC6.5],
  [VE-3.1], [Adozione del contratto API NEXUM come specifica ufficiale di integrazione (v0.4 al 2026-11-24, aggiornata in `API-v0.8`)], [F/V], [O], [Dipendente, Servizi~NEXUM], [UC4.2, Requisiti di vincolo],
  [VE-3.3], [Semplificazione Backoffice MVP: Bucket visibili a tutta l'azienda di default senza gruppi obbligatori], [F], [O/Op], [Amministratore HR], [UC7, UC8, UC9],
  [VE-3.4], [Richieste di ferie e permessi supportate sia a giornata intera sia a ore (parziali)], [F], [O], [Dipendente, Servizi~NEXUM], [UC6, UC6.1],
  [VE-3.5], [Requisiti trasversali di logging e tracciamento delle interazioni con i Servizi NEXUM], [Q], [O], [Amministratore HR], [UC15],
  [VE-4.1], [Il chiarimento di UC1.1 riguarda solo richieste vaghe o incomplete scritte in chat, non l'identità del dipendente], [F], [O], [Dipendente], [UC1.1],
  [CE-1.1], [Preavviso di 7 giorni solari anche per ferie di durata pari a 2 giorni e per i permessi a ore], [F], [O], [Dipendente], [UC6, UC6.5],
  [CE-1.2], [Consultazione informativa obbligatoria su ferie, permessi e malattia, estesa all'intero regolamento come requisito desiderabile], [F], [O/D], [Dipendente], [UC2],
  [API-v0.8], [Contratto API NEXUM v0.8: OAuth 2.0 2-step, `501` saldi/riepilogo non disponibili, anteprima senza effetti con `preview_digest`, `Idempotency-Key` UUID, `429 Retry-After`, `X-Request-Id`, forward compatibility], [F/Q/V], [O], [Dipendente, Amministratore HR, Servizi~NEXUM], [UC4, UC4.1, UC4.2, UC5.1, UC6, UC6.1, UC6.2, UC6.4, UC6.5, UC15],
  [REG-EGG], [Regolamento aziendale EGGON: preavviso minimo per le ferie (7 giorni solari fino a 2 giorni compresi, 30 giorni solari oltre i 2 giorni) e orario di lavoro di riferimento (9:00–13:00, 14:00–18:00)], [F], [O], [Dipendente], [UC6, UC6.5],
  [AD], [Funzionalità aggiuntive e usabilità: filtri avanzati richieste, download file originale e sottotipi opzionali], [F], [D/Op], [Dipendente, Amministratore HR], [UC5, UC6, UC14.2],
)
]

#pagebreak()

= Riepilogo dei requisiti

Di seguito si riportano i dati quantitativi di riepilogo dei requisiti software individuati, suddivisi per tipologia e grado di importanza concordato per la baseline RTB.

#block(breakable: false)[
#text(size: 10pt)[
#set par(justify: false)
#table(
  columns: (1fr, 2.7cm, 2.7cm, 2.5cm, 2.2cm),
  align: (left, center, center, center, center),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 6pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Tipologia*], [*Obbligatori*], [*Desiderabili*], [*Opzionali*], [*Totale*]),
  [Funzionali (RF)], [49], [2], [3], [54],
  [Qualità (RQ)], [5], [0], [1], [6],
  [Vincolo (RV)], [9], [0], [0], [9],
  [Prestazionali (RP)], [2], [1], [0], [3],
  [*Totale Complessivo*], [*65*], [*3*], [*4*], [*72*],
)
]
]

#v(0.5cm)
#block(breakable: false)[
#align(center)[
#text(size: 10pt)[
#set par(justify: false)
#table(
  columns: (4.5cm, 3.8cm, 3.2cm),
  align: (left, center, center),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 6pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  table.header([*Importanza*], [*Numero Requisiti*], [*Percentuale*]),
  [Obbligatori (O)], [65], [90,28%],
  [Desiderabili (D)], [3], [4,17%],
  [Opzionali (Op)], [4], [5,56%],
  [*Totale*], [*72*], [*100,00%*],
)
]
]
]