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

Current version: **V1.8**
Dashboard script: **V1.7**

[![Import Home Energy Dashboard V1.8](https://img.shields.io/badge/Import-Energy%20Dashboard%20V1.8-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Ftc002%2Fenergy_dashboard.yaml)

### Installation

1. In the AWTRIX NG web interface, open **Scripts**, press **+**, and name
   the app `EnergyDashboard`.
2. Replace the editor contents with
   [`scripts/awtrix-ng/tc002/energy_dashboard.be`](../scripts/awtrix-ng/tc002/energy_dashboard.be)
   and press **Save**.
3. Open **Apps**, click the gear next to `EnergyDashboard`, set **MQTT data
   topic** to `ha_blueprints/tc002/energy_dashboard`, and save.
4. Return to **Scripts** and press **Show on the clock** to add the app to the
   rotation. See the official [AWTRIX NG scripting
   guide](https://blueforcer.github.io/awtrix-ng/tc002/guides/scripting/).
5. Import this blueprint and create an automation. Select the same data topic,
   your solar and grid sensors, and—when using storage—the battery level and
   battery power sensors. Without storage, enable **I have no PV storage**.
6. Save and enable the automation.

The MQTT topic in the script settings and automation must match exactly. The
MQTT broker keeps the last snapshot (a retained message), so the display can
recover sensor values after a restart.

If the script is already installed, replace its editor contents with the
current file above and press **Save** to get the latest display hints. Saving
keeps the existing topic setting.

### Messages and troubleshooting

- **`HA DATEN` / `FEHLEN`:** the script has not received sensor data yet, or
  has received no update for three minutes. Check that the Home Assistant
  automation is enabled, MQTT is connected, and both topics match.
- **No dashboard app at all:** the script is not installed, has not been saved,
  or has not been added to the app rotation with **Show on the clock**. The
  blueprint only sends data; without the script there is nothing on the TC002
  that can display a warning or detect the missing script. MQTT can still store
  the data even when no script is listening. If AWTRIX shows a red `ERR:`
  screen, open **Scripts** to see the script error.
- **`PV?`, `NETZ?`, `AKKU?` or `BAT?`:** the corresponding sensor value is
  missing or unavailable. `AKKU?` means battery charge; `BAT?` means battery
  power, which is needed to calculate house consumption when storage is enabled.
- **`?` instead of the sun/moon:** `sun.sun` is missing or has no elevation.
  Enable the Sun integration and set the Home Assistant location.
- **`ERR`:** the calculated house consumption is negative. Check the sensor
  signs and readings.

### Sensors and calculation

- **Solar power (W):** production; negative readings are treated as positive.
- **Grid power (W):** positive means import; negative means export.
- **Battery level (%):** charge level, clamped to 0–100%; used for the battery
  graphic and percentage only.
- **Battery power (W):** positive means charging; negative means discharging.

House consumption is **PV + grid − battery power** with storage, and **PV +
grid** without storage. Solar and grid readings are required; battery power is
also required for a valid house value when storage is enabled. Missing or
invalid readings have a short marker on the display: `PV?` for solar,
`NETZ?` for grid, `AKKU?` for battery level and `BAT?` for battery power. A
negative calculated house value displays `ERR`, indicating inconsistent
sensor signs or readings.

Power values use one consistent format: whole watts below 999.5 W, one decimal
in kW below 9.95 kW, and whole kW from 9.95 kW. Rounding is commercial
(half away from zero).

### Demo scenarios

Demo mode is off by default. With it off, live sensors are used. With it on,
save the automation after choosing a preset: Home Assistant publishes the
selected values when automations reload, without a manual run. Live sensor
changes are ignored. If no reload happens, the next one-minute heartbeat sends
the preset. Demo cases use fixed thresholds so their colors and flows are
predictable.

| Scenario | PV (W) | Grid (W) | Battery power (W) | Charge | Sun elevation | House (W) |
|---|---:|---:|---:|---:|---:|---:|
| Sunny day, charging, 500 W house load | 6000 | 0 | +5500 | 70% | 45° | 500 |
| Sunny day, exporting to grid | 5000 | -2800 | 0 | 100% | 40° | 2200 |
| Twilight, battery discharging | 300 | +500 | -700 | 35% | 0° | 1500 |
| Night, grid import and battery discharge | 0 | +1000 | -500 | 25% | -20° | 1500 |
| Sunny day without storage | 900 | +400 | — | — | 25° | 1300 |

With storage, house load is PV + grid − battery power. Without storage, it is
PV + grid. Battery power is positive while charging and negative while
discharging.

### Layout and animation

The house is centered, solar is at upper left, the optional battery is at
lower left, and grid is at the right. A sun or crescent moon reflects
astronomical day/night from `sun.sun`; solar production changes the sun's
color. It is a filled quarter-circle in the upper-left corner, with no rays.
During day and twilight, windows and door stay dark and static; their subtle
lighting animation runs only at night. House, pole and grass follow a
coordinated day, twilight and night palette.

Energy-flow particles are animated locally by the TC002 script. The display
draws at its own frame rate (about 40 frames per second while the script is
shown); Home Assistant publishes when an input sensor or `sun.sun` changes,
after automations reload, and on a one-minute heartbeat. Flow dots move one
pixel every 150 ms, remain within the line, and have gaps between them. The
solar panel highlight advances every 600 ms, half as fast as before.
This keeps smooth animation independent of sensor update frequency. Grid
power is shown as a magnitude:
coral flow toward the house means import, while green flow away from it means
export.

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
   die App `EnergyDashboard`.
2. Ersetze den Editorinhalt durch
   [`scripts/awtrix-ng/tc002/energy_dashboard.be`](../scripts/awtrix-ng/tc002/energy_dashboard.be)
   und drücke **Save**.
3. Öffne **Apps**, klicke beim Eintrag `EnergyDashboard` auf das Zahnrad,
   trage unter **MQTT data topic** `ha_blueprints/tc002/energy_dashboard` ein
   und speichere.
4. Gehe zurück zu **Scripts** und drücke **Show on the clock**, damit die App
   in der Rotation erscheint. Siehe die offizielle [AWTRIX-NG-
   Skriptanleitung](https://blueforcer.github.io/awtrix-ng/tc002/guides/scripting/).
5. Importiere diesen Blueprint und erstelle eine Automation. Wähle dasselbe
   Datentopic sowie Solar- und Netzsensor aus. Mit Speicher wählst du außerdem
   Batterie-Ladezustand und Batterieleistung; ohne Speicher aktivierst du
   **Ich habe keinen Speicher**.
6. Speichere und aktiviere die Automation.

Das MQTT-Topic in den Skripteinstellungen und in der Automation muss exakt
übereinstimmen. Der MQTT-Broker speichert den letzten Stand (retained
Nachricht), damit das Display nach einem Neustart wieder Sensordaten erhält.

Ist das Skript bereits installiert, ersetze seinen Editorinhalt durch die
aktuelle Datei und drücke **Save**, um die neuen Displayhinweise zu erhalten.
Beim Speichern bleibt die vorhandene Topic-Einstellung erhalten.

### Meldungen und Fehlerbehebung

- **`HA DATEN` / `FEHLEN`:** Das Skript hat noch keine Sensordaten erhalten
  oder seit drei Minuten keine Aktualisierung mehr. Prüfe, ob die Automation
  in Home Assistant aktiviert ist, MQTT verbunden ist und beide Topics
  übereinstimmen.
- **Die Dashboard-App fehlt vollständig:** Das Skript wurde nicht installiert
  oder gespeichert oder noch nicht mit **Show on the clock** zur App-Rotation
  hinzugefügt. Der Blueprint sendet nur Daten. Ohne Skript kann auf dem TC002
  nichts einen Hinweis anzeigen oder das fehlende Skript erkennen. MQTT kann
  die Daten trotzdem speichern, auch wenn kein Skript sie empfängt. Zeigt
  AWTRIX einen roten `ERR:`-Bildschirm, findest du den Skriptfehler unter
  **Scripts**.
- **`PV?`, `NETZ?`, `AKKU?` oder `BAT?`:** Der zugehörige Sensorwert fehlt oder
  ist nicht verfügbar. `AKKU?` betrifft den Batteriestand; `BAT?` die
  Batterieleistung, die mit Speicher für die Berechnung des Hausverbrauchs
  benötigt wird.
- **`?` statt Sonne/Mond:** `sun.sun` fehlt oder liefert keine Sonnenhöhe.
  Aktiviere die Sun-Integration und richte den Home-Assistant-Standort ein.
- **`ERR`:** Der berechnete Hausverbrauch ist negativ. Prüfe Vorzeichen und
  Werte der Sensoren.

### Sensoren und Berechnung

- **Solarleistung (W):** Erzeugung; negative Werte werden als positiv behandelt.
- **Netzleistung (W):** positiv bedeutet Strombezug, negativ Einspeisung.
- **Batteriestand (%):** Ladezustand, auf 0–100 % begrenzt; steuert nur
  Batterieanzeige und Prozentwert.
- **Batterieleistung (W):** positiv bedeutet Laden, negativ Entladen.

Der Hausverbrauch ist mit Speicher **PV + Netz − Batterieleistung**, ohne
Speicher **PV + Netz**. Solar- und Netzsensor sind erforderlich; mit Speicher
wird für einen gültigen Hauswert auch die Batterieleistung benötigt. Fehlende
oder ungültige Werte haben kurze Hinweise auf dem Display: `PV?` für Solar,
`NETZ?` für Netz, `AKKU?` für Batteriestand und `BAT?` für Batterieleistung.
Ein negativer berechneter Hauswert erscheint als `ERR` und weist auf
widersprüchliche Vorzeichen oder Messwerte hin.

Leistungswerte werden einheitlich formatiert: ganze Watt unter 999,5 W, eine
Nachkommastelle in kW unter 9,95 kW und ganze kW ab 9,95 kW. Es wird
kaufmännisch gerundet.

### Demo-Szenarien

Der Demo-Modus ist standardmäßig aus. Dann werden Live-Sensoren verwendet.
Ist er eingeschaltet, speichere die Automation nach der Szenarioauswahl:
Home Assistant sendet die gewählten Werte beim Neuladen der Automationen,
ohne dass du sie manuell auslösen musst. Änderungen der Live-Sensoren werden
ignoriert. Falls kein Neuladen erfolgt, sendet der nächste Minuten-Heartbeat
das Szenario. Feste Schwellenwerte sorgen für vorhersehbare Farben und
Energieflüsse.

| Szenario | PV (W) | Netz (W) | Batterieleistung (W) | Ladung | Sonnenhöhe | Haus (W) |
|---|---:|---:|---:|---:|---:|---:|
| Sonnentag, Laden, 500 W Hausverbrauch | 6000 | 0 | +5500 | 70 % | 45° | 500 |
| Sonnentag, Einspeisung ins Netz | 5000 | -2800 | 0 | 100 % | 40° | 2200 |
| Dämmerung, Speicher entlädt | 300 | +500 | -700 | 35 % | 0° | 1500 |
| Nacht, Netzbezug und Speicherentladung | 0 | +1000 | -500 | 25 % | -20° | 1500 |
| Sonnentag ohne Speicher | 900 | +400 | — | — | 25° | 1300 |

Mit Speicher gilt: Hausverbrauch = PV + Netz − Batterieleistung. Ohne Speicher
gilt: PV + Netz. Positive Batterieleistung bedeutet Laden, negative Entladen.

### Layout und Animation

Das Haus steht mittig, Solar oben links, die optionale Batterie unten links
und das Netz rechts. `sun.sun` bestimmt anhand des astronomischen Tageslaufs,
ob Sonne oder Mondsichel erscheint. Die Sonne ist ein gefüllter Viertelkreis
ohne Strahlen in der linken oberen Ecke. Fenster und Tür bleiben tagsüber und
bei Dämmerung dunkel und statisch; nur nachts werden sie dezent animiert.
Haus, Mast und Gras verwenden abgestimmte Tag-, Dämmerungs- und Nachtfarben.

Die Energieflüsse werden lokal vom Skript auf dem TC002 animiert. Das Display
zeichnet mit seiner eigenen Bildrate (etwa 40 Bilder pro Sekunde, solange das
Skript angezeigt wird). Die Flusspunkte bewegen sich alle 150 ms, bleiben
innerhalb der Linie und haben Zwischenräume. Die Markierung auf den
Solarmodulen wechselt alle 600 ms und damit halb so schnell wie zuvor.
Home Assistant veröffentlicht bei Änderung eines Eingangssensors oder von
`sun.sun`, nach dem Neuladen der Automationen und zusätzlich per Heartbeat
einmal pro Minute. So bleibt die Animation unabhängig von der
Aktualisierungsrate der Sensoren flüssig. Die Netzleistung wird als Betrag
angezeigt: Korallfarbene Bewegung
zum Haus bedeutet Netzbezug, grüne Bewegung vom Haus weg bedeutet Einspeisung.

Weitere technische Informationen zum TC002-Raster stehen in der offiziellen
[AWTRIX-NG-Layout-Dokumentation](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).
