# AWTRIX NG Blueprints for TC002

## English

The TC002 layout uses **52 × 16 pixels (832 pixels total)**. AWTRIX NG layouts
and drawing commands address this full grid directly. The energy dashboard has
no quadrant dividers or scrolling text: the house fills the center, the battery
is at lower left, and the power pole is at right.

## Requirements

- Home Assistant with the MQTT integration and a configured location for `sun.sun`
- TC002 running AWTRIX NG, connected to the same MQTT broker with Home Assistant discovery enabled
- Solar power, grid power, battery level and battery power sensors

## Home Energy Dashboard

Current version: **V1.0**

[![Import Home Energy Dashboard V1.0](https://img.shields.io/badge/Import-Energy%20Dashboard%20V1.0-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Ftc002%2Fenergy_dashboard.yaml)

Select the TC002 and the four sensors:

- **Solar power (W):** drives the solar value and animation; required for house consumption.
- **Grid power (W):** positive means import, negative means export; required for house consumption.
- **Battery level (%):** controls battery fill, color and percentage only. It is not part of the consumption calculation.
- **Battery power (W):** positive means charging, negative means discharging. It animates battery flow and is required for house consumption.

House consumption is calculated as **PV + grid − battery power**. A valid PV,
grid and battery power reading are all required; if one is missing or invalid,
the value displays `--`. Power sensors must report watts. Battery-level
readings are clamped to 0–100%.

The four values align in two rows: PV and house consumption share the upper
row; battery percentage and grid power share the lower row. The solar value
is left-aligned with the battery percentage when PV is zero. With production,
it is right-aligned in the same fixed box so longer values grow to the left.
The house-consumption value sits above the grid value. The grid line and its
moving flow pixels share the battery line's height. All values use static boxes
and do not scroll.

At exactly 0 W, the solar symbol is a moon. As production rises above zero, an
orange sun rises in stages; at the configured high threshold it becomes a full
yellow sun. The threshold settings default to 1,000 W for the middle sunrise
stage and 10,000 W for the full sun; their maximums are 10,000 W and 20,000 W.
Multiple sun-colored pixels move across the dark gray roof panels while
producing power.

The battery graphic fills according to charge and changes from red below 25%,
to yellow from 25% through 59%, and green at 60% or higher. Grid import is coral
and export green. Battery-flow pixels are green while charging and yellow while
discharging.

House, windows, door, power pole and grass use day, twilight and night colors
based on `sun.sun` elevation (the TC002 has no ambient-light sensor). The roof
panels sit one pixel farther left relative to the house, leaving the panel area
free of roof outlines while keeping the right roof edge continuous. A grass
strip runs beneath the facade. The two 2×2 windows cycle
through left on, right on, both on and both off, staying in each state for five
seconds; their warm glow is slightly brighter at night. When both are off, a
dim warm pixel suggests light in the hall behind the entrance door.

The compact house leaves two rows clear above its roof and rests on the grass.
The value fields are widened to fit common readings such as `500W`, `23kW` and
`100%`.

Solar, grid, battery level and battery power changes update the app
immediately. A five-second refresh drives the animations. The app's 10-second
lifetime removes stale data if Home Assistant stops updating.

No icon downloads are needed. The pushed app is named `energy_dashboard`;
arrange it in the rotation from the TC002's web UI if you want to change its
position. See AWTRIX NG's native [TC002 layout
documentation](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).

## Deutsch

Das TC002-Layout nutzt **52 × 16 Pixel (832 Pixel insgesamt)**. AWTRIX NG
zeichnet direkt auf diesem vollständigen Raster. Das Energie-Dashboard hat
keine Quadrantentrenner und keinen laufenden Text: Das Haus steht mittig, die
Batterie links unten und der Strommast rechts.

### Voraussetzungen

- Home Assistant mit MQTT-Integration und eingerichtetem Standort für `sun.sun`.
- Ulanzi TC002 mit AWTRIX NG, verbunden mit demselben MQTT-Broker wie
  Home Assistant. Home-Assistant-Discovery muss in AWTRIX NG aktiviert sein.
- Sensoren für Solarleistung, Netzleistung, Batteriestand und
  Batterieleistung.

### Installation

1. Klicke auf **Import Home Energy Dashboard V1.0** und bestätige den Import
   in Home Assistant.
2. Erstelle eine Automation aus dem Blueprint.
3. Wähle den TC002 und die vier Sensoren aus. Die Bedeutung und die
   Vorzeichen der Sensoren stehen direkt unter den Eingabefeldern.
4. Prüfe, dass alle Leistungssensoren Watt melden und dass Netz- sowie
   Batterieleistung die unten beschriebenen Vorzeichen verwenden.
5. Speichere und aktiviere die Automation. Die App heißt `energy_dashboard`.
   Ihre Position kannst du in der Weboberfläche des TC002 in der Rotation
   einstellen.

Zusätzliche Icons müssen nicht installiert werden.

### Sensoren und Hausverbrauch

Der Hausverbrauch wird berechnet als **PV-Leistung + Netzleistung -
Batterieleistung**. Für diesen Wert müssen PV-, Netz- und Batterieleistung
gültige Zahlenwerte liefern. Fehlt einer dieser Werte oder ist er ungültig,
erscheint `--`. Der Batteriestand ist nur für die Batterieanzeige vorgesehen
und geht nicht in die Rechnung ein.

- **Solarleistung (W):** aktuelle PV-Erzeugung. Negative Werte werden als
  positive behandelt. Für den Hausverbrauch zusammen mit Netz- und
  Batterieleistung erforderlich.
- **Netzleistung (W):** positiv bedeutet Strombezug, negativ bedeutet
  Einspeisung. Zusammen mit PV- und Batterieleistung für den Hausverbrauch
  erforderlich.
- **Batteriestand (%):** Ladezustand, auf 0 bis 100 % begrenzt. Steuert nur
  Füllstand, Farbe und Prozentzahl der Batterie.
- **Batterieleistung (W):** positiv bedeutet Laden, negativ bedeutet
  Entladen. Zusammen mit PV- und Netzleistung für den Hausverbrauch
  erforderlich; steuert außerdem die Animation des Batteriestroms.

Die vier Werte stehen in zwei Zeilen: PV und Hausverbrauch oben,
Batterieprozent und Netzleistung darunter. Bei 0 W ist der PV-Wert linksbündig
am Batterieprozent ausgerichtet. Bei Solarerzeugung bleibt er in demselben
festen Feld und rückt nach links, wenn der Wert länger ist. Der
Hausverbrauch steht über dem Netzwert. Netzlinie und bewegte Netzpixel liegen
auf derselben Höhe wie die Batterie. Die Werte laufen nicht durch.

### Anzeige und Animation

Bei 0 W erscheint ein Mond. Mit steigender Erzeugung geht eine orange Sonne
stufenweise auf; ab der oberen Schwelle erscheint sie vollständig gelb.
Standardwerte sind 1000 W für die mittlere und 10000 W für die volle
Sonnenstufe. Lichtpunkte bewegen sich über die nach links geneigten dunklen
Dachmodule.

Die Batterie füllt sich entsprechend dem Ladezustand und ist unter 25 % rot,
von 25 bis 59 % gelb und ab 60 % grün. Netzbezug wird korallfarben,
Einspeisung grün dargestellt. Batteriestrom wird beim Laden grün und beim
Entladen gelb animiert.

Haus, Fenster, Tür, Mast und Gras wechseln abhängig von der Sonnenhöhe in
Home Assistant zwischen Tages-, Dämmerungs- und Nachtfarben. Der TC002 besitzt
keinen Umgebungslichtsensor. Die Dachmodule sitzen relativ zum Haus ein Pixel
weiter links. Im Modulbereich ist keine Dachkontur sichtbar; die rechte
Dachkante bleibt durchgehend. Ein Rasenstreifen verläuft unter der Fassade.
Die beiden 2×2-Fenster wechseln alle fünf Sekunden
zwischen linkem Fenster, rechtem Fenster, beiden Fenstern und ausgeschalteten
Fenstern. Nachts leuchten die Fenster etwas heller. Wenn beide Fenster aus
sind, zeigt ein schwaches warmes Pixel Licht im Flur an.

Das kompakte Haus lässt über dem Dach zwei Pixelreihen frei und steht auf dem
Rasen. Die Wertefelder sind verbreitert, damit typische Werte wie `500W`,
`23kW` und `100%` hineinpassen.

Die Werte werden bei Sensoränderungen aktualisiert; eine Aktualisierung alle
fünf Sekunden steuert die Animation. Ohne Aktualisierung läuft die App nach
10 Sekunden ab. Weitere technische Informationen zum TC002-Raster stehen in
der offiziellen [AWTRIX-NG-Layout-Dokumentation](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).
