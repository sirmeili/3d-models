# Sonoff SNZB-02D holder for the filament-box corner piece

<a href="https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/snzb-02d-corner/manifest.json"><img src="images/preview.png" alt="Holder (orange) pushed into the screw block (green) on a stand-in corner-piece tab against the box wall, with a dummy sensor (click to open in 3D)" width="480"></a>

Holds a **Sonoff SNZB-02D** temperature and humidity sensor inside a cereal-container filament box, hanging from the box's inner corner piece. It's two printed parts:

- **Screw block** (green): screws to the corner piece's tab on the same M3 screw, with its own captive nut. It steps down under the corner tab's tip to the box wall and has a slot right through it.
- **Holder** (orange): the sensor plate. The arm on its top edge pushes toward the wall into the block's slot, where small crush ribs hold it snug.

To change the battery, **pull the holder straight out**: the screw block and the corner piece stay put.

It's a variant of the [SNZB-02D holder plugin](../snzb-02d-plugin/), with the same plate, cradle and side-loading magnet slots. The sensor stands the same way up, display facing out through the box wall.

**[▶ View in 3D](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/snzb-02d-corner/manifest.json)**

> **License: CC BY-NC-SA 4.0**, not the repo's default. The plate and cradle come from a ShareAlike design. See [LICENSE.md](LICENSE.md).

## Credits

- **Plate, cradle and magnet layout:** [Printables 829291](https://www.printables.com/model/829291-sonoff-snzb-02d-temperature-and-humidity-sensor-mo) by [spengineer](https://www.printables.com/@spengineer), CC BY-NC-SA 4.0, via this repo's [SNZB-02D holder plugin](../snzb-02d-plugin/).
- **Corner piece** (what the screw block fastens to): from [The Ultimate Cereal Container Filament Drybox](https://www.printables.com/model/1305684-the-ultimate-cereal-container-filament-drybox-offi) by [GunplaMark](https://www.printables.com/@GunplaMark) on Printables, CC BY-NC 4.0. It's not included or modified; only its tab was measured so the parts fit. Get it from that page.

## How it works

<img src="images/section.png" alt="Cut-away through the screw: corner tab (blue), screw block (green), holder arm in the block's slot (orange), sensor (grey)" width="300">

- **Screw stack:** the screw comes in from outside the box, through the box wall and the corner tab's own nut, then through the screw block into its nut.
- **The step under the tip:** the block's lower part sits under the corner tab's tip (`step_gap` = 0.3) and reaches to 0.2 mm off the box wall. The step carries the weight, and the screw only holds the block in place.
- **The slot:** goes right through the block, so the arm is held over the block's full 12.2 mm depth. The arm end stops 0.2 mm short of the wall.
- **The grip:** the slot is solid. The arm has low round **crush ribs** along it: three on each broad face and one on each edge. They're 0.04 mm bigger than the slot (`rib_crush`, picked from a test print), so they squash as the arm slides in. That leaves no gap to wobble in, and friction holds the arm. The ribs fade out near the arm end, so it starts into the slot easily.
  - The slot carries the sensor's weight, because the weight pulls across the arm, not along it. The ribs only have to stop the arm sliding back out.
  - Nothing has to spring back. (Spring fingers with a snap bump were tried first, and took a set after a few clicks.)
- **The shoulder:** behind the block, the arm thickens into a shoulder that stops against the block's back face, so the arm always goes in to the same depth. It's rounded, with a softened top edge, and flares out into the edge rim.
- **Air vent and the neck:** the sensor fills the whole plate (its bezel has the plate's outline) and breathes through a vent on its top face. So the arm sits above the plate on a flat **neck**, behind the sensor, and the shoulder and block stay `vent_clear` (5 mm) above the sensor's top. The render echoes the gap. The holder hangs about 8 mm lower than it would with the arm on the plate's edge.
- **Gusset:** a curved fillet in the corner between the shoulder's face toward the sensor and the neck, for a stronger transition. It's as big as fits under the shoulder's top (radius ~3.7, ending about 2 mm above the sensor). It narrows going up, from the neck's width to the arm's, with the shoulder's rounded corners, and the shoulder's sides taper at the same rate, so neck, gusset and shoulder run into each other. It curves down to 0.8 mm above the sensor's top (`gusset_clear`) and stays below the bezel and the vent, so the air gap over the vent is unchanged. Its curved face looks up as printed: no supports.

<img src="images/gusset-section.png" alt="Close-up section: shoulder, curved gusset down to just above the sensor, arm in the block's slot, open gap over the sensor" width="360">

- **Edge rim (off by default):** `hood = true` adds a rim along the plate's outer edge near the top. Now that the shoulder sits up on the neck, it no longer meets the rim, and the rim would sit under the bezel's edge, so it's off.
- **Sensor position:** `sensor_setback` sets where the sensor's front sits relative to the corner tab's nut face. The sensor front's distance from the box wall is `corner_t` + `sensor_setback`, so −3 gives 1.4 mm. The render echoes it.

## Default dimensions

| Parameter | Default | Notes |
|---|---|---|
| `sensor_t` | 15.5 | Measured: 5 mm body in the cradle + 10.5 mm bezel |
| `sensor_setback` | −3 | Sensor front 1.4 mm from the box wall |
| `bezel_grow`, `bezel_t` | 0, 10.5 | Dummy sensor: the bezel has the plate's outline (+ `bezel_grow`); the back body fills the cradle pocket |
| `vent_from_back`, `vent_t`, `vent_w` | 6.75, 1.35, 8.8 | Measured: the air vent on the sensor's top face |
| `vent_clear` | 5 | Open space between the sensor's top and the block/shoulder. Sets how low the holder hangs |
| `gusset`, `gusset_clear` | true, 0.8 | Curved gusset under the shoulder; stops this far above the sensor's top |
| `corner_t`, `corner_hole_to_tip`, `corner_flat_above` | 4.39, 16.0, 8.6 | Measured from the corner piece |
| `block_t` | 8 | Screw block plate on the corner tab. Sized so an M3 × 16 runs through the block's nut and ends flush with its back face |
| `block_above_hole` | 6.5 | Stay under `corner_flat_above` |
| `step_gap`, `wall_clear` | 0.3, 0.2 | Block step to the tip; block front to the wall |
| `arm_w` × `arm_t` | 24 × 4 | Holder arm |
| `arm_clear_t`, `arm_clear_w` | 0.3, 0.3 | Slot = arm + these (the ribs take up the gap) |
| `rib_crush` | 0.04 | How much each rib is squashed, on top of the gap. Set from `test_ribs`: secure, and easy to pull out in the box |
| `rib_r`, `rib_xs`, `rib_lead` | 0.6, [−8, 0, 8], 2 | Rib radius, positions on the broad faces, fade-out length |
| `shoulder_d`, `shoulder_gap` | 1.5, 0.1 | Shoulder: extra thickness each side; gap to the block when fully in |
| `shoulder_r`, `shoulder_flare`, `shoulder_chamfer` | 1.5, 3, 0.4 | Shoulder shape: rounded corners, flare at the plate, softened top edge |
| `hood`, `hood_wall`, `hood_inset`, `hood_h` | false, 2, 0.5, 5 | Edge rim (off): width, overlap onto the plate, height above the plate |
| `hood_full`, `hood_end` | 8, 22 | Rim full height to this far below the plate's top edge, then sloping away to nothing |
| `slot_wall`, `slot_side_wall` | 2, 3.8 | Plastic above/below and either side of the slot |
| `nut_flats` × `nut_depth` | 5.6 × 2.8 | Tested with `test_nuts` (5.7 was loose) |
| `box_wall_t` | 3.6 | Box wall, worked out from an M3 × 8 ending at the corner tab's nut. Only used for the screw echo |
| Plate, cradle, magnets | as the plugin | `cradle_clearance` −0.4, `magnet_d` 9.98, `slot_bump_h` 0.2, tested on the plugin |

## Screw

**Use an M3 × 16.** An M3 × 8 ends just at the end of the corner tab's own nut, so the box wall plus the corner tab is about 8 mm. The block is 8 mm thick so that the extra 8 mm of an M3 × 16 runs through the block's nut and ends flush with its back face. The render echoes where the screw reaches the nut for your `box_wall_t`.

## Printing

**No supports on either part.**

- **Holder:** back face down, cradle lip up (already oriented). The arm stands up from the plate's top edge; its ribs and shoulder only narrow going up, so nothing overhangs. Block automatic supports from the magnet push-out windows, as with the plugin.
- **Screw block:** back face down, the face away from the corner piece (already oriented).
  - The nut pocket and the slot open on the bed, and the pocket mouth has a 0.3 mm chamfer against elephant's foot.
- **Nut:** press an M3 nut into the pocket on the block's back face. It has to stay put while the screw finds it from the other side.
- **Magnets:** the same as the plugin. Slide them in from the side edges and push them out through the back windows. Check polarity against the sensor first.

### Test prints first: `part = test_all`

- **`test_ribs`:** one solid screw block (engraved "ribs") and an arm stub for each value in `test_rib_crushes` (now just 0.04; tested 0.04 to 0.3), engraved. Each stub includes the top of the shoulder.
  - Push each stub in until the shoulder stops it. Bigger number = tighter.
  - Pick the one that goes in with a firm push, doesn't wobble, and pulls out by hand. Set `rib_crush` to it.
  - Try each stub only a few times: the ribs squash a little more every time, so the first push is the true feel.
  - The block is a finished screw block, so keep it.
- `test_nuts`, `test_cradle` and `test_magnet_slots` are still there if you need them; they aren't in `test_all`.

## Part options

| `part` | Output |
|---|---|
| `holder` | The holder (the default) |
| `block` | The screw block |
| `plate` | Both printable parts |
| `preview` | Both parts on a stand-in corner tab and box wall, with a dummy sensor |
| `preview_holder` / `preview_block` / `preview_sensor` / `preview_corner` / `preview_wall` | Each preview piece alone (for the 3D viewer) |
| `section` | Cut-away through the screw |
| `test_ribs` | One screw block and an arm stub per `test_rib_crushes` value |
| `test_nuts` | Nut pocket bar, 5.6 to 5.9 across the flats |
| `test_magnet_slots` | Side-loading magnet slot bar |
| `test_cradle` | The bottom 28 mm of the holder |
| `test_all` | `test_ribs` |

The corner piece isn't included (see Credits). Its tab and the box wall in the preview are simple stand-ins. The real corner piece was checked against both parts in OpenSCAD, and nothing touches.

## Status

Printed and in use. My final fit was `rib_crush` 0.04 (secure, and still easy to pull out inside the box) with an M3 × 16 screw. The rib fit depends on the printer, so **print `test_ribs` and choose your own value**. See [DESIGN_LOG.md](DESIGN_LOG.md) for how the design evolved.

![The holder installed under the corner piece, sensor showing through the box wall](images/installed.webp)
