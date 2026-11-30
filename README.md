<p align="center">
  <img src="assets/karte-uebersicht-dunkel.png" alt="Karte TI-Monitor im Dunkelmodus: eine Praxis mit Konnektor, VPN, Karten, Terminals, SMC-B-PIN, Zertifikaten und System" width="400">
</p>

<h1 align="center">TI-Monitor Card</h1>

<p align="center">
  <strong>Zwei Dashboard-Karten für Home Assistant</strong> – Konnektor, VPN, Karten, Terminals und Zertifikate<br>
  einer Telerobotik-Praxis direkt im Leitstand, gespeist aus den Sensoren von TI-Monitor.
</p>

<p align="center">
  <a href="https://my.home-assistant.io/redirect/hacs_repository/?owner=JImmyB0nes&repository=TI-Monitor-Card&category=plugin"><img src="https://my.home-assistant.io/badges/hacs_repository.svg" alt="In Home Assistant hinzufügen"></a>
  <a href="https://github.com/JImmyB0nes/TI-Monitor-Card/releases/latest"><img src="https://img.shields.io/github/v/release/JImmyB0nes/TI-Monitor-Card?style=flat-square&label=Karte" alt="Karte"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/Lizenz-MIT-6f42c1?style=flat-square" alt="Lizenz MIT"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#ti-monitor">TI-Monitor</a> ·
  <a href="#ti-monitor-praxen">TI-Monitor Praxen</a> ·
  <a href="#yaml">YAML</a> ·
  <a href="#datenschutz">Datenschutz</a>
</p>

> [!NOTE]
> Dies ist nur die **Dashboard-Karte**. Die Windows-App, die diese Sensoren erst erzeugt, liegt im
> Repo [TI-Monitor](https://github.com/JImmyB0nes/TI-Monitor).

---

<p align="center">
  <img src="assets/karte-praxen-dunkel.png" alt="Karte TI-Monitor Praxen im Dunkelmodus: vier Praxen, die schlechteste zuerst, mit TI, SIS, SMC-B und dem nächsten Zertifikat" width="720"><br>
  <sub><b>TI-Monitor Praxen</b> · alle Praxen in einer Liste, die schlechteste zuerst</sub>
</p>

<table>
  <tr>
    <td width="50%"><img src="assets/karte-uebersicht-hell.png" alt="Eine Praxis im Hellmodus" width="100%"></td>
    <td width="50%"><img src="assets/karte-praxen-hell.png" alt="Praxenliste im Hellmodus" width="100%"></td>
  </tr>
  <tr>
    <td><b>Eine Praxis</b><br><sub>Hellmodus. Beide Karten folgen dem Hell- und Dunkelmodus von Home Assistant.</sub></td>
    <td><b>Mehrere Praxen</b><br><sub>Hellmodus. Die Texte richten sich nach der Sprache von Home Assistant.</sub></td>
  </tr>
</table>

Beide Karten kommen mit einer Installation. Im Dialog **Karte hinzufügen** heißen sie
**TI-Monitor** und **TI-Monitor Praxen**. Eine Datei registriert beide.

Die Bilder zeigen Demodaten (Praxis Dr. Muster).

## Installation

Am einfachsten über den Button oben – er trägt das Repository in Home Assistant ein.
Oder von Hand:

**Einstellungen → Dashboards → ⋮ → Ressourcen** bzw. in **HACS → Frontend**:
`https://github.com/JImmyB0nes/TI-Monitor-Card`, Kategorie **Dashboard**.

Danach die Seite mit **Strg + F5** neu laden und im Dashboard
**Karte hinzufügen → TI-Monitor** wählen.

Voraussetzung sind die Sensoren von TI-Monitor: Die App muss die Praxis an Home Assistant
senden, per MQTT oder REST. Siehe [Home Assistant](https://github.com/JImmyB0nes/TI-Monitor#home-assistant).

<details>
<summary>Ohne HACS – manuell installieren</summary>

1. `ti-monitor-card.js` aus `dist/` des [letzten Releases](https://github.com/JImmyB0nes/TI-Monitor-Card/releases/latest) nach `/config/www/community/TI-Monitor-Card/` kopieren.
2. Im Benutzerprofil den **Erweiterten Modus** einschalten.
3. **Einstellungen → Dashboards → ⋮ → Ressourcen → Ressource hinzufügen**
   - URL: `/local/community/TI-Monitor-Card/ti-monitor-card.js`
   - Typ: **JavaScript-Modul**
4. Home Assistant neu laden (Strg + F5), dann **Karte hinzufügen**.

</details>

<details>
<summary>Update prüfen</summary>

Home Assistant führt diese Karte als eigene **Update-Entität** (`update.ti_monitor_card`).
Sie zeigt die neueste Marke dieses Repos — kein Umweg über die App. Ein Klick auf
**Aktualisieren** lädt genau die eine Kartendatei.

</details>

## TI-Monitor

Die Karte **einer** Praxis. Sie zeigt Konnektor, VPN TI, VPN SIS, Betriebsfehler, Karten,
Terminals, SMC-B, SMC-B-PIN, Zertifikatsabläufe und die Systemzeilen.

In den Karteneinstellungen wählst du die Praxis und setzt einen Haken je Entität.
Ein Klick auf einen Wert öffnet die Details der Entität.

**Kartenterminals** stehen in einer eigenen Gruppe, ein Gerät pro Zeile. Rechts steht die
Firmware, darunter Hersteller, Produkt und Adresse. Das gehört zu derselben Entität, die auch
die Verbindung meldet – deshalb erscheint jedes Terminal nur einmal, obwohl es zwei Sensoren
gibt. Ein Terminal, das nicht antwortet, fällt mit rotem Symbol auf; die Firmware bleibt
lesbar, weil die letzte bekannte Firmware nicht verschwindet. Bleibt die Firmware schuldig,
steht dort **Unbekannt** – das Gerät taucht trotzdem auf, damit kein gezähltes Gerät spurlos
fehlt.

Zertifikate sind nach Resttagen sortiert und nutzen dieselben Stufen wie die App: unter 90
Tage, unter 30, unter 7 und abgelaufen.

Ohne eigene Auswahl zeigt die Karte alle Sensoren der Praxis, auch welche, die später
dazukommen (eine neu gesteckte Karte). **Alle** stellt das wieder her. Sobald du einen
einzigen Haken änderst, gilt genau die gespeicherte Liste. **Keine** blendet alles aus.

## TI-Monitor Praxen

Eine eigene Karte für **mehrere** Praxen. Jede Zeile ist eine Praxis, die schlechteste zuerst:
farbiger Punkt, Name, Status nur wenn er nicht in Ordnung ist, und die Bausteine TI, SIS,
SMC-B und das nächste Zertifikat. Oben steht die Zahl der Praxen und entweder
**Alles in Ordnung** oder die Zahl der Hinweise. Ein Klick auf die Zeile öffnet den
Status-Sensor.

Ist die Praxis nicht verfügbar (App zu oder PC aus), zeigt die Zeile **Nicht verfügbar** und
blendet die Bausteine aus. **Nicht erreichbar** bleibt sichtbar: der Konnektor antwortet
nicht, die App meldet das aber noch.

In den Einstellungen gibt es zwei Hakenlisten:

- **Anzeigen** – Status, VPN TI, VPN SIS, SMC-B, SMC-B-PIN, Betriebsfehler, Nächstes Zertifikat.
  Voreingestellt sind Status, VPN TI, VPN SIS, SMC-B und das nächste Zertifikat.
- **Praxen** – ohne eigene Auswahl jede Praxis, auch welche, die später dazukommen.
  **Alle** stellt das wieder her, ein einzelner Haken speichert genau diese Liste.
  **Keine** leert die Karte.

## YAML

`show` weglassen, dann sind alle Entitäten der Praxis sichtbar. Mit `show` nur die genannten.

```yaml
type: custom:ti-monitor-card
entity: sensor.timonitor_praxis_muster_status
show:
  - sensor.timonitor_praxis_muster_status
  - binary_sensor.timonitor_praxis_muster_erreichbar
  - binary_sensor.timonitor_praxis_muster_vpn_ti
  - binary_sensor.timonitor_praxis_muster_vpn_sis
  - binary_sensor.timonitor_praxis_muster_betriebsfehler
  - sensor.timonitor_praxis_muster_smcb_083818_ablauf
```

`entity` darf der Status-Sensor oder eine andere Entität derselben Praxis sein.

Die Praxen-Karte braucht keine Entität. `practices` und `columns` weglassen, dann gelten alle
Praxen und die voreingestellten Spalten.

```yaml
type: custom:ti-monitor-practices-card
columns:
  - status
  - vpn_ti
  - vpn_sis
  - smcb
  - cert
```

Spalten: `status`, `vpn_ti`, `vpn_sis`, `smcb`, `pin`, `faults`, `cert`. Eine Liste unter
`practices` nennt die Status-Sensoren, die in der Karte bleiben.

## Datenschutz

Die Karte liest ausschließlich die Sensoren deiner eigenen Home-Assistant-Instanz.
Sie ruft keine externen Adressen auf, sendet keine Daten weg und enthält keinen
Programmierdienst. Ein Update holt Home Assistant von GitHub.

## Entwicklung

Eine einzige Datei, `dist/ti-monitor-card.js`, ohne Build und ohne Abhängigkeiten.
Die Tests laufen mit Node, ohne `npm install`:

```bash
node --test tests/
```

Der Quelltext entsteht im Repo
[TI-Monitor](https://github.com/JImmyB0nes/TI-Monitor) unter `homeassistant/ti-monitor-card/`;
dorthin gehören Fehler und Erweiterungen. `scripts/publish.sh` übernimmt die fertige Datei
und setzt die Marke.

## Lizenz

MIT, siehe [LICENSE](LICENSE).
