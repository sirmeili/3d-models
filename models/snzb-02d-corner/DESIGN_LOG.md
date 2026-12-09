# Design log: SNZB-02D holder for the filament-box corner piece

Designed with Claude (Claude Code) as an agentic CAD partner, December 2026.

## Brief

A version of the [SNZB-02D holder plugin](../snzb-02d-plugin/) that mounts on the inner corner piece of my filament boxes instead of the hygrometer Holder Base. The corner piece screws into the inside of the cereal container and makes the filament go round the top of the box instead of catching in the corner. It already has an M3 screw and a captive nut.

- The holder sits behind the corner piece's tab with a second captive nut, on the same screw.
- Start from the existing SNZB-02D model, which has the magnet slots I need.
- The sensor must stay the same way up. On the plugin the tab comes out of the bottom; here the mount comes out of the **top**.
- The sensor sits 1 mm behind the face of the corner piece, so the bracket has to sit back a bit.

Inputs: `corner-bracket_x2.stl` (the corner piece, from [The Ultimate Cereal Container Filament Drybox](https://www.printables.com/model/1305684-the-ultimate-cereal-container-filament-drybox-offi) by [GunplaMark](https://www.printables.com/@GunplaMark) on Printables, CC BY-NC 4.0; credited, not included) and a photo of the boxes with the corner pieces installed.

### Measured from the corner piece STL

- One piece, 76 × 74 × 100 mm. An L of 4.39 mm walls with a curved fin. Drawing: [images/corner-piece.svg](images/corner-piece.svg).
- **Screw tab:** 4.39 thick, 39.4 wide, with a Ø3.2 hole 16.0 mm from the tip. The M3 nut pocket is 5.66 across the flats and 2.8 deep, and opens on the inside face.
- The inside face is flat from 8.6 mm above the hole to the tip; above that it curves into the fin.
- **Back wall:** a second Ø3.2 hole, 60 mm up, with no nut pocket.

## Round 1: concept check

- Sent a to-scale drawing of the corner piece as I read it, and asked:
  - how it sits in the box;
  - which screw the holder shares;
  - which face the 1 mm is measured from;
  - the screw length.
- Answers:
  - From the photo: the corner piece sits at the top of the box, with its tab hanging down the inside of the front wall.
  - The screw comes in from outside, through the box wall and the tab, into the tab's nut. It then carries on through the new holder into a second nut, so the holder comes off for battery changes without removing the corner piece.
  - The face is the side with the nut recess.
  - Screw length: whatever the stack needs, chosen from what I have.
- Mockup 1 ([images/mockup-1.svg](images/mockup-1.svg)):
  - the holder's tab lies on the corner tab's nut face, with its own nut on the far side;
  - an arm runs from the top of the plate forward to the tab;
  - the sensor front is 1 mm behind the face, and the plate is the plugin's.
- "The holder could hang down a bit more so the top of the sensor isn't encapsulated between the bracket and the corner part, which would give me more room for filament behind the sensor."
- Mockup 2 ([images/mockup-2.svg](images/mockup-2.svg)) moved everything down so the arm starts 2 mm below the corner tab's tip.
  - It also proposed an optional **foot**: below the tip, the holder's tab would otherwise stand 4.4 mm off the wall with nothing behind it.
- Sensor measured: **15.5 mm thick**, made up of the 5 mm body that sits in the cradle (the lip is 5 mm, as in the plugin) and a 10.5 mm bezel.

## Round 2: first model

- `snzb_corner.scad`, with the plugin's plate, cradle and side-loading magnet slots copied unchanged (the tested values carry over). The Holder Base tab and neck are gone.
- **Mount**, all derived from the stack along the depth:
  - the plate back is at 0, the sensor front at 4 + 15.5;
  - the corner tab's face is 1 mm further (`sensor_setback`), and the box wall is a further 4.39.
  - The holder tab (4.4 × 24) lies on the corner tab's face and reaches 6.5 mm above the hole, on the flat part (`corner_flat_above` = 8.6).
  - The nut pocket (5.7 flats × 2.8) opens on the tab's back face.
- **Arm** from the top of the plate (overlapping it 1 mm) to the tab. The arm top is 2 mm below the corner tab's tip, and the sensor top (height still a guess) is about 4 mm under the arm and 10 mm below the tip. That's 3 mm lower than mockup 2, because the arm sits on top of the plate instead of overlapping its top edge.
- **Foot** (on by default): fills the gap down to the wall below the tip and stops 0.2 short, so the screw clamps the two tabs and not the foot. It resists the sensor's weight rocking the holder about the screw.
- **45° fillet** inside the arm/tab corner (`mount_fillet` = 3), to stiffen the bend that carries the weight. It prints without support.
- **Fit check:** imported the real corner-piece STL into the holder's frame and intersected the two. The result was empty, so nothing collides. The tab top clears the fin root by about 2 mm.
- **Screw:** box wall + 8.8 mm. M3 × 12 with a 2 mm wall (the wall thickness is a guess).
- **Printability:** printed plate-down like the plugin, the tab is a 24 × 31 mm shelf 16 mm up and needs slicer support. Its nut pocket opens downward onto that support.
  - Other orientations were worse: on its side the cradle's upper side wall becomes a 5 mm overhang and the bed contact is a curve; standing up, the arm becomes a 20 mm shelf. So this matches the plugin, where I already accepted a supported tab.
- **Test coupons:**
  - `test_nuts`: pockets 5.6 to 5.9, printed opening upward;
  - `test_mount`: the real mount, cut below the arm;
  - `test_cradle` and `test_magnet_slots`, the same as the plugin.
- Rendered every part in OpenSCAD with no errors or warnings.

## Round 3: small fixes between prints

- Added the credit for the corner piece: [The Ultimate Cereal Container Filament Drybox](https://www.printables.com/model/1305684-the-ultimate-cereal-container-filament-drybox-offi) by GunplaMark, CC BY-NC 4.0.
- I set `sensor_setback = -3`, which puts the sensor front 1.4 mm from the box wall (`corner_t` + `sensor_setback`).
- A typo, `mount_above_hole = .5`, cut the nut pocket through the top of the tab. Flagged and fixed back to 6.5.

## Round 4: test prints, then splitting the mount

Test results:
- **`test_nuts`:** 5.6 across the flats is the best fit.
- **`test_mount`:** printed with the default 5.7 pocket, which felt loose. The nut pocket and the plastic around it came out poorly over the support, and I don't trust it to be secure.

"Could we somehow split the part that screws in from the mount and do something like a slot that the mount slides into? This would mean the part that screws in can be printed on that face." I asked to discuss it with diagrams before changing the model.

- **Options**, drawn to scale in [images/split-options.svg](images/split-options.svg):
  - **A, vertical plug like the plugin:** the screw block has a socket that opens downward, and a tab on the holder pushes up into it. Turned down: gravity pulls the tab out, and the holder's tab still needs support.
  - **B, the arm slides into the screw block (chosen):** the screw block steps under the corner tab's tip to the wall and has a slot below the tip. The arm on the holder pushes into it toward the wall. Neither part needs supports, the weight presses sideways on the joint, and the sensor stays where it was.
  - **C, keep one piece with a heat-set insert or self-tapping screw.** Turned down: the underside still prints over support, and a battery change still means unscrewing.
  - **D, hook or ledge (lift off).** Turned down: it needs room above, and the holder could fall off if the box were tipped.
- **"How can we ensure it's a secure connection? Should it go all the way through the screw block?"** Yes ([images/joint-closeup.svg](images/joint-closeup.svg)):
  - The slot goes right through: 8.6 mm of engagement instead of 5.5.
  - The arm end stops at the wall.
  - The step under the corner tab's tip carries the weight.
- **Locking the arm:**
  - Proposed a 1.75 mm filament pin across the joint (the drawing shows this version).
  - Corrected my first snap idea: spring fingers on the arm would bend across the print layers.
  - I chose a **tool-free snap** instead ("the filament pin would be fiddly in the space we have"), with test prints to tune it.

Built:
- **Two parts:**
  - **holder:** plate, cradle and magnets unchanged. The arm is a plain 24 × 4 mm wall from the plate's top edge to 0.2 mm off the box wall, with a chamfered end and a V notch in each side.
  - **block:** the screw block.
    - It's a 4.4 mm plate on the corner tab's nut face, with the screw hole and the nut pocket (`nut_flats` = 5.6, with a 0.3 mm mouth chamfer).
    - Its lower part sits under the tip and reaches the wall, with the arm slot (arm + 0.3) right through it.
- **Spring fingers in the block:** each side wall of the slot is a 1.6 mm finger, rooted 10 mm above the slot and free at the slot's bottom, with a 0.6 mm through-slit all round.
  - The finger runs up and down and flexes sideways, both in the block's layer plane, so it bends along the layers.
  - It's recessed 0.3 mm at the front, so the corner tab can't pinch it.
  - Its bump has a 30° lead-in and a 45° hold face, and drops into a matching notch in the arm.
- **Printing:** both parts print back-face down with no supports.
  - The block's nut pocket and slot open on the bed.
  - The bump's lead-in is a 60° underside.
  - The arm notch's upper face is 45°.
- **Rough numbers:** each finger pushes back about 1.3 N at a 0.4 mm bump, so pulling the holder out takes about 5 N and pushing it in about 3 N. The holder and sensor weigh about 0.5 N.
- **Fit check:** placed the real corner-piece STL in the model and checked the overlap of each pair: block and corner piece, holder and corner piece, holder and block. All three are empty, so nothing collides, and the bump sits in its notch when clicked in.
- **Removed:** `test_mount`, the foot and the arm fillet (the block takes over both jobs).
- **New coupons:**
  - `test_snap`: four complete screw blocks with bump heights 0.3 to 0.6, each with a matching arm stub, engraved.
  - `test_arm`: arm stubs for slot clearances 0.2 to 0.4, labelled "gap".
  - `test_all` is now these two.
- Rendered every part in OpenSCAD with no errors or warnings.

## Round 5: the snap took a set; crush ribs instead

- **Test results:** the 0.4 block printed badly. The 0.6 bump clicked in but felt loose, especially when the arm wasn't pushed all the way in. The stub also slid on past the block's front. The spring fingers had bent out and stayed bent (PLA took a set), so the click had gone.
- **Why it slid through:** nothing stopped the arm going deeper. The notch's back face is the shallow 30° slope, so the bump rides out of it going in just as easily. In the box the wall would stop it, but not on the bench.
- **Options drawn** ([joint-options-2.svg](images/joint-options-2.svg)):
  - **A. Solid slot, crush ribs and shoulder:** chosen. Nothing bends, ribs forgive print accuracy, and the shoulder sets the depth.
  - **B. Tapered arm wedged into a tapered slot:** turned down. The depth depends on print accuracy, and a wedge can jam or work loose.
  - Magnets: don't fit, since the 10 mm magnets are wider than the block allows. Thicker or PETG spring fingers: they'd still take a set over many battery changes.
- **Key point:** the slot carries the weight (it pulls across the arm), so the joint only has to stop wobble and keep the arm from sliding out.
- **Built:**
  - Removed the spring fingers, bumps, notches and slits; the slot is solid, with 3.8 mm side walls (`slot_side_wall`), so the block is the same width.
  - Crush ribs on the arm: round ridges (r 0.6), three on each broad face and one on each edge, 0.2 mm bigger than the slot (`rib_crush`). They fade out over 2 mm near the arm end.
  - Shoulder: the arm thickens 1.5 mm each side behind the block and stops 0.1 mm off the block's back face. At the user's request it blends in: full arm width, rounded corners (r 1.5), a 0.4 mm softened top edge, and a 3 mm flare out to the plate. It bears about 0.8 mm deep on the plastic above and below the slot.
  - New coupon `test_ribs` (one solid block + stubs at `rib_crush` 0.1 / 0.2 / 0.3). `test_snap` and `test_arm` removed; `test_all` is `test_ribs`.
  - `section` now cuts each piece separately, so the cut faces keep their colours.
- **Fit check:** with the ribs turned off, holder/block, holder/corner and block/corner overlaps are all empty. With them on, the only overlap is the ribs inside the slot. Moving the block 0.15 mm toward the holder makes the shoulder touch it, so the 0.1 mm gap is real.
- Rendered every part in OpenSCAD with no errors or warnings.

## Round 6: the shoulder blended along the edge

- **Asked:** blend the shoulder's sides down along the holder.
- **First try (wrong):** a rim following the sensor's top edge, 1.5 mm off it, on the plate face like the cradle lip. The user pointed out it would get in the sensor's way, and that they meant along the plate's **edge**, not on its face.
- **Built:**
  - `hood()` is now an edge rim: a 2 mm band along the plate's outer edge (0.5 mm over the edge, the rest outside), 5 mm above the plate. It runs round the top corners and down both sides, full height for 8 mm below the top edge, then slopes down to the bed by 22 mm, so the part outside the plate fades out too. The slope is a top surface, so no supports.
  - It ends above the magnet slot mouths (there's a warning if `hood_end` reaches them).
  - The shoulder flares out to the rim's height and narrows to the arm width above it, so it slopes down into the rim.
  - `hood = false` turns it off.
  - New `sensor_2d()`, used by the dummy sensor.
- **Checks:** the rim doesn't touch the dummy sensor (about 5 mm away). Block, holder and corner piece overlaps are still empty with the ribs off. Every part renders with no errors or warnings.

## Round 7: the sensor's air vent, and the real sensor shape

- **User:** the sensor breathes through a vent on its top face (6.75 mm from the back, 1.35 mm front to back, 8.8 mm wide), right under the shoulder. Then, with a photo of the sensor in a print of the original holder: the sensor fills the whole mount. The dummy sensor (52.5 mm tall inside the cradle) was wrong.
- **What that meant:** the bezel has the plate's outline, so the sensor's top is at the plate's top edge. The arm, shoulder and block would all have run into it.
- **Built:**
  - Dummy sensor: back body (5 mm, the cradle pocket's outline) plus bezel (10.5 mm, the plate's outline), with the vent cut in its top. `sensor_h` is gone.
  - `vent_clear` (5): the arm's height is worked out so the block's underside is that far above the sensor's top, and a flat neck (`plate_t` thick, as wide as the shoulder's flare, rounded) joins it to the plate behind the sensor. The holder hangs about 8.15 mm lower than with the arm on the plate's edge.
  - The render echoes the vent gap: 5.65 mm under the shoulder, 5 mm under the block.
  - Edge rim turned off by default: the shoulder no longer reaches the plate's edge, and the rim would sit under the bezel.
  - Drew [vent-clearance.svg](images/vent-clearance.svg) to compare (it still shows the old sensor guess).
- **Checks:** no overlap between the new dummy sensor and the block, the holder (above the cradle lip) or the real corner piece. Block, holder and corner piece overlaps still empty with the ribs off. Every part renders with no errors or warnings.

## Round 8: gusset under the shoulder

- **Asked:** with the room above the sensor, add a curved gusset from the shoulder down to just above where the sensor starts, for strength.
- **Built:** `gusset_part()`, a concave quarter-round in the corner between the shoulder's face toward the sensor and the neck, as wide as the arm (24 mm). Its radius comes out of the layout: it ends `gusset_clear` (0.8) above the sensor's top, so about 4.85 mm now. It reaches 8.85 mm off the bed, below the bezel (9.05) and well behind the vent (10.8), so the 5 mm air gap over the vent is unchanged. A warning fires if it would reach the bezel's height. Its curved face looks up as printed, so no supports.
- **Checks:** no overlap with the dummy sensor, the block or the real corner piece. Every part renders with no errors or warnings.

## Round 9: blending the gusset into the shoulder

- **Asked:** blend the gusset into the shoulder better; it was a flat-sided 24 mm extrusion with hard ends.
- **Built:** the gusset is now thin rounded slices hulled in pairs along the quarter-round. Each slice narrows with height, from the neck's width (30) at the bottom to the arm's (24) where it meets the shoulder, with the shoulder's rounded corners (r 1.5). The shoulder's flare now narrows over the same height (the gusset's radius, about 4.85), so its sides carry straight on from the gusset's. Still no overhangs: it only narrows going up, and the curved face looks up.
- **Checks:** no overlap with the dummy sensor, the block or the real corner piece. Every part renders with no errors or warnings.

## Round 10: thicker screw block

- **Asked:** a thicker block, for more engagement. Asked how thick it could reasonably go.
- **Limits worked out:** the block's front stays on the corner tab, so extra thickness goes toward the holder. Checked 6, 7 and 7.5 mm against the real corner piece: no collisions, sensor and vent gap unchanged. The limit is the shoulder, which gets shorter; past about 7 mm it's no taller than the gusset (~4.9 mm).
- **Chosen:** `block_t = 6.5` (user's choice; they have screws up to 12 mm).
  - Slot depth 8.6 → 10.7 mm; plastic behind the nut 1.6 → 3.7 mm; shoulder height above the neck 8.0 → 5.9 mm.
  - The screw echo now reports where the screw reaches the nut (the nut sits at the bottom of its 2.8 mm pocket): 10.1 mm under the head to reach it, 12.5 through it, for a 2 mm box wall. An M3 × 12 gets about 1.9 mm of thread into the nut.
  - New warning if `block_t` leaves the shoulder barely taller than the gusset.
  - The arm stub in `test_ribs` still includes the shoulder's top, so the coupon tests the 6.5 mm block as it is.
- **Checks:** no overlap between the sensor, holder, block and real corner piece (ribs off). The shoulder still stops 0.1 mm off the block. Every part renders with no errors or warnings.

## Round 11: block sized for an M3 × 16

- **User:** the M3 × 8 they use now ends just at the end of the corner tab's nut. They have up to M3 × 16, and asked to size the block so the extra 8 mm is used.
- **Worked out:** box wall + corner tab = 8, so `box_wall_t` = 3.6 (not the 2.0 guess). With the nut at the bottom of its 2.8 mm pocket, an 8 mm block puts the M3 × 16's end flush with the block's back face, through the whole nut (reaches the nut at 13.2, through it at 15.6).
- **Built:**
  - `block_t = 8`; slot depth 12.2 mm; 5.2 mm of plastic behind the nut.
  - The shoulder is now 4.4 mm tall above the neck. The gusset's radius is capped so it still meets the shoulder's face below its top: about 3.7 mm, ending about 2 mm above the sensor. The shoulder's flare follows it.
  - The arm stub's length now follows the block, so `test_ribs` still includes 2.4 mm of shoulder.
  - Replaced the old "block lower than the cradle lip" warning (no longer meaningful) with one for the block reaching the neck; the shoulder-height warning now fires below 3.5 mm.
- **Checks:** no overlap between the sensor, holder, block and real corner piece (ribs off); the shoulder still stops 0.1 mm off the block. Every part renders with no errors or warnings.

## Round 12: rib fit from the test print

- **Asked:** the user tested the ribs and picked 0.04: still secure, but easier to pull out with the holder in the container.
- **Changed:** `rib_crush` 0.2 → 0.04. `test_rib_crushes` is now `[0.04]` (the user's edit).
- **Screw:** the user confirmed an M3 × 16 fits perfectly through the 8 mm block, so `box_wall_t` 3.6 holds.

## Round 13: cleanup before merge

- **Asked:** remove code left from features we dropped, and put every test coupon back in `test_all`.
- **Removed:**
  - The edge rim (`hood` and its five settings, the `hood()` module, its three warnings, and the `hood` branches in the shoulder). It was off since round 7.
  - The fallback to the original arm-on-the-plate's-edge layout (`max(plate_h - 1, …)` in `arm_y0`, the checks in `neck()` and `gusset_on`, and the "hangs X mm lower" echo). The arm always sits on the neck now.
  - `bezel_grow`: the sensor's bezel is exactly the plate's outline (round 7).
- **Kept:** `test_nuts`, `test_magnet_slots` and `test_cradle`. `test_all` now lays out all four coupons on one plate.
- **Checks:** the holder, block and `test_ribs` have the same volume as before, so their shapes are unchanged. Every part renders with no warnings, and the clash checks are still empty.

## Next

- [x] Print `test_nuts`; set `nut_flats` (5.6)
- [x] ~~Print `test_snap` / `test_arm`~~: replaced by `test_ribs` (round 5)
- [x] Print `test_ribs`; set `rib_crush` (0.04)
- [x] Check an M3 × 16 ends flush with the block's back face (fits perfectly)
- [x] Full print and photos: installed and working (photo below)

![Installed in the filament box](images/installed.webp)
