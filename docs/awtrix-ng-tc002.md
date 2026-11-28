# AWTRIX NG Blueprints for TC002

The TC002 has a **52 × 16** display. Unlike blueprints for smaller AWTRIX clocks,
the dashboard here uses a full-resolution layout: solar production and grid flow
sit side by side across the top, with battery charge and its progress bar below.

## Requirements

- Home Assistant with the MQTT integration
- TC002 running AWTRIX NG, connected to the same MQTT broker with Home Assistant discovery enabled
- A solar production sensor, a grid power sensor and a battery percentage sensor

## Home Energy Dashboard

[![Import Home Energy Dashboard](https://img.shields.io/badge/Import-Energy%20Dashboard-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Ftc002%2Fenergy_dashboard.yaml)

Select the TC002, a solar production sensor, a grid power sensor and a battery
percentage sensor. The optional battery power sensor colors the progress bar
green while charging and orange while discharging; without it, the bar color
reflects the battery level.

The grid sensor must be positive for import and negative for export. Solar power
is shown in W, kW or MW as appropriate. No icon downloads are needed. The pushed
app is named `energy_dashboard`; arrange it in the rotation from the TC002's
web UI if you want to change its position.

Solar production shifts from mint green to warm yellow and orange as output
falls. Grid import is coral, export is green and the neutral range is muted.
Battery level uses red, yellow or mint; the bar shows the exact percentage.

Solar, grid and battery-level changes update the app immediately. The optional
battery-power color refreshes within 30 seconds. Its 90-second lifetime removes
stale data if Home Assistant stops updating.

The dashboard uses AWTRIX NG's native [TC002 layout](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).
It is for the TC002's 52 × 16 display and is separate from the existing 8-row
AWTRIX NG blueprints.
