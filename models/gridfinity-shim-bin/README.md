# Gridfinity shim bin

<a href="https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/gridfinity-shim-bin/manifest.json"><img src="images/preview.png" alt="Gridfinity shim bin in the 3D mockup viewer, exploded: lid, dividers, shims and bin (click to open)" width="480"></a>

An open Gridfinity bin for flat 3D-printed shims ([Flat Shims 1/4, 3/16, 1/8, 1/16, 1/32 on MakerWorld](https://makerworld.com/en/models/75104-flat-shims-1-4-3-16-1-8-1-16-1-32)). The shims stand on their long edge with the 4" length running across the bin. Removable dividers with label tabs slide into slots along both side walls, so compartments can be re-sized at any time. Thick side walls keep the shims from sliding sideways, and a finger channel along the top of each wall lets you pinch a shim by its ends. An optional lid for transport drops into the stacking lip and clips on with flexible latches.

**[▶ View in 3D](https://sirmeili.github.io/3d-mockup-viewer/openscad/viewer.html?manifest=https://raw.githubusercontent.com/sirmeili/3d-models/refs/heads/main/models/gridfinity-shim-bin/manifest.json)**

## Default dimensions

| Parameter | Default | Notes |
|---|---|---|
| `grid_x` | 6 | Bin length in grid units. 6 holds 13 of each of the five sizes. |
| `grid_y` | 0 (auto → 3) | Smallest width that fits the shim plus side walls |
| `height_u` | 4 | 28 mm rim; shims stand ~7 mm above it |
| `shim_length` | 101.6 | Measured from the 3MF |
| `shim_end_clearance` | 1.0 | Per end; cavity is 103.6 mm |
| `bin_sizes` | `[0,1,2,3,4]` | Which shim sizes go in this bin, front to back |
| `slot_pitch` | 5 | Divider positions along the bin |
| `slot_clearance` | 0.3 | Slot = divider + this. Tune with `test_fit` |
| `lid_latches` | true | Latch pockets on the long walls. `false` = plain bin |
| `tab_style` | text | `text` (raised size), `blank` (for a label), `grab` (finger hole) |

### Two-bin layout

For two smaller bins instead of one 3×6 (it prints on a 180 mm bed and leaves more finger room):

| Bin | `grid_x` | `bin_sizes` |
|---|---|---|
| Thick shims | 4 | `[0, 1]` (1/4", 3/16") |
| Thin shims | 3 | `[2, 3, 4]` (1/8", 1/16", 1/32") |

If a combination doesn't fit, the console prints a warning.

## Lid

The lid locates in the bin's stacking lip (the way a stacked bin does) and is held by flexible tongues on the long sides (one per side, or two on bins longer than 3 units). Each tongue ends in a detent hook sloped on both faces that snaps into a matching V-notch in the bin wall:

- **Lead-in face** (`leadin_angle`, 30° from vertical): a shallow ramp, so the lid pushes on easily.
- **Retention face** (`retain_angle`, 45° from horizontal): the firmest angle that still prints without supports.
- **To remove**, pull the lid straight up. No prying.

Other details:

- Grip strength: `hook_d` (deeper = firmer), `latch_t` (thicker = stiffer) and the two angles.
- The tongues sit flush in recesses, so the closed bin still fits the 42 mm grid.
- The lid clears the divider tabs and the shims (`lid_headroom`).
- The lid prints top-down, so the tongues flex across layer lines. They are 2 mm thick, 16 mm wide, filleted at the root and free over their full length. PETG is recommended for the lid.
- `lid_latches = false` gives a plain drop-on lid (still located by the stacking lip, no tongues) and a bin with no notches. Use it if you want a dust cover rather than a travel lid, or no lid at all. With `true`, the bin is the same apart from small recesses on the outside of the long walls, and works fine on its own.

## Printing

- Orientation: bin on its feet; dividers flat, label up; lid top-down, tongues up (all output already oriented).
- Supports: none.
- Test prints first: `part = test_all` (a 3×1 slice of the bin plus one divider). Check that:
  - a shim drops in with a little play (`shim_end_clearance`);
  - the divider slides into the slots without forcing. Slot clearances increase in +X and each one is engraved on the floor; set `slot_clearance` to the best one.
  - it seats on your baseplate;
  - the test lid snaps on and pulls off with the grip you want. It has four latches with different hook depths (`test_hook_depths`, engraved on the lid top); set `hook_d` to your favourite.
- The thick side walls are solid in the model; your slicer's sparse infill keeps them light.

## Part options

| `part` | Output |
|---|---|
| `bin` | Printable bin |
| `dividers` | One divider per compartment break, labelled, plus `extra_dividers` blanks |
| `lid` | Printable lid |
| `preview` | Bin + dividers + shims, laid out automatically |
| `preview_closed` | Same, with the lid on |
| `section` | Cut-away of the preview |
| `test_fit` | 3×1 slice of the bin with slots of different clearances |
| `test_divider` | Short blank divider to match `test_fit` |
| `test_lid` | Lid for `test_fit` |
| `test_all` | All three test parts on one plate |

## Status

See [DESIGN_LOG.md](DESIGN_LOG.md).
