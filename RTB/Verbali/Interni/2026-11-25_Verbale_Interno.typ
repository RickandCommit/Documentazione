#import "../../../.github/template/template.typ": *

#show: verbale.with(
  titolo: "Verbale del Settimo Incontro",
  tipo: "Verbale Interno",
  data: "2026-11-25",
  ora-inizio: "15.00",
  ora-fine: "15.30",
  modalita: "Discord",
  stato: "Approvato",
  redattore: "Nicola Bonetto",
  verificatore: "Dorde Blagojevic",
  esito-verifica: "Positivo",
  approvatore: "Sara Stefani",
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

+ Aggiornamento di metà Sprint 2 della fase RTB e stato del verbale esterno con Eggon S.r.l. (incontro del 2026-11-24)
+ Avanzamento dei documenti RTB: Piano di Progetto, Piano di Qualifica, Glossario (con automazione web) e Norme di Progetto
+ Studio della Knowledge Base (AWS Bedrock / RAG) e impatti delle nuove specifiche API di Eggon sull'Analisi dei Requisiti
+ Cadenza degli incontri esterni e pianificazione del periodo di sessione invernale ("periodo buio") per i prossimi Diari di Bordo

// ==================== 2. SVOLGIMENTO DELLA RIUNIONE ====================
= Svolgimento della riunione

== Aggiornamento di metà Sprint 2 e verbale esterno

Eggon ha inviato il link alla trascrizione dell'incontro esterno del 2026-11-24, ma l'accesso è protetto da permessi: la richiesta di sblocco è già stata inviata e la stesura definitiva del verbale esterno procederà non appena la trascrizione sarà consultabile.

Essendo lo sprint bisettimanale e trovandosi il gruppo esattamente a metà percorso, non vengono aperte nuove issue operative oltre a quelle già pianificate per la chiusura dello Sprint 2, prevista per mercoledì 2 dicembre. La riunione settimanale ha quindi la funzione di verifica dello stato di avanzamento.

Il gruppo ritiene, salvo conferma, che i documenti specifici per Eggon, come quello con le specifiche delle API, non debbano essere caricati nella repository. Resta aperto il dubbio se per l'MVP la documentazione dell'architettura debba confluire in un manuale utente: la questione sarà posta ai docenti in uno dei prossimi Diari di Bordo.

== Avanzamento documentale e regole di verifica

*Piano di Qualifica.* Dorde ha avviato la bozza iniziale dello scheletro del documento. Il documento resta in lavorazione interna sul proprio branch, senza che venga aperta la Pull Request di verifica, fino alla rotazione dei ruoli nello Sprint 3.

*Piano di Progetto.* Sara ha avviato l'impostazione del documento, predisponendone la struttura per la rendicontazione progressiva degli sprint. Il gruppo ha discusso l'utilità di descrivere nel Piano ogni sprint, già riportato nei verbali interni, e ha ritenuto di mantenere l'impostazione, essendo il Piano il documento di riferimento per la rendicontazione.

*Glossario e automazione web.* Il Glossario continuerà ad essere mantenuto in Typst/PDF e aggiornato con gli ultimi termini. È stata approvata l'implementazione di uno script che estrae i termini dal PDF in formato JSON e li passa alla pagina del sito su GitHub Pages, che si aggiorna in automatico. Lo stesso meccanismo abilita il _Glossary Linker_: i termini presenti nei documenti diventano un'icona cliccabile che apre il Glossario.

*Norme di Progetto e Analisi dei Requisiti.* Le Norme di Progetto vanno aggiornate con quanto emerso nelle ultime riunioni. Dell'Analisi dei Requisiti esiste già una bozza, da modificare in base alle ultime indicazioni di Eggon.

*Gestione dei branch.* I documenti principali della RTB (Analisi dei Requisiti, Piano di Progetto, Piano di Qualifica) restano sui rispettivi branch dedicati fino alla finalizzazione, prima della RTB, e rimangono interni finché non è necessario pubblicarli.

== Studio della Knowledge Base e impatti delle nuove specifiche API

*Knowledge Base (AWS Bedrock).* Alessandro e Francesco hanno condiviso su Notion, nella sezione dedicata al RAG, la documentazione di analisi con le fonti consultate. L'uso di AWS Bedrock per il _chunking_ e l'orchestrazione consentirebbe di automatizzare e ottimizzare la parte più onerosa di questo ambito, cioè la suddivisione dei documenti, lasciando comunque i documenti salvati nel database proprietario (`pgvector`) e le chiamate al database del gruppo. L'architettura sottostante resta così indipendente: cambiando database sarebbe sufficiente modificare il punto di ingresso verso la Knowledge Base. La soluzione risulta inoltre coerente con l'infrastruttura già basata su AWS di Eggon.

*Stato delle API di Eggon.* Eggon non ha ancora reso attivi gli endpoint di test né consegnato la collection Bruno. Il nuovo documento con le specifiche API ricevuto dall'azienda mantiene la stessa struttura della bozza precedente, ma cambiano i nomi attribuiti agli endpoint e alcuni comportamenti. La sua analisi ha evidenziato *6 punti di disallineamento* da recepire nell'Analisi dei Requisiti:

+ *Gestione dei saldi non disponibili (impatto su UC4 e UC6).* In produzione i saldi potrebbero non essere forniti da NEXUM: se il servizio restituisce un saldo non disponibile, il Concierge deve comunicarlo chiaramente, senza calcolarlo né stimarlo; negli ambienti di test e demo i dati simulati vanno dichiarati come tali.
+ *Verifica di sovrapposizioni e warning.* Prima del riepilogo finale il Concierge deve interrogare `GET Requests` e `GET Holidays` per prevenire sovrapposizioni con festività e chiusure aziendali, e mostrare all'utente gli eventuali _warning_ restituiti dopo la `POST`.
+ *Flusso di autenticazione e dialogo in tre chiamate.* Per operare per conto di un dipendente il Concierge esegue tre chiamate in sequenza: ottiene prima il token di autenticazione del sistema, poi cerca il dipendente tramite un dato univoco (matricola, codice fiscale o email) per ricavarne l'identificativo, infine ottiene il token del dipendente con cui eseguire le operazioni. L'identificativo è un valore opaco che si può conservare e riusare, evitando riferimenti diretti alle chiavi interne di NEXUM. I token hanno una durata limitata e, alla scadenza, vanno rinnovati prima di ripetere l'operazione.
+ *Gestione della Idempotency Key e dei meccanismi di _retry_.* Ogni inserimento richiede una chiave di idempotenza, generata dal Concierge per ogni richiesta confermata dal dipendente e trasmessa nello header. In caso di ripetizione con la stessa chiave NEXUM restituisce la richiesta già creata senza duplicarla; se il primo inserimento è ancora in corso risponde con un conflitto, e il Concierge attende e riprova con la stessa chiave. Lo stesso vale per timeout ed errori interni, mentre in caso di limite di frequenza superato si rispetta l'attesa indicata da NEXUM. I doppioni esatti sono comunque rifiutati, anche con chiave diversa.
+ *Endpoint unificato, gestione di fusi orari misti e approvazione automatica.* Ferie e permessi passano da un unico endpoint, distinti da un campo che ne indica la tipologia. Il Concierge invia sempre l'offset orario applicabile (per le giornate intere le sole date), mentre NEXUM restituisce gli istanti in UTC, che vanno riconvertiti prima di essere mostrati al dipendente. La richiesta nasce in attesa oppure approvata, se l'azienda ha l'approvazione automatica: il Concierge legge quindi lo stato dalla risposta senza presumere l'esito. La quantità è calcolata da NEXUM e va mostrata senza ricalcolarla.
+ *Nuovi endpoint disponibili e aggiornamento del naming rispetto alla bozza precedente.* Gli endpoint richiesti inizialmente sono sostituiti da quelli esposti da NEXUM, con nomi e percorsi diversi. Si aggiungono il dettaglio e l'eliminazione di una richiesta e il calendario delle festività, non richiesti in origine ma utili al Concierge. Non esiste la modifica di una richiesta: si realizza eliminando e reinserendo. L'elenco delle richieste è sempre paginato.

*Verifica incrociata completa.* Nicola e Jatin effettueranno un controllo puntuale tra i requisiti del capitolato iniziale e l'Analisi dei Requisiti attuale, per discutere ogni punto con Eggon nel prossimo incontro di martedì 2026-12-01.

== Cadenza degli incontri esterni e sessione invernale

*Cadenza degli incontri.* Gli incontri esterni restano settimanali per la fase di consolidamento dei requisiti, nella quale il gruppo ha ancora bisogno di porre domande e chiedere chiarimenti. Una volta consolidati i requisiti, e in particolare in fase implementativa, si valuterà il passaggio a una cadenza bisettimanale, mantenendo un giorno fisso, come già condiviso con Eggon.

*Periodo di sessione invernale.* Su indicazione del Prof. Vardanega, il gruppo inizierà a definire la strategia organizzativa e gli obiettivi a medio-lungo termine per il periodo di sessione invernale (da fine dicembre a metà gennaio), da illustrare nei prossimi Diari di Bordo.

*Calendario dei Diari di Bordo.* I Diari di Bordo in presenza sono fissati il 2026-11-30, il 2026-12-14 e il 2026-12-21; l'8 dicembre è sospeso per festività e durante il periodo di sessione gli incontri si svolgono online.

// ==================== 3. CONCLUSIONI ====================
= Conclusioni

La riunione ha fatto il punto a metà dello Sprint 2: le priorità sono l'allineamento dell'Analisi dei Requisiti alle nuove specifiche API di Eggon, da discutere nell'incontro di martedì 2026-12-01, la prosecuzione del Piano di Progetto e del Piano di Qualifica, l'automazione del Glossario e la definizione dell'organizzazione della sessione invernale, da presentare nei prossimi Diari di Bordo.

#pagebreak()

// ==================== 4. DECISIONI E AZIONI NEL BACKLOG ====================
= Decisioni e azioni nel Backlog

#text(size: 10pt)[
#set table.cell(breakable: false)
#table(
  columns: (3.1cm, 3.5cm, 3.6cm, 2.4cm, 2.0cm, 1.4cm),
  stroke: 0.5pt + rgb("#b5b5b5"),
  inset: 6pt,
  fill: (col, row) => if row == 0 { rgb("#e5e7eb") } else { none },
  [*ID*], [*Decisione*], [*Azione*], [*Incaricato*], [*Scadenza*], table.cell(align: center)[*Issue*],
  [VI\_2026-11-25.D1], [Redazione del verbale esterno dell'incontro con Eggon del 2026-11-24.], [Ottenere l'accesso alla trascrizione, redigere il verbale esterno e inviarlo per la firma.], [Alessandro Rasia dal Polo], [2026-12-02], [#issue(90)],
  [VI\_2026-11-25.D2], [Allineamento dell'Analisi dei Requisiti alle novità introdotte dalle ultime specifiche API di Eggon.], [Eseguire il controllo incrociato con il capitolato e recepire i 6 impatti (UC4, UC6, `GET Holidays` e `GET Requests`, idempotenza), da discutere con Eggon.], [Nicola Bonetto], [2026-12-01], [#issue(81)],
  [VI\_2026-11-25.D3], [Allineamento dell'Analisi dei Requisiti alle novità introdotte dalle ultime specifiche API di Eggon.], [Eseguire il controllo incrociato con il capitolato e recepire i 6 impatti (UC4, UC6, `GET Holidays` e `GET Requests`, idempotenza), da discutere con Eggon.], [Jatin Bajaj], [2026-12-01], [#issue(81)],
  [VI\_2026-11-25.D4], [Condivisione dello studio sulla Knowledge Base (AWS Bedrock / RAG) su Notion.], [Proseguire lo studio e monitorare il rilascio della collection Bruno e degli endpoint di test da parte di Eggon.], [Alessandro Rasia dal Polo], [2026-12-02], [#issue(78)],
  [VI\_2026-11-25.D5], [Condivisione dello studio sulla Knowledge Base (AWS Bedrock / RAG) su Notion.], [Proseguire lo studio e monitorare il rilascio della collection Bruno e degli endpoint di test da parte di Eggon.], [Francesco Furin], [2026-12-02], [#issue(78)],
  [VI\_2026-11-25.D6], [Caricamento della bozza del PdQ], [Caricare la prima bozza del Piano di Qualifica sul branch dedicato], [Dorde Blagojevic], [2026-11-25], [#issue(83)],
  [VI\_2026-11-25.D7], [Prosecuzione della stesura del Piano di Progetto.], [Avanzare la bozza del Piano di Progetto.], [Sara Stefani], [2026-12-02], [#issue(82)],
  [VI\_2026-11-25.D8], [Predisposizione della pianificazione organizzativa del periodo di sessione invernale da esporre nei prossimi Diari di Bordo.], [Definire una bozza dell'organizzazione della sessione invernale da illustrare nei prossimi Diari di Bordo.], [Sara Stefani], [2026-12-14], [#issue(92)],
)
]