# Design log: Gridfinity shim bin

Designed with Claude as an agentic CAD partner, November 2026.

## Brief

A Gridfinity holder for printed flat shims (MakerWorld model 75104). An open bin is fine as long as it has removable dividers with tabs. Shim dimensions were measured from the supplied 3MF:

- 101.6 × 28.7 mm (4" × 1⅛") rounded rectangles
- Thicknesses 6.35 / 4.76 / 3.18 / 1.59 / 0.79 mm (¼" to 1/32"), 13 of each

## Round 1: concept check

The agent sketched an open bin with wall slots and tabbed dividers before seeing the shims. I asked whether only width and depth mattered. Answer: they set the footprint and height, but thickness × count sets how long each compartment must be (about 217 mm of shims in total).

Proposal: stand the shims on the long edge, length across a 3-unit-wide bin, 4 units tall. Either one 3×6 bin, or 3×4 + 3×3. A 3×4 + 3×2 split was rejected: the extra end walls eat the spare room, leaving only ~1 mm of finger space per section.

## Round 2: side-to-side play

Looking at the to-scale side view, I pointed out the ~9.5 mm of play at each end of the shim (a 3-unit bin is ~121 mm inside). Fix: solid side walls about 11 mm thick, leaving ~1 mm clearance per end. The thick walls also carry deeper divider slots, and a finger channel along the top of each wall lets you pinch the shims.

## Round 3: first model

I asked for the bin length to be parametric so it can be any number of grid units.

- `grid_x` sets the length; `grid_y` auto-sizes to the smallest width that fits shim + walls.
- `bin_sizes` picks which shim sizes go in the bin. The preview lays out the stacks and snaps a divider into the first free slot after each stack, and the console warns if they don't fit.
- Slots on a fixed pitch along the full length, so dividers can go anywhere.
- Dividers label the compartment behind them, print flat, and have chamfered bottom corners for an easier start into the slots.
- `test_fit` is a real 3×1 slice of the bin with five slot clearances engraved on the floor.

Written without an OpenSCAD install; first rendered in the 3D mockup viewer after Round 7.

## Round 4: preview overflow

With `grid_x` set to 3 or 4, the preview drew shims past the end wall. The only warning was in the console, which the viewer doesn't show. Fix: the layout now places a stack only if it fits completely, and stops at the first one that doesn't. The `dividers` part follows the same list, so it never makes dividers for sizes left out.

## Round 5: transport lid

I asked for a lid that's easy to remove but secure for travel, and to keep a lidless version unless the bin looks fine without one.

- The lid drops into the stacking lip, so it can't slide. Its locating ring is hollow and trimmed over the cavity so it clears the shims and divider tabs.
- Flexible tongues on the long walls hook into pockets. They sit in recesses so the closed bin still fits the grid. Release by lifting the tongue tips outward.
- One bin file: `lid_latches` toggles the pockets. With them on, the bin is unchanged apart from small recesses on the outside of the long walls, so it doesn't need a separate lidless version.
- The hook catches are kept below the finger channel so the side wall stays solid. The latch tip is clamped above the feet on short bins.
- Added `test_lid` to the coupon plate.

## Round 6: printable latches

I pointed out that the lid hooks were unprintable overhangs with the lid printed top-down. The agent also flagged that the upright tongues flex across layer lines. Options it drew up: (A) 45° snap hook, (B) separate clips printed flat, (C) corner magnets. I chose A and proposed sloping both faces of the hook.

- Detent hook with two slopes: a 30° lead-in for easy on, and a 45° retention face (the firmest angle that prints unsupported) that pulls straight off.
- The bin's catch is a matching V-notch, so the bin has no overhangs either.
- Tongues 2.0 × 16 mm (were 1.6 × 14), with root fillets. The lid's locating ring is slit around each tongue so it flexes along its full length.
- The latch was lowered so the notch stays below the finger channel, with a console warning if settings make them meet.
- The test lid has four latches with hook depths 0.8–1.5 mm, engraved on top. The test bin is now 4u so it matches the real latch height.

## Round 7: latch-free lid

I asked for `lid_latches = false` to also give a lid without latches, for people who want a lid but don't need it secured. The setting now controls both sides: tongues on the lid and notches in the bin. Off gives a plain drop-on lid located by the stacking lip.

## Next

- [x] Render and review in the viewer (exploded preview: bin, shims, dividers, lid)
- [ ] Test prints (`test_all`): shim end clearance, slot clearance, baseplate fit, lid latch feel
- [ ] Final print and photos
