# AWTRIX NG Blueprints for TC002

## English

The TC002 layout uses **52 × 16 pixels (832 pixels total)**. AWTRIX NG layouts
and drawing commands address this full grid directly. The energy dashboard has
no quadrant dividers or scrolling text: the house fills the center, the battery
is at lower left when storage is enabled, and the power pole is at right.

## Requirements

- Home Assistant with the MQTT integration and a configured location for `sun.sun`
- TC002 running AWTRIX NG, connected to the same MQTT broker with Home Assistant discovery enabled
- Solar power and grid power sensors
- Battery level and battery power sensors when using PV storage

## Home Energy Dashboard

Current version: **V1.2**

[![Import Home Energy Dashboard V1.2](https://img.shields.io/badge/Import-Energy%20Dashboard%20V1.2-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Ftc002%2Fenergy_dashboard.yaml)

Select the TC002 and the solar and grid sensors. If your system has a battery,
also select its level and power sensors. Otherwise enable **I have no PV
storage**; the battery inputs will be hidden and battery sensors will not be
queried. This option is off by default, which keeps the existing storage mode.

- **Solar power (W):** drives the solar value and animation; required for house consumption.
- **Grid power (W):** positive means import, negative means export; required for house consumption.
- **Battery level (%):** when storage is enabled, controls battery fill, color and percentage only. It is not part of the consumption calculation.
- **Battery power (W):** when storage is enabled, positive means charging and negative means discharging. It animates battery flow and is required for house consumption.

With storage, house consumption is calculated as **PV + grid − battery power**.
Without storage, it is **PV + grid**. PV and grid readings are always required;
battery power is also required with storage. If a required reading is missing
or invalid, the value displays `--`. Power sensors must report watts.
Battery-level readings are clamped to 0–100%.

With storage, the four values align in two rows: PV and house consumption share
the upper row; battery percentage and grid power share the lower row. Without
storage, the battery graphic and percentage are removed, and the solar value
is centered vertically in the open space to the left of the house. The house
consumption value sits above the grid value. All values use static boxes and do
not scroll.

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
based on `sun.sun` elevation (the TC002 has no ambient-light sensor). The layout
background is black, so unused LEDs remain off. At night, the door and unlit
windows contrast more strongly with the facade. Lit windows glow warm white
with a soft yellow tint, nearly as bright as the battery indicator at 57%.
The panels sit one pixel farther left relative to the house, leaving the panel
area free of roof outlines while keeping the roof outline symmetric. A grass
strip runs beneath the facade. The two 2×2 windows cycle through left on, right
on, both on and both off, staying in each state for five seconds. When both are
off, a dim warm pixel suggests light in the hall behind the entrance door.

The compact house leaves two rows clear above its roof and rests on the grass.
The value fields are widened to fit common readings such as `500W`, `23kW` and
`100%`. Grid power and house consumption are right-aligned so their `W`
suffixes line up vertically. Only the power pole's middle arm remains, clear of
the text.

Solar and grid changes update the app immediately. A five-second refresh drives
the animations and refreshes battery values when storage is enabled. The app's
10-second lifetime removes stale data if Home Assistant stops updating.

No icon downloads are needed. The pushed app is named `energy_dashboard`;
arrange it in the rotation from the TC002's web UI if you want to change its
position. See AWTRIX NG's native [TC002 layout
documentation](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).

## Deutsch

Das TC002-Layout nutzt **52 × 16 Pixel (832 Pixel insgesamt)**. AWTRIX NG
zeichnet direkt auf diesem vollständigen Raster. Das Energie-Dashboard hat
keine Quadrantentrenner und keinen laufenden Text: Das Haus steht mittig, die
Batterie steht mit Speicher links unten; ohne Speicher entfällt sie. Der
Strommast steht rechts.

### Voraussetzungen

- Home Assistant mit MQTT-Integration und eingerichtetem Standort für `sun.sun`.
- Ulanzi TC002 mit AWTRIX NG, verbunden mit demselben MQTT-Broker wie
  Home Assistant. Home-Assistant-Discovery muss in AWTRIX NG aktiviert sein.
- Sensoren für Solarleistung und Netzleistung.
- Bei einer PV-Anlage mit Speicher zusätzlich Sensoren für Batteriestand und
  Batterieleistung.

### Installation

1. Klicke auf **Import Home Energy Dashboard V1.2** und bestätige den Import
   in Home Assistant.
2. Erstelle eine Automation aus dem Blueprint.
3. Wähle den TC002 sowie Solar- und Netzsensor aus. Mit Speicher wählst du
   zusätzlich Batterie-Ladezustand und Batterieleistung aus. Ohne Speicher
   aktivierst du **Ich habe keinen Speicher**; dadurch werden die
   Batterie-Eingaben ausgeblendet und Batteriesensoren nicht abgefragt. Der
   Haken ist standardmäßig nicht gesetzt; damit bleibt der Speichermodus aktiv.
4. Prüfe, dass alle Leistungssensoren Watt melden und dass die Netz- sowie
   gegebenenfalls Batterieleistung die unten beschriebenen Vorzeichen verwenden.
5. Speichere und aktiviere die Automation. Die App heißt `energy_dashboard`.
   Ihre Position kannst du in der Weboberfläche des TC002 in der Rotation
   einstellen.

Zusätzliche Icons müssen nicht installiert werden.

### Sensoren und Hausverbrauch

Mit Speicher wird der Hausverbrauch als **PV-Leistung + Netzleistung -
Batterieleistung** berechnet. Ohne Speicher lautet die Rechnung **PV-Leistung +
Netzleistung**. PV- und Netzsensor sind immer erforderlich; mit Speicher muss
auch die Batterieleistung einen gültigen Zahlenwert liefern. Fehlt ein
erforderlicher Wert oder ist er ungültig, erscheint `--`. Der Batteriestand
wird nur für die Batterieanzeige verwendet und geht nicht in die Rechnung ein.

- **Solarleistung (W):** aktuelle PV-Erzeugung. Negative Werte werden als
  positive behandelt. Für den Hausverbrauch zusammen mit Netzleistung
  erforderlich.
- **Netzleistung (W):** positiv bedeutet Strombezug, negativ bedeutet
  Einspeisung. Zusammen mit PV-Leistung für den Hausverbrauch erforderlich.
- **Batteriestand (%):** Ladezustand, auf 0 bis 100 % begrenzt. Steuert nur
  mit Speicher den Füllstand, die Farbe und die Prozentzahl der Batterie.
- **Batterieleistung (W):** positiv bedeutet Laden, negativ bedeutet
  Entladen. Mit Speicher für den Hausverbrauch erforderlich; steuert außerdem
  die Animation des Batteriestroms.

Mit Speicher stehen die vier Werte in zwei Zeilen: PV und Hausverbrauch oben,
Batterieprozent und Netzleistung darunter. Ohne Speicher entfallen
Batterieanzeige und Prozentwert; die PV-Leistung wird mittig im freien Bereich
links neben dem Haus angezeigt. Der Hausverbrauch steht über dem Netzwert. Alle
Werte stehen fest und laufen nicht durch.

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
Home Assistant zwischen Tages-, Dämmerungs- und Nachtfarben. Der Hintergrund
ist schwarz, damit nicht verwendete LEDs ausgeschaltet bleiben. Nachts heben
sich Tür und dunkle Fenster stärker von der Fassade ab. Der TC002 besitzt
keinen Umgebungslichtsensor. Die
Dachmodule sitzen relativ zum Haus ein Pixel weiter links. Im Modulbereich ist
keine Dachkontur sichtbar; das Dach ist symmetrisch gezeichnet. Ein
Rasenstreifen verläuft unter der Fassade. Die beiden 2×2-Fenster wechseln alle
fünf Sekunden zwischen linkem Fenster, rechtem Fenster, beiden Fenstern und
ausgeschalteten Fenstern. Sie leuchten in einem warmweißen, leicht gelblichen
Farbton, fast so hell wie die Batterieanzeige bei 57 %. Wenn beide Fenster aus
sind, zeigt ein schwaches warmes Pixel Licht im Flur an.

Das kompakte Haus lässt über dem Dach zwei Pixelreihen frei und steht auf dem
Rasen. Die Wertefelder sind verbreitert, damit typische Werte wie `500W`,
`23kW` und `100%` hineinpassen. Netz- und Hausverbrauch sind rechtsbündig, damit
die `W`-Einheiten untereinanderstehen. Der Strommast hat nur den mittleren
Ausleger, damit die Buchstaben frei bleiben.

Solar- und Netzwerte werden bei Sensoränderungen aktualisiert. Eine
Aktualisierung alle fünf Sekunden steuert die Animation und aktualisiert auch
die Batteriewerte. Ohne Aktualisierung läuft die App nach 10 Sekunden ab.
Weitere technische Informationen zum TC002-Raster stehen in
der offiziellen [AWTRIX-NG-Layout-Dokumentation](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).
