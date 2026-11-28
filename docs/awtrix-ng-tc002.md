# AWTRIX NG Blueprints for TC002

The TC002 has a **52 × 16** display. Unlike blueprints for smaller AWTRIX clocks,
the dashboard uses a full-resolution illustration without quadrant dividers:
the house fills the center, the battery sits at lower left and a power pole at
right. Solar and grid values stay fixed beside their symbols. There is no
scrolling text.

## Requirements

- Home Assistant with the MQTT integration
- TC002 running AWTRIX NG, connected to the same MQTT broker with Home Assistant discovery enabled
- A solar production sensor, a grid power sensor and a battery percentage sensor

## Home Energy Dashboard

Current version: **V0.4**

[![Import Home Energy Dashboard V0.4](https://img.shields.io/badge/Import-Energy%20Dashboard%20V0.4-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Ftc002%2Fenergy_dashboard.yaml)

Select the TC002, a solar production sensor, a grid power sensor and a battery
percentage sensor. Battery color and fill show state of charge. The optional
battery power sensor animates the direction of charge or discharge; without it,
the battery connection stays still.

The grid sensor must be positive for import and negative for export. Values are
shown without `PV` or `Grid` labels; color and moving points indicate flow
direction. Power is shown in W, kW, MW, GW or TW as appropriate. No icon
downloads are needed. The pushed app is named `energy_dashboard`; arrange it in
the rotation from the TC002's web UI if you want to change its position.

At exactly 0 W, the solar symbol is a moon. As production rises above zero, an
orange sun rises in stages; at the configured high threshold it becomes a full
yellow sun. The threshold settings default to 1,000 W for the middle sunrise
stage and 10,000 W for the full sun; their maximums are 10,000 W and 20,000 W.
Multiple sun-colored pixels move across the dark gray roof panels while
producing power.

The battery graphic fills according to charge and changes from red below 25%,
to yellow from 25% through 59%, and green at 60% or higher. Its percentage is
shown above the connection to the house. Grid import is coral and export green;
the moving points show the direction of energy flow without a `Grid` label.
Battery-flow pixels are green while charging and yellow while discharging.
House windows flicker subtly on a timer, independently of sensor readings; the
door detail is intentionally dim.

All three numeric values use fixed-width boxes sized for up to five small-font
characters, so values such as `23kW`, `500W` and `1.2kW` stay out of the
illustration and never scroll.

Solar, grid and battery-level changes update the app immediately. A one-second
refresh drives the subtle animation and updates optional battery-power data.
The app's 10-second lifetime removes stale data if Home Assistant stops
updating.

The dashboard uses AWTRIX NG's native [TC002 layout](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).
It is for the TC002's 52 × 16 display and is separate from the existing 8-row
AWTRIX NG blueprints.
