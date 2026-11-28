# AWTRIX NG Blueprints for TC002

The TC002 layout uses **52 × 16 pixels (832 pixels total)**. AWTRIX NG layouts
and drawing commands address this full grid directly. The energy dashboard has
no quadrant dividers or scrolling text: the house fills the center, the battery
is at lower left, and the power pole is at right.

## Requirements

- Home Assistant with the MQTT integration and a configured location for `sun.sun`
- TC002 running AWTRIX NG, connected to the same MQTT broker with Home Assistant discovery enabled
- Solar power, grid power, battery level and battery power sensors

## Home Energy Dashboard

Current version: **V0.6**

[![Import Home Energy Dashboard V0.6](https://img.shields.io/badge/Import-Energy%20Dashboard%20V0.6-blue?style=flat-square)](https://my.home-assistant.io/redirect/blueprint_import/?blueprint_url=https%3A%2F%2Fraw.githubusercontent.com%2Ffoundnobetter%2Fha-blueprints%2Fmain%2Fblueprints%2Fawtrix-ng%2Ftc002%2Fenergy_dashboard.yaml)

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
panels angle toward the upper-left sun. The two 2×2 windows cycle through left
on, right on, both on and both off, staying in each state for seven seconds;
their warm glow is slightly brighter at night. When both are off, a dim warm
pixel suggests light in the hall behind the entrance door.

Solar, grid, battery level and battery power changes update the app
immediately. A one-second refresh drives the animations. The app's 10-second
lifetime removes stale data if Home Assistant stops updating.

No icon downloads are needed. The pushed app is named `energy_dashboard`;
arrange it in the rotation from the TC002's web UI if you want to change its
position. See AWTRIX NG's native [TC002 layout
documentation](https://blueforcer.github.io/awtrix-ng/tc002/guides/layouts/).
