# Cubicle calendar bracket

<a href="https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/cubicle-calendar-bracket/manifest.json"><img src="images/preview.png" alt="Cubicle calendar bracket in the 3D mockup viewer (click to open)" width="480"></a>

Holds a framed whiteboard calendar on top of plywood cubicle walls. One bracket goes at each end of the calendar.

- **Wall strap:** an inverted U that slides down over the wall (friction fit, 75 mm deep).
- **Calendar clip:** a C-channel with a floor that wraps the calendar's end edge (friction fit, 75 mm tall).
- **Pivot:** print-in-place, fully captive and turns a full 360°, so a flat calendar can sit straight on one wall or span a corner at any angle (for example 45/45 or 30/60).

**[▶ View in 3D](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/cubicle-calendar-bracket/manifest.json)**: opens in the [3D mockup viewer](https://github.com/sirmeili/3d-mockup-viewer), rendered live from the `.scad` file. Switch between the assembled preview and the pivot cut-away.

![Reference photo](images/reference-photo.jpg)

## Default dimensions

| Parameter | Default | Notes |
|---|---|---|
| `wall_t` | 20 mm | Cubicle wall measured 19.56 mm |
| `cal_t` | 10.5 mm | Calendar measured 10.31 mm |
| `strap_depth` / `clip_height` | 75 / 75 mm | |
| `t` | 3 mm | Wall thickness of the printed part |
| `pivot_clearance` | 0.35 mm | Tune with `test_pivot` |

The calendar sits about 14 mm above the top of the wall.

## Printing

- **Orientation:** the file outputs the bracket lying on its outer end face. Print it as exported; **no supports**.
- **First:** print `part = test_all` and pick the best wall gap, calendar slot and pivot clearance:
  - `test_strap`: wall gaps 19.4 to 20.2 mm.
  - `test_clip`: calendar slots 10.1 to 10.9 mm.
  - `test_pivot`: clearances 0.25 to 0.45 mm. Choose the smallest that twists free and turns smoothly.
- **Then:** set those values and export `part = pair` (two brackets).
- After printing, give the pivot a firm twist to break it free.

## Part options

| `part` | Output |
|---|---|
| `bracket` | One bracket, print-oriented |
| `pair` | Two brackets (second mirrored, which only matters if `cal_offset` ≠ 0) |
| `preview` | Assembled on a see-through wall and calendar, rotated by `preview_angle` |
| `section` | Cut-away view of the pivot |
| `test_strap`, `test_clip`, `test_pivot`, `test_all` | Labeled fit coupons |

## Status

Designed and reviewed in OpenSCAD; awaiting first test prints. See [DESIGN_LOG.md](DESIGN_LOG.md) for how the design evolved.
