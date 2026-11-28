# Blueprints for AWTRIX NG

## English

Variant for compact displays running **[AWTRIX NG](https://github.com/Blueforcer/awtrix-ng)**, such as the Ulanzi TC001. For AWTRIX 3 / SVITRIX use the [separate guide](awtrix3-svitrix.md).

For the full-resolution Ulanzi TC002 energy dashboard, see the [TC002 guide](awtrix-ng-tc002.md).

## Requirements

- Home Assistant with blueprint support and the MQTT integration
- Ulanzi TC001 (or compatible) with AWTRIX NG, MQTT and Home Assistant discovery enabled in the AWTRIX NG settings
- The display shows up in Home Assistant with its `mqtt_prefix` sensor (the blueprints use it to find the MQTT topic)
- The icons from the AWTRIX Hub (see below)

## Installation

1. **Install the icons** from the [AWTRIX Hub](https://awtrix.de/icons): open the icon, sign in and click **Send to AWTRIX**. Alternatively use **Icons -> Add -> Open icon gallery** in the display's web UI.

   | Blueprint | Hub search | Icon names (fixed) |
   |---|---|---|
   | Solar Power Monitor | `solar-roof` | `solar-roof-high`, `solar-roof-mid`, `solar-roof-low`, `solar-roof-night` |
   | Solar Battery Status | `bat` | `bat00`, `bat20`, `bat40`, `bat60`, `bat80`, `bat100` |
   | Grid Power Flow Monitor | `grid` | `grid-export`, `grid-neutral`, `grid-import` |

   The icon name is the file name without extension and is case-sensitive. AWTRIX itself never downloads icons from the internet.
2. **Import the blueprint** with the button below and create an automation from it.
3. **Select your display(s) and sensors.**
4. **Set the app order once** on the display (web UI). The apps are named `solar_power`, `solar_battery` and `grid_power`.

## Blueprints

### Ulanzi TC002

The [Home Energy Dashboard](awtrix-ng-tc002.md) combines solar production, grid
import/export and battery charge in one full-resolution 52 × 16 layout.

### Solar Power Monitor

[![Import Solar Power Monitor V1.0](https://img.shields.io/badge/Import-Solar%20Power%20V1.0%20%28NG%29-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Fcompact%2Fsolar_power.yaml)

Shows the current solar production in W (kW above 1000 W) with an animated icon.

| Production | Icon | Color |
|---|---|---|
| above high threshold (default 400 W) | `solar-roof-high` | green |
| above low threshold (default 100 W) | `solar-roof-mid` | yellow |
| above 0 W | `solar-roof-low` | orange |
| 0 W | `solar-roof-night` | gray |

Options: remove the app at 0 W, or during a night window (may cross midnight, start = end disables it). Updated on every sensor change and every 5 minutes; the app disappears after 6 minutes without an update.

<img src="../assets/awtrix-ng/compact/solar_power_screen.png" width="260" alt="Solar Power Monitor / Solarleistungsanzeige auf AWTRIX NG">

### Solar Battery Status

[![Import Solar Battery Status V1.0](https://img.shields.io/badge/Import-Solar%20Battery%20V1.0%20%28NG%29-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Fcompact%2Fsolar_battery.yaml)

Shows the battery charge in % with an icon in 20 % steps (rounded to the nearest step), step-colored text from red to green and a progress bar with the exact level.

Optional power sensor: the progress bar is green when charging, orange when discharging and white when idle (tolerance default 5 W). Without it the bar uses the text color. Updated on every sensor change and every 5 minutes; the app disappears after 6 minutes without an update.

<img src="../assets/awtrix-ng/compact/solar_battery_screen.png" width="260" alt="Solar Battery Status / Batteriestatus auf AWTRIX NG">

### Grid Power Flow Monitor

[![Import Grid Power Flow Monitor V1.0](https://img.shields.io/badge/Import-Grid%20Power%20V1.0%20%28NG%29-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Fcompact%2Fgrid_power.yaml)

Shows the grid power flow in W (kW above 1000 W). The icon animation shows the direction of the flow.

| Grid power | Icon | Color |
|---|---|---|
| export (below -tolerance) | `grid-export` | green |
| neutral (within +/- tolerance, default 20 W) | `grid-neutral` | white |
| import (above +tolerance) | `grid-import` | orange |

The sensor must be positive for import and negative for export. If yours is the other way round, use a template sensor with the sign flipped. Updated on every sensor change and every 30 seconds; the app disappears after 2 minutes without an update.

<img src="../assets/awtrix-ng/compact/grid_power_screen.png" width="260" alt="Grid Power Flow Monitor / Netzleistungsanzeige auf AWTRIX NG">

## Migrating from AWTRIX 3 / SVITRIX

- The blueprints are separate files. Import the NG blueprints and create new automations; the old ones publish to `custom/...`, which AWTRIX NG does not use.
- Icons are named instead of numbered (see table above).
- The display position is no longer part of the payload. Set the app order once on the display.

## Troubleshooting

- **Nothing on the display:** check in an MQTT client that messages arrive on `<prefix>/cmd/apps/pushed/<app>`. The answer on `<prefix>/cmd/apps/pushed/<app>/result` shows `ok` or the validation error.
- **Topic starts with `unavailable`:** the `mqtt_prefix` sensor of the display is not available. Check that the display is online and discovery is enabled.
- **Text but no icon:** the icon is not installed on the display, or its name differs (case-sensitive).

## Deutsch

Diese Blueprints sind für kompakte Displays wie den Ulanzi TC001 mit
**[AWTRIX NG](https://github.com/Blueforcer/awtrix-ng)** gedacht. Verwende
die [separate Anleitung](awtrix3-svitrix.md) für AWTRIX 3 / SVITRIX und die
[TC002-Anleitung](awtrix-ng-tc002.md) für das vollauflösende Energie-Dashboard.

### Voraussetzungen

- Home Assistant mit Blueprint-Unterstützung und aktivierter MQTT-Integration.
- Ulanzi TC001 oder kompatibles Display mit AWTRIX NG.
- MQTT und Home-Assistant-Discovery müssen in den AWTRIX-NG-Einstellungen
  aktiviert sein. Das Display muss in Home Assistant mit einem `mqtt_prefix`-
  Sensor erscheinen.

### Installation

1. **Icons installieren:** Öffne die [AWTRIX Hub Icon-Galerie](https://awtrix.de/icons),
   suche nach den in der Tabelle genannten Icon-Gruppen, melde dich an und
   klicke auf **Send to AWTRIX**. Alternativ kannst du in der Weboberfläche des
   Displays **Icons -> Add -> Open icon gallery** verwenden.
2. Klicke beim gewünschten Blueprint auf **Import**, bestätige den Import in
   Home Assistant und erstelle anschließend über **Automation erstellen**
   eine Automation.
3. Wähle das Display und den passenden Leistungssensor aus. Sensorwerte müssen
   in Watt gemeldet werden; prüfe vor dem Speichern die im Formular
   beschriebenen Vorzeichen.
4. Sortiere die Apps einmalig in der Weboberfläche des Displays. Die App-Namen
   sind `solar_power`, `solar_battery` und `grid_power`.

Die Icon-Namen entsprechen dem Dateinamen ohne Dateiendung und unterscheiden
Groß- und Kleinschreibung. AWTRIX lädt Icons nicht selbst aus dem Internet
herunter.

| Blueprint | Suche im Hub | Benötigte Icon-Namen |
|---|---|---|
| Solar Power Monitor | `solar-roof` | `solar-roof-high`, `solar-roof-mid`, `solar-roof-low`, `solar-roof-night` |
| Solar Battery Status | `bat` | `bat00`, `bat20`, `bat40`, `bat60`, `bat80`, `bat100` |
| Grid Power Flow Monitor | `grid` | `grid-export`, `grid-neutral`, `grid-import` |

### Solar Power Monitor V1.0

Zeigt die Solarerzeugung in W und ab 1000 W in kW. Das Icon wechselt je nach
Schwelle zwischen grün (hoch), gelb (mittel), orange (niedrig) und grau bei
0 W. Optional kann die App bei 0 W oder während eines Nachtzeitraums
ausgeblendet werden. Die App aktualisiert sich bei Sensoränderungen und alle
fünf Minuten und läuft nach sechs Minuten ohne Aktualisierung ab.

### Solar Battery Status V1.0

Zeigt den Batterieladestand in Prozent. Icon und Textfarbe werden auf
20-%-Stufen gerundet; der Balken zeigt den genauen Wert. Der optionale
Batterieleistungssensor muss positiv beim Laden und negativ beim Entladen
sein. Innerhalb der eingestellten Leistungstoleranz gilt die Batterie als
inaktiv. Der Sensor aktualisiert sich bei Änderungen und alle fünf Minuten;
die App läuft nach sechs Minuten ohne Aktualisierung ab.

### Grid Power Flow Monitor V1.0

Zeigt Netzleistung in W und ab 1000 W in kW. Der Sensor muss positiv bei
Netzbezug und negativ bei Einspeisung sein. Falls dein Sensor das umgekehrt
meldet, verwende einen Template-Sensor, der das Vorzeichen umkehrt. Innerhalb
der Neutral-Toleranz wird der Stromfluss als neutral dargestellt. Aktualisiert
wird bei Sensoränderungen und alle 30 Sekunden; die App läuft nach zwei
Minuten ohne Aktualisierung ab.

### Fehlerbehebung

- **Auf dem Display erscheint nichts:** Prüfe mit einem MQTT-Client, ob
  Nachrichten an `<prefix>/cmd/apps/pushed/<app>` ankommen. Die Antwort unter
  `<prefix>/cmd/apps/pushed/<app>/result` enthält `ok` oder eine Fehlermeldung.
- **Das Topic beginnt mit `unavailable`:** Der `mqtt_prefix`-Sensor ist nicht
  verfügbar. Prüfe, ob das Display online und die Discovery aktiviert ist.
- **Text erscheint, Icon fehlt:** Installiere das Icon oder prüfe die
  Schreibweise des Namens einschließlich Groß-/Kleinschreibung.