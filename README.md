# Home Assistant Blueprints for AWTRIX displays

<p align="center">
  <img src="assets/awtrix-ng/compact/solar_power_screen.png" width="420" alt="Solar Power Monitor on an Ulanzi TC001 with AWTRIX NG">
</p>

Home Assistant blueprints for solar production, battery charge and grid power
flow on Ulanzi TC001, TC002 and compatible AWTRIX displays.

## Important: one-time path change

In November 2026, the blueprint files were moved into a permanent, firmware- and
display-specific folder structure. This changes their GitHub source URLs.

**We are sorry for the disruption.** If you imported a blueprint before this
change, Home Assistant cannot re-import it from its old URL. Please import the
replacement from the guides below and create a new automation from it. Copy
your previous sensor selections and options, verify the new automation, then
disable or delete the old automation. Once no automation uses the old blueprint,
you can remove that old blueprint from Home Assistant.

The old and new blueprints are functionally the same, except for the TC002
full-resolution dashboard. The new blueprint paths and their `source_url`
values are the permanent canonical locations. Future versions will be edited
in place; no further path changes are planned.

**Einmaliger Pfadwechsel:** Die Dateien wurden im November 2026 neu geordnet.
Entschuldigung für den Aufwand: Bereits importierte Blueprints müssen über die
neuen Links erneut importiert werden. Erstelle daraus neue Automationen,
übertrage deine Sensoren und Einstellungen und prüfe sie, bevor du die alten
Automationen entfernst. Die neuen Dateipfade bleiben künftig dauerhaft gleich.

## Choose your firmware and display

| Firmware / display | Blueprint guide | Layout |
|---|---|---|
| AWTRIX NG, compact displays (for example TC001) | [AWTRIX NG compact blueprints](docs/awtrix-ng-compact.md) | Solar, battery and grid apps |
| AWTRIX NG on Ulanzi TC002 | [TC002 Energy Dashboard](docs/awtrix-ng-tc002.md) | Solar, grid and battery together at 52 × 16 |
| AWTRIX 3 / SVITRIX | [AWTRIX 3 / SVITRIX blueprints](docs/awtrix3-svitrix.md) | Solar, battery and grid apps |

AWTRIX NG and AWTRIX 3 / SVITRIX use different MQTT topics, payloads and icon
systems. Do not mix their blueprints.

## Blueprints

| Blueprint | AWTRIX NG compact | AWTRIX 3 / SVITRIX |
|---|---|---|
| Solar Power Monitor | <img src="assets/awtrix-ng/compact/solar_power_screen.png" width="220" alt="AWTRIX NG solar power"> | <img src="assets/awtrix3-svitrix/solar_power_screen.png" width="220" alt="AWTRIX 3 solar power"> |
| Solar Battery Status | <img src="assets/awtrix-ng/compact/solar_battery_screen.png" width="220" alt="AWTRIX NG battery status"> | <img src="assets/awtrix3-svitrix/solar_battery_screen.png" width="220" alt="AWTRIX 3 battery status"> |
| Grid Power Flow Monitor | <img src="assets/awtrix-ng/compact/grid_power_screen.png" width="220" alt="AWTRIX NG grid power"> | <img src="assets/awtrix3-svitrix/grid_power_screen.png" width="220" alt="AWTRIX 3 grid power"> |

The TC002 Energy Dashboard combines all three energy readings on one
full-resolution screen; see its guide above.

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
