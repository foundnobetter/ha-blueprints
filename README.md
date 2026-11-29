# Home Assistant Blueprints for AWTRIX displays

## English

<p align="center">
  <img src="assets/awtrix-ng/compact/solar_power_screen.png" width="420" alt="Solar Power Monitor on AWTRIX NG / Solarleistungsanzeige auf AWTRIX NG">
</p>

Home Assistant blueprints for solar production, battery charge and grid power
flow on Ulanzi TC001, TC002 and compatible AWTRIX displays.

## Important: one-time path change

The blueprint files were moved into a permanent, firmware- and
display-specific folder structure. This changed their GitHub source URLs.

**We are sorry for the disruption.** If you imported a blueprint before this
change, Home Assistant cannot re-import it from its old URL. Please import the
replacement from the guides below and create a new automation from it. Copy
your previous sensor selections and options, verify the new automation, then
disable or delete the old automation. Once no automation uses the old blueprint,
you can remove that old blueprint from Home Assistant.

The V1.0 release also corrects the AWTRIX 3 / SVITRIX Solar Power Monitor,
which previously used an AWTRIX NG topic, and adds the full-resolution TC002
dashboard. Follow the relevant guide to create the correct automation. The
new blueprint paths and their `source_url` values are the permanent canonical
locations. Future versions will be edited in place; no further path changes
are planned.

## Choose your firmware and display

| Firmware / display | Blueprint guide | Layout |
|---|---|---|
| AWTRIX NG, compact displays (for example TC001) | [AWTRIX NG compact blueprints](docs/awtrix-ng-compact.md) | Solar, battery and grid apps (V1.0) |
| AWTRIX NG on Ulanzi TC002 | [TC002 Energy Dashboard](docs/awtrix-ng-tc002.md) | Local script, live or demo sensor data via MQTT, optional storage at 52 × 16 (V1.8) |
| AWTRIX 3 / SVITRIX | [AWTRIX 3 / SVITRIX blueprints](docs/awtrix3-svitrix.md) | Solar, battery and grid apps (V1.0) |

AWTRIX NG and AWTRIX 3 / SVITRIX use different MQTT topics, payloads and icon
systems. Do not mix their blueprints.

## Blueprints

| Blueprint | AWTRIX NG compact | AWTRIX 3 / SVITRIX |
|---|---|---|
| Solar Power Monitor | <img src="assets/awtrix-ng/compact/solar_power_screen.png" width="220" alt="AWTRIX NG solar power / AWTRIX-NG-Solarleistung"> | <img src="assets/awtrix3-svitrix/solar_power_screen.png" width="220" alt="AWTRIX 3 solar power / AWTRIX-3-Solarleistung"> |
| Solar Battery Status | <img src="assets/awtrix-ng/compact/solar_battery_screen.png" width="220" alt="AWTRIX NG battery status / AWTRIX-NG-Batteriestatus"> | <img src="assets/awtrix3-svitrix/solar_battery_screen.png" width="220" alt="AWTRIX 3 battery status / AWTRIX-3-Batteriestatus"> |
| Grid Power Flow Monitor | <img src="assets/awtrix-ng/compact/grid_power_screen.png" width="220" alt="AWTRIX NG grid power / AWTRIX-NG-Netzleistung"> | <img src="assets/awtrix3-svitrix/grid_power_screen.png" width="220" alt="AWTRIX 3 grid power / AWTRIX-3-Netzleistung"> |

The TC002 Energy Dashboard combines the energy readings on one full-resolution
screen. A local AWTRIX NG script renders its animation; see its guide above.

## Permanent repository structure

```text
blueprints/
  awtrix-ng/
    compact/          # AWTRIX NG pushed-app blueprints for compact displays
    tc002/            # TC002-specific full-resolution layouts
  awtrix3-svitrix/    # AWTRIX 3 / SVITRIX blueprints
assets/               # Screenshots, organized by firmware and display type
docs/                 # Installation and troubleshooting guides
README.md
```

Blueprint YAML files live only under `blueprints/`. Their paths are part of
Home Assistant's source address: do not rename or move them. Home Assistant does
not update imported blueprints automatically; use **Re-import blueprint** from
the blueprint menu to fetch updates from the same stable URL.

## Credits

Solar Power Monitor is based on the AWTRIX Flows blueprint
[Solar Energy Production](https://flows.blueforcer.de/flow/qRWNolZn5X4w) by
hupfis and highball.

## Deutsch

Diese Home-Assistant-Blueprints zeigen Solarerzeugung, Batterieladung und
Netzleistung auf Ulanzi TC001, TC002 und kompatiblen AWTRIX-Displays.

### Firmware und Display auswählen

| Firmware / Display | Anleitung | Anzeige |
|---|---|---|
| AWTRIX NG auf kompakten Displays (z. B. TC001) | [AWTRIX-NG-Blueprints für kompakte Displays](docs/awtrix-ng-compact.md) | Solar-, Batterie- und Netz-Apps (V1.0) |
| AWTRIX NG auf Ulanzi TC002 | [Energie-Dashboard für TC002](docs/awtrix-ng-tc002.md) | Lokales Skript, Live- oder Demo-Werte via MQTT, Speicher optional auf 52 × 16 Pixeln (V1.8) |
| AWTRIX 3 / SVITRIX | [Blueprints für AWTRIX 3 / SVITRIX](docs/awtrix3-svitrix.md) | Solar-, Batterie- und Netz-Apps (V1.0) |

AWTRIX NG und AWTRIX 3 / SVITRIX verwenden unterschiedliche MQTT-Topics,
Payloads und Icon-Systeme. Verwende nur die Blueprints für deine Firmware.

### Einmaliger Pfadwechsel

Die Blueprint-Dateien wurden in eine dauerhafte, nach Firmware und Display
geordnete Ordnerstruktur verschoben. Dadurch änderten sich ihre
GitHub-Quelladressen. Bereits importierte Blueprints müssen über
die neuen Links erneut importiert werden, da Home Assistant sie nicht unter
der alten Adresse aktualisieren kann:

1. Importiere den passenden Blueprint aus der Anleitung.
2. Erstelle daraus eine neue Automation und übertrage deine Sensoren und
   Einstellungen.
3. Prüfe, ob die neue Automation funktioniert.
4. Deaktiviere oder entferne erst danach die alte Automation.
5. Entferne den alten Blueprint in Home Assistant, sobald keine Automation
   ihn mehr verwendet.

V1.0 korrigiert außerdem den Solar Power Monitor für AWTRIX 3 / SVITRIX, der
zuvor ein AWTRIX-NG-Topic verwendet hat, und enthält das vollauflösende
TC002-Energie-Dashboard. Erstelle die passende Automation anhand der
zugehörigen Anleitung. Die neuen Dateipfade bleiben dauerhaft gleich.
Künftige Versionen werden an denselben Adressen aktualisiert.

### Screenshots

Die vorhandenen Vorschaubilder zeigen die kompakten AWTRIX-NG- und AWTRIX-3-/
SVITRIX-Displays. Für den TC002 wird ein Vorschaubild später ergänzt.

### Dauerhafte Ordnerstruktur

```text
blueprints/
  awtrix-ng/
    compact/          # AWTRIX-NG-Apps für kompakte Displays
    tc002/            # Layouts mit voller TC002-Auflösung
  awtrix3-svitrix/    # AWTRIX-3-/SVITRIX-Blueprints
assets/               # Vorschaubilder nach Firmware und Display
docs/                 # Installations- und Fehlerbehebungsanleitungen
README.md
```

Blueprint-YAML-Dateien liegen ausschließlich im Ordner `blueprints/`. Ihre
Pfade sind Teil der Quelladresse in Home Assistant und dürfen nicht
umbenannt oder verschoben werden. Home Assistant aktualisiert importierte
Blueprints nicht automatisch. Wähle im Blueprint-Menü **Blueprint erneut
importieren**, um eine Aktualisierung von derselben stabilen Adresse zu laden.

### Danksagung

Der Solar Power Monitor basiert auf dem AWTRIX-Flows-Blueprint
[Solar Energy Production](https://flows.blueforcer.de/flow/qRWNolZn5X4w) von
hupfis und highball.
