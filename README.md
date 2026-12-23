<div align="center">

# Gigio &amp; Dany — Community App Store

Undici app per [umbrelOS](https://umbrel.com), installabili in due clic.

</div>

## Aggiungere lo store

**App Store → ⋯ → Community App Stores → Add**, e incolla:

```
https://github.com/Gigiomiccio425/Gigio-dany-appstore
```

Compare «Gigio &amp; Dany» accanto allo store ufficiale. Le app si installano, aggiornano e
disinstallano come tutte le altre.

---

## Le app

| App | Cosa fa | Porta | Versione |
|---|---|---|---|
| **[FraBot](g-d-app-store-gd-frabot/)** | Bot Discord con ticket, mini giochi e annunci Twitch, configurato da un pannello web | 8417 | `1.0.2` |
| **[Nimbus](g-d-app-store-gd-nimbus/)** | File cifrati, chat, chiamate WebRTC, condivisione rapida stile AirDrop e un elenco unico di bacheche personali e condivise | 3789 | `1.7.2` |
| **[Bot Nuke](g-d-app-store-gd-bot-nuke/)** | Bot Discord per eventi: rinomina e riordina i canali in loop, crea canali all'infinito e ripete messaggi, con dashboard guidata | 4321 | `1.1.0` |
| **[Beszel](g-d-app-store-gd-beszel/)** | Monitoraggio leggero dei tuoi server: carico, memoria, dischi, container | 8090 | `0.19.0` |
| **[Beszel Agent](g-d-app-store-gd-beszel-agent/)** | Fa misurare *questo* Umbrel da un Beszel che gira altrove | 8091 | `0.19.0` |
| **[GD AMP](g-d-app-store-gd-amp/)** | Pannello CubeCoders AMP per server di gioco (immagine Docker non ufficiale) | 8080 | `2.7.2-1` |
| **[GD Magazzino](g-d-app-store-gd-magazzino/)** | Magazzino hardware e centro di comando del server | 8000 | `2.0.1` |
| **[GD Insta Scheduler](g-d-app-store-gd-insta-scheduler/)** | Programma e pubblica post su Instagram via Graph API | 8757 | `1.0.1` |
| **[Spotify Stats](g-d-app-store-gd-spotify-stats/)** | Il tuo storico Spotify, archiviato per sempre | 8787 | `0.9.0` |
| **[Tactical Radio Relay](g-d-app-store-tactical-radio/)** | Centrale dispatch self-hosted: relay PTT, mappa live, CAD, SOS e chat | 3000 | `1.6.0` |
| **[Cartella clinica](g-d-app-store-gd-cartella/)** | Cartella clinica di un familiare, cifrata e condivisa con la famiglia: referti, esami, terapie, calendario, backup automatici e MCP | 8420 | `1.0.1` |

Beszel e Beszel Agent sono due app distinte perché fanno due mestieri opposti: la prima raccoglie
e mostra, la seconda si limita a farsi misurare. Su una macchina sola servono entrambe; su più
macchine, un Beszel e tanti agent.

---

## Tactical Radio Relay: centrale e telefoni

Il relay è il lato server dell'app **Tactical Radio** per Android e iOS e la centrale web della
squadra. Da `/console` gestisci operatori, canali e dispositivi, vedi mappa e chiamate, prendi in
carico gli SOS e parli in chat o PTT con ogni unità. La stessa postazione compare nell'app come
**CENTRALE**.

I canali PTT sono aperti: chi è connesso può parlare senza chiave e più operatori possono
trasmettere contemporaneamente. Per un canale riservato si genera una chiave: in quel caso audio e
messaggi viaggiano in envelope AES-256-GCM che il relay non sa aprire.

1. Apri `/console` (anche `/` reindirizza lì). Il token per entrarci viene stampato nei log dell'app
   al primo avvio e resta in `meta.json`, nel volume dell'app.
2. Crea un operatore, scegli i suoi canali e genera un QR per ogni dispositivo: il codice vale 15
   minuti e si usa una volta sola. Puoi aggiungere più telefoni allo stesso operatore.
3. Dalla centrale vedi la mappa live, apri e assegni chiamate CAD P1-P3, scrivi agli operatori,
   parli in PTT diretto dal browser e invii un broadcast a tutte le unità.
4. I telefoni raggiungono il relay all'indirizzo di questo Umbrel, anche da fuori casa via Tailscale.
   L'APK e l'IPA non firmata sono nelle [release di tactical-radio](https://github.com/Gigiomiccio425/tactical-radio/releases).

Il PTT dal browser richiede HTTPS e il permesso del microfono. Il relay non conserva le chiavi: se
rigeneri la chiave di un canale cifrato, i dispositivi che hanno quella vecchia smettono di
decifrare finché non ricevono il nuovo invito. I canali senza chiave restano aperti a chiunque sia
connesso al relay.

---

## FraBot: la prima configurazione

FraBot si configura interamente dal pannello: non serve modificare file né impostare variabili
d'ambiente. Dopo l'installazione:

1. Apri FraBot dallo store. Il pannello passa dal login di Umbrel.
2. Segui il wizard in 7 passaggi: crea l'app Discord, incolla Application ID e Bot Token, invita il
   bot, scegli il server e i moduli, collega Twitch se ti serve e invia il messaggio di prova.
3. Alla fine si apre la Dashboard. Ticket, mini giochi e annunci Twitch si gestiscono da lì.

Il token Discord e il Client Secret Twitch stanno nel database del volume `/data`, non nel
compose. Non vengono mai restituiti dalle API e vengono rimossi dai log. Il pannello è protetto
dal login di Umbrel; se lo esponi fuori da Umbrel, mettilo dietro un reverse proxy con
autenticazione.

Gli aggiornamenti dell'app conservano `/data`, quindi configurazione, ticket, transcript e saldi
restano. Il codice e il workflow dell'immagine sono in
[**danyx67800/frabot**](https://github.com/danyx67800/frabot).

---

## Bot Nuke: la prima configurazione

Bot Nuke non fa niente finché non glielo dici tu, e si configura tutto dal browser: nessun file da
modificare e nessun token nel compose.

1. Apri Bot Nuke dallo store. La dashboard ha una password sua, diversa da quella di Umbrel: la
   scegli al primo accesso.
2. Crea l'app su Discord e incolla il token al passo 1. Lì accanto c'è il pulsante che invita il bot
   con i permessi già calcolati: Gestire i canali, Vedere i canali, Inviare messaggi.
3. Scegli server e canali, scrivi i nomi a rotazione (uno per riga), i testi dei messaggi e i tempi.
4. Al passo 6 lascia acceso il **dry run**: il bot calcola tutto e scrive nel log cosa farebbe, senza
   toccare Discord. Quando ti convince, spegnilo e avvia il loop.

Il **Panic** ferma il loop e rimette nomi e ordine di prima. Lo snapshot viene preso al primo avvio
del loop, quindi conviene avviarlo una volta prima dell'evento: se lo snapshot non c'è, il pulsante
resta disattivato.

I limiti non si aggirano: Discord concede 2 rinomine per canale ogni 10 minuti e 2 riordini per
server ogni 10 minuti. Con un intervallo corto il bot rimanda le azioni in eccesso — e in dashboard
vedi il countdown di ogni canale — invece di prendere errori.

Il token resta in `/data`, dentro il volume dell'app. Codice e workflow dell'immagine sono in
[**danyx67800/Bot_nuke**](https://github.com/danyx67800/Bot_nuke).

---

## Nimbus: file, chat, chiamate e condivisione rapida

Nimbus è uno spazio personale self-hosted con file cifrati a riposo, chat, chiamate WebRTC fino a 4 partecipanti e condivisione rapida in stile AirDrop. La sezione Bacheca elenca tutte le bacheche insieme: ogni progetto spostato diventa una nuova Bacheca, senza sezioni separate. Non usa servizi cloud, CDN o telemetria.

Al primo avvio crea l'amministratore dal browser. Nimbus ha un'autenticazione multi-utente propria, quindi `app_proxy` non aggiunge il login di Umbrel: puoi creare utenti e inviti separati. Tieni comunque l'app raggiungibile solo tramite Umbrel o una rete fidata.

Camera, microfono e PWA richiedono HTTPS: apri l'app dall'icona Umbrel in HTTPS. Se il certificato non è attendibile, usa Tailscale o un reverse proxy con certificato. Per le chiamate fuori dalla LAN, coturn usa `3478/tcp-udp` e `49160-49200/udp`; senza un TURN raggiungibile le chiamate funzionano solo sulla LAN. `TURN_HOST` e `TURN_EXTERNAL_IP` si impostano da **Impostazioni → App settings → Nimbus → Advanced → Environment variables**, poi applica e riavvia l'app: usa il nome MagicDNS o l'IP Tailscale, non `umbrel.local`, per l'accesso da remoto.

Dati e chiavi stanno in `${APP_DATA_DIR}/data`: un backup senza `secrets/` non è ripristinabile, un backup con `secrets/` va cifrato. I dettagli sono nel README del repository sorgente.

---

## Per chi vuole guardarci dentro

```
Gigio-dany-appstore/
  umbrel-app-store.yml          id e nome dello store
  g-d-app-store-gd-frabot/
    umbrel-app.yml              la scheda che umbrelOS mostra
    docker-compose.yml          i servizi
  …una cartella per app
```

L'`id` di ogni app **deve** cominciare con quello dello store (`g-d-app-store`), e la cartella
deve chiamarsi esattamente come l'app: è anche il prefisso con cui compose battezza i container,
quindi la stringa che finisce in `APP_HOST`. Rinominarla senza aggiornare `APP_HOST` produce
un'app che si installa, parte, e mostra una pagina bianca.

Per aggiornare un'app servono **due** numeri, cambiati insieme: `version:` in `umbrel-app.yml`,
che è quello che umbrelOS mostra e confronta, e il tag dell'immagine in `docker-compose.yml`, che
è quello che scarica davvero. Cambiarne uno solo produce un aggiornamento che dice di aver
funzionato senza fare niente — o un'immagine nuova che si dichiara vecchia.

---

<sub>Basato sul [template ufficiale](https://github.com/getumbrel/umbrel-community-app-store) di
Umbrel. Le app di terze parti restano dei rispettivi autori; qui c'è solo il confezionamento per
umbrelOS.</sub>
