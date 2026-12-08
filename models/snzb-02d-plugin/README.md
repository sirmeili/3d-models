# Sonoff SNZB-02D plugin for the modular hygrometer holder

<a href="https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/snzb-02d-plugin/manifest.json"><img src="images/preview.png" alt="SNZB-02D plugin standing in the Holder Base socket, with a dummy sensor in the cradle (click to open in 3D)" width="480"></a>

A plugin that holds a **Sonoff SNZB-02D** temperature and humidity sensor inside a filament storage box. It plugs into the unmodified **Holder Base** from the [modular hygrometer holder for Ultimate Cereal filament boxes](https://www.printables.com/model/1345314-modular-hygrometer-holder-for-ultimate-cereal-fila), the same way that set's round-hygrometer plugin does. The sensor drops into a U-shaped cradle at the bottom of the plate, and two 10 × 2 mm magnets behind a thin skin hold its back flat against the plate. The magnets slide in from the side edges past a small bump (no glue) and push back out through a window in the back.

**[▶ View in 3D](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/snzb-02d-plugin/manifest.json)**

> **License: CC BY-NC-SA 4.0**, not the repo's default. This is a remix of a ShareAlike design. See [LICENSE.md](LICENSE.md) for credits.

## Credits

- **Holder Base and plug tab:** [Printables 1345314](https://www.printables.com/model/1345314-modular-hygrometer-holder-for-ultimate-cereal-fila) by [Chir](https://www.printables.com/@Chir_3369503), CC BY-NC 4.0. The tab (9.9 × 2.8 × 4.9 mm) is copied from "Holder Plugin Digital Round Hygrometer". Get the Holder Base from that page; it's not included here.
- **Plate, cradle and magnet layout:** [Printables 829291](https://www.printables.com/model/829291-sonoff-snzb-02d-temperature-and-humidity-sensor-mo) by [spengineer](https://www.printables.com/@spengineer), CC BY-NC-SA 4.0. Measured from "SNZB-02D Holder" and rebuilt parametrically (within ~0.1 mm of the original).

## Default dimensions

| Parameter | Default | Notes |
|---|---|---|
| `plate_w` × `plate_h` × `plate_t` | 59.6 × 62.6 × 4 | From the original holder |
| `cradle_w` | 49.6 | Cradle inside width, fitted from the original. `cradle_clearance` adds to it |
| `cradle_clearance` | -0.4 | Tested: the cradle is a little loose, and the magnets hold the sensor in place. Go more negative for a tighter grip |
| `cradle_lip_h` | 5 | How far the cradle lip stands off the plate |
| `cradle_lip_top` | 25.3 | The cradle's side walls stop this far up |
| `magnets` | true | Two magnets in the plate |
| `magnet_style` | slot | `slot` = side-loading channels with a push-out slot; `pocket` = press-fit/glue pockets in the back |
| `magnet_d` × `magnet_h` | 9.98 × 2 | Measured magnets |
| `magnet_skin` | 0.8 | Plastic between magnet and sensor (same as the original) |
| `slot_clear_w`, `slot_clear_h` | 0.3, 0.3 | Channel = magnet + these: a loose slide fit |
| `slot_bump_h` | 0.2 | Bump on each channel wall near the mouth. **Set from `test_magnet_slots`** |
| `push_w`, `push_reach` | 4, 2.5 | Push-out window through the back, starting 2.5 mm past the magnet's inner edge |
| `push_past_bump` | 1 | The window ends where pushing the magnet has carried its centre 1 mm past the bump |
| `magnet_pocket_d` | 10.2 | `pocket` style only. Set from `test_magnets` |
| `socket_w` × `socket_t` × `socket_depth` | 10.0 × 3.0 × 5.0 | Measured from the Holder Base |
| `tab_clearance_t` | 0.2 | Tab = 2.8 thick, same as the original plugin. Tested: snug in the Holder Base socket |
| `tab_clearance_w` | 0.1 | Tab = 9.9 wide |
| `tab_side` | front | Tab flush with the top of the cradle lip, the front-most face. `plate_front` = flush with the plate's front face (under the lip); `back` = flush with the bed face, like the original plugin |
| `tab_drop` | 3 | Neck under the plate: the plate sits this much higher on the base. 0 = no neck |
| `tab_forward` | 4 | Tab this much further forward, so the plugin and sensor sit further back. Carried by the neck, below the plate edge (`neck_gap` = 0.5) and clear of the sensor's bezel |
| `tab_support` | false | On = built-in break-away pad under the tab instead of slicer supports (`support_gap_z` = 0.2, one layer) |

## Printing

- **Orientation:** back face down, cradle lip up (output is already oriented).
- **Supports: needed under the tab only.** With the defaults the tab sits 10.2 mm above the bed (6.2 + `tab_forward`). Let the slicer support it, ideally with a support painter or enforcer on just the tab. Automatic "build plate only" supports may also fill the magnet push-out windows and channels, which open on the bed; block them there. If you'd rather print with supports off, `tab_support = true` adds a built-in break-away pad under the tab (one layer of air, `support_gap_z`, set to your layer height).
- **Magnet channels:** each one runs inside the plate from the side edge to the magnet position, between a 0.8 mm front skin and a 0.9 mm back floor. The ceiling prints as a 10 mm bridge. The push-out window is a closed slot in the back that stops about 5.5 mm short of the edge, so the floor at the mouth stays whole.
- **Magnets (`slot` style):** slide each magnet in flat from the side edge until it clicks past the bump and stops at the round end. To get it out, put a small screwdriver in the notch at the inner end of the window on the back, catch the magnet's edge, and slide it toward the edge until the tool reaches the end of the window. The magnet is then past the bump and sticks out of the side about 3.5 mm, so you can pull it out by hand. **Check polarity against the sensor before inserting:** if the sensor's back holds a magnet, a flipped magnet will push the sensor away.
- **Magnets (`pocket` style):** the pocket is 3.2 mm deep for a 2 mm magnet. Push it to the bottom (against the skin) and glue it.
- **Test prints first:** `part = test_all` (the bottom of the real part, four plug tabs and a magnet bar):
  - **`test_magnet_slots`** (in `test_all` when `magnet_style = slot`): four side-loading slots, with the bump height engraved beyond each one (0.15 to 0.3). The slots have the real part's mouth length, so the push-out window tests true. Pick the one where the magnet clicks in, stays put when you shake the bar, and still comes out using the back window. Set `slot_bump_h` to it. Check the pull on the sensor through the 0.8 mm skin.
  - **`test_magnets`** (`pocket` style): pockets of the diameters in `test_magnet_pockets`. Set `magnet_pocket_d` to the best one.
  - **`test_tabs`:** each tab is engraved with its thickness clearance. Try them in the Holder Base socket and set `tab_clearance_t` to the one that goes in snugly without forcing.
  - **`test_cradle`:** the real part cut just above the cradle. The sensor should drop in with a little side play. Tune `cradle_clearance` (+ looser, − tighter).

## Part options

| `part` | Output |
|---|---|
| `plugin` | The printable plugin (the default), with its tab pad |
| `plate` | Every printable part (just the plugin) |
| `preview` | Plugin standing in a stand-in socket, with a dummy sensor |
| `preview_plugin` / `preview_sensor` / `preview_socket` | Each preview piece alone (for the 3D viewer) |
| `section` | Cut-away through the tab and socket |
| `test_tabs` | Four plug tabs, clearances 0.1 to 0.4 |
| `test_magnet_slots` | Side-loading slot bar, bump heights 0.15 to 0.3 |
| `test_magnets` | Magnet pocket bar (`pocket` style) |
| `test_cradle` | The bottom 28 mm of the real part |
| `test_all` | All three test coupons |

The dummy sensor (`sensor_t`, `sensor_h`) is a guess and only affects the preview.

## Status

Tested. The defaults are the test-print values. See [DESIGN_LOG.md](DESIGN_LOG.md).
