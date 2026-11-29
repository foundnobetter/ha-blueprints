# AWTRIX NG Blueprints for TC002

## English

The TC002 dashboard uses the full **52 × 16 pixel** display. Unlike the
compact-display blueprints, it is rendered by an AWTRIX NG script stored and
run on the TC002. Home Assistant sends sensor data; it does not send animation
frames.

## Requirements

- Home Assistant with MQTT integration and the **Sun integration** enabled
- A configured Home Assistant location so `sun.sun` provides sun elevation
- TC002 running AWTRIX NG, connected to the same MQTT broker as Home Assistant
- Solar and grid power sensors; battery level and power sensors when storage is
  enabled

## Home Energy Dashboard

Current version: **V1.3**

[![Import Home Energy Dashboard V1.3](https://img.shields.io/badge/Import-Energy%20Dashboard%20V1.3-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Ftc002%2Fenergy_dashboard.yaml)

### Installation

1. In the AWTRIX NG web interface, open **Scripts**, press **+**, and name
   the app `Energy Dashboard`.
2. Replace the editor contents with
   [`scripts/awtrix-ng/tc002/energy_dashboard.be`](../scripts/awtrix-ng/tc002/energy_dashboard.be)
   and press **Save**.
3. Set **MQTT data topic** in the script settings to the topic you will use in
   Home Assistant. The default is
   `ha_blueprints/tc002/energy_dashboard`.
4. Press **Show on the clock** once to add the saved script to the app
   rotation. See the official [AWTRIX NG scripting
   guide](https://blueforcer.github.io/awtrix-ng/tc002/guides/scripting/).
5. Import this blueprint and create an automation. Select the same data topic,
   your solar and grid sensors, and—when using storage—the battery level and
   battery power sensors. Without storage, enable **I have no PV storage**.
6. Save and enable the automation.

The MQTT topic in the script and automation must match exactly. The retained
message lets the display recover the latest sensor values after a script or
device restart.

### Sensors and calculation

- **Solar power (W):** production; negative readings are treated as positive.
- **Grid power (W):** positive means import; negative means export.
- **Battery level (%):** charge level, clamped to 0–100%; used for the battery
  graphic and percentage only.
- **Battery power (W):** positive means charging; negative means discharging.

House consumption is **PV + grid − battery power** with storage, and **PV +
grid** without storage. Solar and grid readings are required; battery power is
also required for a valid house value when storage is enabled. Missing or
invalid readings display `--`. A negative calculated house value displays
`ERR`, indicating inconsistent sensor signs or readings.

Power values use one consistent format: whole watts below 999.5 W, one decimal
in kW below 9.95 kW, and whole kW from 9.95 kW. Rounding is commercial
(half away from zero).

### Layout and animation

The house is centered, solar is at upper left, the optional battery is at
lower left, and grid is at the right. A sun or crescent moon reflects
astronomical day/night from `sun.sun`; solar production changes the sun's
intensity and rays. House, windows, door, pole and grass follow a coordinated
day, twilight and night palette.

Energy-flow particles are animated locally by the TC002 script. The display
draws at its own frame rate (about 40 frames per second while the script is
shown); Home Assistant publishes only when an input sensor or `sun.sun`
changes, plus a one-minute heartbeat. This keeps smooth animation independent
of sensor update frequency. Grid power is shown as a magnitude: coral flow
toward the house means import, while green flow away from it means export.

## Deutsch

Das TC002-Dashboard nutzt die vollständige Auflösung von **52 × 16 Pixeln**.
Anders als die Blueprints für kompakte Displays wird es von einem AWTRIX-NG-
Skript gezeichnet, das auf dem TC002 gespeichert ist und dort läuft. Home
Assistant sendet Sensordaten, keine Animationsbilder.

### Voraussetzungen

- Home Assistant mit MQTT-Integration und aktivierter **Sun-Integration**
- Ein eingerichteter Standort in Home Assistant, damit `sun.sun` die
  Sonnenhöhe liefert
- TC002 mit AWTRIX NG, verbunden mit demselben MQTT-Broker wie Home Assistant
- Solar- und Netzsensor; mit Speicher zusätzlich Batterie-Ladezustand und
  Batterieleistung

### Installation

1. Öffne in der AWTRIX-NG-Weboberfläche **Scripts**, drücke **+** und nenne
   die App `Energy Dashboard`.
2. Ersetze den Editorinhalt durch
   [`scripts/awtrix-ng/tc002/energy_dashboard.be`](../scripts/awtrix-ng/tc002/energy_dashboard.be)
   und drücke **Save**.
3. Stelle in den Skripteinstellungen unter **MQTT data topic** dasselbe Topic
   ein, das du in Home Assistant verwendest. Standard:
   `ha_blueprints/tc002/energy_dashboard`.
4. Drücke einmal **Show on the clock**, damit das gespeicherte Skript in der
   App-Rotation erscheint. Siehe die offizielle [AWTRIX-NG-
   Skriptanleitung](https://blueforcer.github.io/awtrix-ng/tc002/guides/scripting/).
5. Importiere diesen Blueprint und erstelle eine Automation. Wähle dasselbe
   Datentopic sowie Solar- und Netzsensor aus. Mit Speicher wählst du außerdem
   Batterie-Ladezustand und Batterieleistung; ohne Speicher aktivierst du
   **Ich habe keinen Speicher**.
6. Speichere und aktiviere die Automation.

Das MQTT-Topic im Skript und in der Automation muss exakt übereinstimmen. Die
retained Nachricht stellt den letzten Sensorstand nach einem Skript- oder
Geräteneustart wieder her.

### Sensoren und Berechnung

- **Solarleistung (W):** Erzeugung; negative Werte werden als positiv behandelt.
- **Netzleistung (W):** positiv bedeutet Strombezug, negativ Einspeisung.
- **Batteriestand (%):** Ladezustand, auf 0–100 % begrenzt; steuert nur
  Batterieanzeige und Prozentwert.
- **Batterieleistung (W):** positiv bedeutet Laden, negativ Entladen.

Der Hausverbrauch ist mit Speicher **PV + Netz − Batterieleistung**, ohne
Speicher **PV + Netz**. Solar- und Netzsensor sind erforderlich; mit Speicher
wird für einen gültigen Hauswert auch die Batterieleistung benötigt. Fehlende
oder ungültige Werte werden als `--` angezeigt. Ein negativer berechneter
Hauswert erscheint als `ERR` und weist auf widersprüchliche Vorzeichen oder
Messwerte hin.

Leistungswerte werden einheitlich formatiert: ganze Watt unter 999,5 W, eine
Nachkommastelle in kW unter 9,95 kW und ganze kW ab 9,95 kW. Es wird
kaufmännisch gerundet.

### Layout und Animation

Das Haus steht mittig, Solar oben links, die optionale Batterie unten links
und das Netz rechts. `sun.sun` bestimmt anhand des astronomischen Tageslaufs,
ob Sonne oder Mondsichel erscheint. Die Solarleistung steuert Intensität und
Strahlen der Sonne. Haus, Fenster, Tür, Mast und Gras verwenden abgestimmte
Tag-, Dämmerungs- und Nachtfarben.

Die Energieflüsse werden lokal vom Skript auf dem TC002 animiert. Das Display
zeichnet mit seiner eigenen Bildrate (etwa 40 Bilder pro Sekunde, solange das
Skript angezeigt wird). Home Assistant veröffentlicht nur bei Änderung eines
Eingangssensors oder von `sun.sun` sowie zusätzlich einen Heartbeat pro
Minute. So bleibt die Animation unabhängig von der Aktualisierungsrate der
Sensoren flüssig. Die Netzleistung wird als Betrag angezeigt: Korallfarbene
Bewegung zum Haus bedeutet Netzbezug, grüne Bewegung vom Haus weg bedeutet
Einspeisung.

Weitere technische Informationen zum TC002-Raster stehen in der offiziellen
[AWTRIX-NG-Layout-Dokumentation](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).
