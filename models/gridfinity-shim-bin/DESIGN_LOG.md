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

## Round 8: plate export

I wanted one export with every printable part as a separate object. Added `part = plate`: the bin, the lid (+Y) and the dividers (-Y), print-oriented and 10 mm apart. Each part is its own top-level statement, so OpenSCAD with lazy-union exports them as separate objects in a 3MF (the dividers come out as one object). In 2021.01 they merge into one mesh, but the slicer can split it because nothing touches.

## Round 9: test print feedback

I printed `test_all`. Findings:

- **Lid overhangs.** The lid failed on the sides. Cause: printed top-down, the locating ring hung inward ~2.85 mm off the skirt with nothing under it (about 2000 mm² of flat overhang on the full lid). I asked for no overhangs and a 45° chamfer back wherever something steps inward. Fix: the ring's inner faces now flare out at 45° to meet the skirt, so the ring grows out of it. Remaining overhang on the full lid is under 1 mm².
- **Gap beside the latches.** With the lid on it looked like it didn't close. The clips did register, and the 3D mockup showed why: the bin wall was notched away at the top corners of each tongue to clear the root fillets. On the 1-unit test bin those notches ran along almost the whole long side. Fix: the X-direction fillets are replaced by a gusset on the tongue's inner face (1 mm thicker at the root, tapering over 4 mm, joined to the skirt at 45°). It sits in the open space of the stacking lip, so the bin needs no relief cut and the top edge beside each tongue stays intact. Only the 0.3 mm flex slit along each tongue shows. A thicker root also helps more against bending than corner fillets did.
- **Divider slots.** 0.2 mm clearance was perfect, now the default. I suggested a small angle on each side of the divider's bottom edge so it self-centres; added a 0.5 mm 45° bevel on both faces (`divider_bevel`).
- **Hook depth.** I couldn't tell which of the four test latches was best, since they all clip at once, and wasn't sure what the numbers meant. They're how far each hook bites into the wall (mm). The README now says how to judge them one at a time: pull each tongue's tip outward until it lets go.

The lid and test lid need reprinting to check the overhang fix and the new tongue root.

## Next

- [x] Render and review in the viewer (exploded preview: bin, shims, dividers, lid)
- [x] Test prints (`test_all`): slot clearance (0.2)
- [ ] Reprint the test lid: overhang fix, tongue gusset, pick `hook_d`; also confirm shim end clearance and baseplate fit
- [ ] Final print and photos
