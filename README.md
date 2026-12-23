<p align="center">
  <picture>
    <source media="(max-width: 600px) and (prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/JImmyB0nes/TI-Monitor-Card/main/docs/brand/banner-narrow-dark.svg">
    <source media="(max-width: 600px)" srcset="https://raw.githubusercontent.com/JImmyB0nes/TI-Monitor-Card/main/docs/brand/banner-narrow-light.svg">
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/JImmyB0nes/TI-Monitor-Card/main/docs/brand/banner-dark.svg">
    <img src="https://raw.githubusercontent.com/JImmyB0nes/TI-Monitor-Card/main/docs/brand/banner-light.svg" alt="TI-Monitor Card. Two Home Assistant dashboard cards for the TI connector: one practice in detail, or all at a glance." width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/JImmyB0nes/TI-Monitor-Card/releases/latest"><img src="https://img.shields.io/github/v/release/JImmyB0nes/TI-Monitor-Card?style=flat-square&labelColor=2b2e36&color=ff6a33&label=release" alt="Latest release"></a>
  <a href="https://github.com/JImmyB0nes/TI-Monitor-Card/releases"><img src="https://img.shields.io/github/downloads/JImmyB0nes/TI-Monitor-Card/total?style=flat-square&labelColor=2b2e36&color=ff6a33&label=downloads" alt="Release downloads"></a>
  <img src="https://img.shields.io/badge/Home%20Assistant-dashboard-ff6a33?style=flat-square&labelColor=2b2e36&logo=homeassistant&logoColor=white" alt="Home Assistant: dashboard">
  <a href="https://hacs.xyz/"><img src="https://img.shields.io/badge/HACS-custom-ff6a33?style=flat-square&labelColor=2b2e36" alt="HACS: custom"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-ff6a33?style=flat-square&labelColor=2b2e36" alt="license: MIT"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#ti-monitor">TI-Monitor</a> ·
  <a href="#ti-monitor-practices">TI-Monitor Practices</a> ·
  <a href="#yaml">YAML</a> ·
  <a href="#privacy">Privacy</a> ·
  <a href="#development">Development</a>
</p>

<p align="center">
  <a href="https://my.home-assistant.io/redirect/hacs_repository/?owner=JImmyB0nes&repository=TI-Monitor-Card&category=plugin"><img src="https://my.home-assistant.io/badges/hacs_repository.svg" alt="Add to Home Assistant"></a>
</p>

> [!NOTE]
> This is only the **dashboard card**. The Windows app that creates the sensors lives in the
> [TI-Monitor](https://github.com/JImmyB0nes/TI-Monitor) repository.

<p align="center">
  <img src="assets/karte-praxen-dunkel.png" alt="TI-Monitor Practices card in dark mode: four practices, the worst first, with TI, SIS, SMC-B and the next certificate" width="720"><br>
  <sub><b>TI-Monitor Practices</b> · all practices in one list, the worst first</sub>
</p>

<p align="center">
  <img src="assets/karte-uebersicht-dunkel.png" alt="TI-Monitor card in dark mode: one practice with connector, VPN, cards, terminals, SMC-B PIN, certificates and system" width="400"><br>
  <sub><b>TI-Monitor</b> · one practice in detail</sub>
</p>

<table>
  <tr>
    <td width="50%"><img src="assets/karte-uebersicht-hell.png" alt="One practice in light mode" width="100%"></td>
    <td width="50%"><img src="assets/karte-praxen-hell.png" alt="List of practices in light mode" width="100%"></td>
  </tr>
  <tr>
    <td><b>One practice</b><br><sub>Light mode. Both cards follow the light and dark mode of Home Assistant.</sub></td>
    <td><b>Several practices</b><br><sub>Light mode. The texts follow the language of Home Assistant.</sub></td>
  </tr>
</table>

Both cards come with one installation, and one file registers both of them.
The pictures show demo data (Praxis Dr. Muster) and the German interface.

## Installation

The easiest way is the button above, which adds the repository to Home Assistant.
To do it by hand, add this custom repository in **HACS**:
`https://github.com/JImmyB0nes/TI-Monitor-Card`, category **Dashboard**.

Then reload the page with **Ctrl + F5** and choose **Add card → TI-Monitor** on the dashboard.

You need the sensors from TI-Monitor: the app has to send the practice to Home Assistant over MQTT
or REST. See [Home Assistant](https://github.com/JImmyB0nes/TI-Monitor#home-assistant).

<details>
<summary>Manual installation without HACS</summary>

1. Copy `ti-monitor-card.js` from `dist/` of the [latest release](https://github.com/JImmyB0nes/TI-Monitor-Card/releases/latest) to `/config/www/community/TI-Monitor-Card/`.
2. Switch on **Advanced mode** in your user profile.
3. **Settings → Dashboards → ⋮ → Resources → Add resource**
   - URL: `/local/community/TI-Monitor-Card/ti-monitor-card.js`
   - Type: **JavaScript module**
4. Reload Home Assistant (Ctrl + F5), then choose **Add card**.

</details>

<details>
<summary>Checking for updates</summary>

Home Assistant lists this card as its own **update entity** (`update.ti_monitor_card`).
It shows the latest tag of this repository, independent of the app. **Update** downloads
exactly the one card file.

</details>

## TI-Monitor

The card for **one** practice. It shows connector, VPN TI, VPN SIS, operating errors, cards,
terminals, SMC-B, SMC-B PIN, certificate expiry and the system rows.

Choose the practice in the card settings and tick each entity you want.
A click on a value opens the details of the entity.

**Card terminals** have their own group, one device per row. The firmware is on the right,
with vendor, product and address below. This belongs to the entity that also reports the
connection, so every terminal appears only once although it has two sensors. A terminal that
does not respond stands out with a red icon; its firmware stays readable because the last known
version is kept. If the firmware was never reported, the row says **Unknown**. The device is still
listed, so no counted device goes missing without a trace.

Certificates are sorted by days left and use the same levels as the app: under 90 days,
under 30, under 7 and expired.

Without a selection of your own, the card shows all sensors of the practice, including those that
appear later (a newly inserted card). **All** restores this. As soon as you change a single tick,
exactly the saved list applies. **None** hides everything.

## TI-Monitor Practices

A separate card for **several** practices. Each row is one practice, the worst first: a coloured dot,
the name, the status only if something is wrong, and the blocks TI, SIS, SMC-B and the next
certificate. The top shows the number of practices and either **All clear** or the number of
notices. A click on a row opens the status sensor.

If a practice is unavailable (app closed or PC off), the row says so and hides the blocks.
An **unreachable** practice stays visible: the connector does not respond, but the app is still
reporting it.

The settings have two lists to tick:

- **Show:** status, VPN TI, VPN SIS, SMC-B, SMC-B PIN, operating errors, next certificate.
  Status, VPN TI, VPN SIS, SMC-B and the next certificate are preselected.
- **Practices:** without a selection of your own, every practice, including those added later.
  **All** restores this, a single tick saves exactly this list. **None** empties the card.

## YAML

Leave out `show` to display all entities of the practice. With `show`, only the listed ones appear.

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

`entity` can be the status sensor or any other entity of the same practice.

The practices card needs no entity. Leave out `practices` and `columns` to get all practices and the
default columns.

```yaml
type: custom:ti-monitor-practices-card
columns:
  - status
  - vpn_ti
  - vpn_sis
  - smcb
  - cert
```

Columns: `status`, `vpn_ti`, `vpn_sis`, `smcb`, `pin`, `faults`, `cert`. A list under
`practices` names the status sensors that stay on the card.

## Privacy

The card reads only the sensors of your own Home Assistant instance. It calls no external
addresses, sends no data and contains no third-party service. Home Assistant fetches updates from GitHub.

## Development

A single file, `dist/ti-monitor-card.js`, without a build step or dependencies.
The tests run with Node, without `npm install`:

```bash
node --test tests/
```

The source lives in the [TI-Monitor](https://github.com/JImmyB0nes/TI-Monitor) repository under
`homeassistant/ti-monitor-card/`; bug fixes and extensions belong there. `scripts/publish.sh` copies
the finished file and sets the tag.

## License

Released under the [MIT License](LICENSE).

---

<p align="center">
  <sub><a href="https://jimmybones.de">jimmybones.de</a> · <a href="https://github.com/JImmyB0nes">More projects by JImmyB0nes</a></sub>
</p>
