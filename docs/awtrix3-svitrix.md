# Blueprints for AWTRIX 3 / SVITRIX

## English

Variant for displays running **AWTRIX 3** or **SVITRIX**. For **AWTRIX NG** use the [separate guide](awtrix-ng-compact.md).

## Requirements

- Home Assistant with blueprint support and the MQTT integration
- Ulanzi TC001 (or compatible) with AWTRIX 3 / SVITRIX, connected to the same MQTT broker as Home Assistant
- The icons used by the blueprints, installed on the display. They are LaMetric icon IDs and are listed in each blueprint's description.

## Installation

1. Install the required icons on the display with the icon downloader in the AWTRIX 3 web UI. Search by the numeric icon IDs listed below.
2. Import the blueprint with the button below, then create an automation from it.
3. Select your display(s) and sensors. Solar and grid power must be in watts; battery charge must be in percent. Check each blueprint's sign convention before saving.
4. Adjust thresholds and display position if needed. Position `0` leaves the app in automatic order.

## Blueprints

### Solar Power Monitor

[![Import Solar Power Monitor V1.0](https://img.shields.io/badge/Import-Solar%20Power%20V1.0-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix3-svitrix%2Fsolar_power.yaml)

Shows solar production in W or kW. Install icons 54156 (high), 50557 (medium) and 50546 (low or zero) on the display. The sensor value is treated as positive production.
V1.0 fixes the previous file, which used an AWTRIX NG topic and was not compatible with AWTRIX 3 / SVITRIX. Re-import it and create a new automation; the previous automation cannot be reused.

| Color | Meaning |
|---|---|
| 🟢 green | high production (above high threshold; icon 54156) |
| ⚪ white | medium production (icon 50557) |
| 🟠 orange | low or zero production (icon 50546) |

Options: hide at 0 W, night-time filter, display position.

<img src="../assets/awtrix3-svitrix/solar_power_screen.png" width="260" alt="Solar Power Monitor / Solarleistungsanzeige auf AWTRIX 3">

### Solar Battery Status

[![Import Solar Battery Status V1.0](https://img.shields.io/badge/Import-Solar%20Battery%20V1.0-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix3-svitrix%2Fsolar_battery.yaml)

Shows battery charge in % with a color-coded icon and progress bar. Install icons 6358 (full), 6356 (medium) and 6354 (low).

| Color | Meaning |
|---|---|
| 🟢 green | high charge (above high threshold) |
| 🟡 yellow | medium charge |
| 🔴 red | low charge (at or below low threshold) |

Optional power sensor: the progress bar turns green when charging, orange when discharging and white when idle. Without it the bar uses the state color.

<img src="../assets/awtrix3-svitrix/solar_battery_screen.png" width="260" alt="Solar Battery Status / Batteriestatus auf AWTRIX 3">

### Grid Power Flow Monitor

[![Import Grid Power Flow Monitor V1.0](https://img.shields.io/badge/Import-Grid%20Power%20V1.0-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix3-svitrix%2Fgrid_power.yaml)

Shows grid power with a neutral zone around 0 W. The sensor must be positive for import and negative for export. Install icons 71129 (export), 71130 (import) and 71132 (neutral).

| Color | Meaning |
|---|---|
| 🟢 green | export (feed-in) |
| ⚪ white | neutral (within tolerance) |
| 🟠 orange | import (draw from grid) |

<img src="../assets/awtrix3-svitrix/grid_power_screen.png" width="260" alt="Grid Power Flow Monitor / Netzleistungsanzeige auf AWTRIX 3">

## Deutsch

Diese Blueprints sind für Displays mit **AWTRIX 3** oder **SVITRIX** gedacht.
Verwende für AWTRIX NG die [separate Anleitung](awtrix-ng-compact.md).

### Voraussetzungen

- Home Assistant mit Blueprint-Unterstützung und aktivierter MQTT-Integration.
- Ulanzi TC001 oder kompatibles Display mit AWTRIX 3 / SVITRIX.
- Display und Home Assistant müssen mit demselben MQTT-Broker verbunden sein.
- Sensoren für Solarleistung und Netzleistung in Watt sowie Batteriestand in
  Prozent.

### Installation

1. Installiere die benötigten Icons mit dem Icon-Downloader der AWTRIX-3-
   Weboberfläche. Suche nach den unten aufgeführten numerischen Icon-IDs.
2. Klicke beim gewünschten Blueprint auf **Import**, bestätige den Import in
   Home Assistant und erstelle eine Automation daraus.
3. Wähle dein Display und die passenden Sensoren. Solar- und Netzleistung
   müssen Watt, der Batterieladestand Prozent melden. Prüfe vor dem Speichern
   die jeweilige Vorzeichenkonvention.
4. Passe bei Bedarf Schwellenwerte und Displayposition an. Die Position `0`
   überlässt die Reihenfolge dem Display.

### Solar Power Monitor V1.0

Zeigt die Solarerzeugung in W und ab 1000 W in kW. Installiere die Icons
54156 für hohe Leistung, 50557 für mittlere Leistung und 50546 für niedrige
oder keine Leistung. Der Sensorwert wird als positive Solarerzeugung
interpretiert. Schwellenwerte und Ausblendzeiten können in den Eingaben
eingestellt werden. Die App heißt `solar_power`.

V1.0 korrigiert die vorherige Datei, die ein AWTRIX-NG-Topic verwendete und
mit AWTRIX 3 / SVITRIX nicht kompatibel war. Importiere sie erneut und erstelle
eine neue Automation; die alte Automation kann nicht weiterverwendet werden.

### Solar Battery Status V1.0

Zeigt den Batterieladestand in Prozent. Installiere Icon 6358 für hohen,
6356 für mittleren und 6354 für niedrigen Ladestand. Die Schwellenwerte sind
einstellbar. Ein optionaler Batterieleistungssensor färbt den Balken beim
Laden grün, beim Entladen orange und im Ruhezustand weiß. Positiv bedeutet
Laden, negativ Entladen. Die App heißt `solar_battery`.

### Grid Power Flow Monitor V1.0

Zeigt Netzleistung in W und ab 1000 W in kW. Der Netzsensor muss positiv bei
Netzbezug und negativ bei Einspeisung sein. Installiere Icon 71129 für
Einspeisung, 71130 für Netzbezug und 71132 für neutralen Stromfluss. Werte
innerhalb der Toleranz um 0 W werden als neutral dargestellt. Die App heißt
`grid_power`.

### Fehlerbehebung

- **Die Werte erscheinen nicht:** Prüfe, ob das Display online und mit
  demselben MQTT-Broker wie Home Assistant verbunden ist.
- **Ein Icon fehlt oder ist falsch:** Prüfe, ob die numerische Icon-ID auf dem
  Display installiert ist.
- **Netzfluss wird verkehrt herum angezeigt:** Der Netzsensor muss bei Bezug
  positiv und bei Einspeisung negativ sein. Falls nötig, verwende einen
  Template-Sensor, der das Vorzeichen umkehrt.