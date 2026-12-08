# Design log: Sonoff SNZB-02D plugin

Designed with Claude (Claude Code) as an agentic CAD partner, December 2026.

## Brief

Hold a Sonoff SNZB-02D sensor in my filament storage boxes. I already use the **Holder Base** and the round-hygrometer plugin from [Printables 1345314](https://www.printables.com/model/1345314-modular-hygrometer-holder-for-ultimate-cereal-fila) (CC BY-NC 4.0), and I want a plugin for the SNZB-02D that drops into the same base. The base shouldn't change. A separate holder for the sensor exists on [Printables 829291](https://www.printables.com/model/829291-sonoff-snzb-02d-temperature-and-humidity-sensor-mo) (CC BY-NC-SA 4.0). Both originals must be credited: the hygrometer holder set is by Chir (@Chir_3369503), the SNZB-02D holder by spengineer (@spengineer).

Inputs: the three STLs (Holder Base, Holder Plugin Digital Round Hygrometer, SNZB-02D Holder). The Printables pages blocked automated access, so I pasted the licenses in.

### Measured from the STLs

- **Holder Base socket:** 10.0 × 3.0 mm, 5.0 deep, in an 18 × 4.73 mm block that stands 10 mm tall.
- **Round-hygrometer plugin tab:** 9.9 × 2.8 × 4.9 mm, flush with one face of the plugin. The plugin prints flat and stands upright in the socket. That leaves 0.1 / 0.2 mm clearance and 0.1 mm of air under the tab, so the plugin sits on the block.
- **SNZB-02D Holder:**
  - Plate: 59.6 × 62.6 × 4 mm. The outline fits a superellipse with n = 4 within ~0.05 mm.
  - Cradle: a U-shaped lip, 5 mm tall, around the bottom 25.3 mm. The pocket fits a superellipse 49.6 mm wide with n = 5.2, and sits 4.9 mm above the bottom edge.
  - Magnet pockets: two, Ø6 × 3.2 mm from the back, leaving a 0.8 mm skin toward the sensor. Centres at ±18.1 mm, just above the middle of the plate.

## Round 1: concept check

Sketched to scale ([images/concept.svg](images/concept.svg)): the original SNZB-02D plate and cradle, standing upright, with the round-hygrometer plugin's tab on the bottom edge going into the base socket.

Point raised: a 5 mm cradle lip only catches the bottom of the sensor. On a vertical plate, nothing stops the sensor tipping forward except the magnets. I offered two options: keep the magnets, or add a clip over the top.

Answers:
- Licenses: the SNZB-02D holder is **CC BY-NC-SA 4.0**, the hygrometer holder set is CC BY-NC 4.0. So this model is **CC BY-NC-SA 4.0**, recorded in its own [LICENSE.md](LICENSE.md) instead of the repo's default.
- Magnets: "I have a lot of 8 mm × 2 mm magnets, but let's include a test print so I can get the exact size. They tend to run small."

## Round 2: first model

- **Rebuilt parametrically** rather than importing the STL. The fitted superellipses reproduce the original cradle within 0.12 mm on average (0.27 mm worst), so the original's sensor fit carries over.
- **Tab:** same as the original plugin (socket minus 0.1 / 0.2 mm), flush with the back face. It overlaps the plate by 1 mm to fuse, and has 0.5 mm in-plane chamfers on the tip corners, which ease insertion and print cleanly.
- **Magnets:** pockets for 8 × 2 mm discs. The pocket depth comes from the skin (`magnet_skin` = 0.8, as in the original) rather than from the magnet, so the pull on the sensor is unchanged. The magnet sits at the bottom of a 3.2 mm pocket and is glued. Default `magnet_pocket_d` is 8.2 until the test bar is printed.
- **Top clip: deferred.** It needs the sensor's real height and thickness, and if the SNZB-02D's back is magnetic (as the original holder's design suggests), the magnets are enough.
- **Test coupons:**
  - `test_magnets`: pockets 7.6 to 8.6 mm at the real depth and skin.
  - `test_tabs`: tab thickness clearances 0.1 to 0.4.
  - `test_cradle`: the real part cut just above the cradle.
- Rendered every part in OpenSCAD with no errors or warnings.

## Round 3: first test prints

- **Magnets** measure 9.98 × 2 mm, not 8 × 2. I changed the test bar to 10.1 / 10.2 / 10.3 mm pockets myself and am testing.
- **Cradle** was a bit loose; I set `cradle_clearance = -0.6` and am testing.
- **Tab:** after test-fitting `test_cradle` in the filament box: "I think we need to move the tab to the front, even if that means it has to have supports on the tab."
  - Added `tab_side` (front / back), default **front**: the tab is now flush with the cradle-side face, which moves the plate 1.2 mm in the socket compared with the original plugin.
  - The tab then overhangs the bed by 1.2 mm. Slicer supports set to "build plate only" would also fill the magnet pockets, which open on the bed. So the part carries its own break-away pad instead (`tab_support`): 1.0 mm tall, one layer (`support_gap_z` = 0.2) below the tab, and 0.4 mm clear of the plate edge, so it touches nothing and snaps off.
  - The preview socket follows the tab, so the tab stays centred in it.
- Default `part` is now `plugin`, so opening the file shows the printable part instead of the preview with its stand-in socket (which looked like an offset tab).

## Round 4: removable magnets

Asked for a way to get the magnets back out, either push-out holes through the front or (my preference) side-loading slots with a push slot, so the holes "only need to be big enough for the magnets to slide in, but don't have to be a friction fit."

- Sketched both to scale ([images/magnet-options.svg](images/magnet-options.svg)):
  - A: Ø4 push-out holes through the front skin. Still a friction fit or glue.
  - B: side-loading channels. No glue; the magnet size matters less; the front skin is untouched.
- Recommended B, with a small bump at the mouth to keep a loose magnet in. I chose B and asked that it have a slot to slide the magnet out, especially with the bump.
- Built (`magnet_style = slot`, the new default):
  - Channel: magnet + 0.3 (10.28 × 2.3 mm), from the side edge to the magnet position. 0.8 mm front skin (unchanged pull), 0.9 mm back floor.
  - Bump: a shallow ramp on each channel wall, 1.5 mm in from the edge (`slot_bump_h` = 0.2, ≈0.1 mm interference with a 9.98 mm magnet). The walls are vertical, so the bumps print true.
  - Push slot: 4 mm wide through the back floor, mouth to magnet. At the inner end a notch reaches 2.5 mm past the magnet's edge at full channel depth, so a small screwdriver can catch the edge and push the magnet out past the bump.
  - `magnet_style = pocket` keeps the glue-in pockets.
- New coupon `test_magnet_slots`: four slots at the real thickness, with bump heights 0.15 / 0.2 / 0.25 / 0.3 engraved.
- Push slot refined from a slicer screenshot of a hand-made model of mine: the removal slot should be a **closed window** that doesn't run out to the edge.
  - The window is round-ended, 4 mm wide, through the back floor. It starts at the tool notch (2.5 mm past the magnet's inner edge, full channel depth).
  - It ends where a tool pushing the magnet's inner edge has carried the magnet's centre 1 mm past the bump (`push_past_bump`). That leaves ~5.5 mm of whole floor at the mouth, and the magnet sticks out ~3.5 mm to pull by hand.
  - Still prints flat with no supports: the window is a hole in the bed face.
  - The coupon now uses the real mouth length (11.7 mm), so the window tests true.
  - (I briefly asked to revert to the open slot, then confirmed the closed window.)
- Magnets measured 9.98 × 2 mm: `magnet_d = 9.98`.

## Round 5: tab to the very front

"It is still not pushed all the way to the front (the top as printed)." Round 3's "front" was the plate's front face (4 mm up). The front-most face is the top of the cradle lip (9 mm up).

- `tab_side = front` now puts the tab flush with the top of the lip (6.2 to 9.0 mm as printed). The tab still overlaps the plate edge by 1 mm, where it fuses to the lip's bottom wall.
- The previous position is kept as `tab_side = plate_front`; `back` is unchanged.
- The break-away pad grows to 6.0 mm tall, still one layer (`support_gap_z`) under the tab and 0.4 mm clear of the plate.
- The preview socket follows the tab: in the standing preview the tab's front face lines up with the front of the lip, centred in the socket.

## Round 6: sensor too thick - tab down and forward

"Even with the tab all the way out front, the sensor is too thick. Any way to bring the tab down and forward a bit? It looks like maybe it's 1-2 mm too close to the edge."

- Prototyped three options in a scratch copy and rendered them side by side, to scale, locked to the socket ([images/tab-offset-options.svg](images/tab-offset-options.svg)):
  - A: a shelf on the lip carrying the tab forward.
  - B: a neck raising the plate.
  - C: both.
- Recommended A, but I sent a photo showing the SNZB-02D's white front bezel overhanging the cradle lip, so nothing can rise above the lip. A's shelf would hit the bezel: "the tab has to be completely below that."
- Built C with that constraint ([images/tab-neck.svg](images/tab-neck.svg)):
  - `tab_drop` = 3: a full-depth neck under the plate's bottom edge. It sits on the bed (no support) and raises the plate 3 mm on the base.
  - `tab_forward` = 2: the neck reaches 2 mm forward of the lip face to carry the tab. That part stays `neck_gap` = 0.5 mm below the plate edge, so nothing rises above the lip anywhere at or above the plate edge (checked on the exported mesh).
  - Result: the sensor sits 2 mm further back from the edge and 3 mm higher. The break-away pad grows to 8.0 mm.
  - Warnings if `tab_forward` is used without enough neck.

## Round 7: slicer supports instead of the pad

"Can you remove the little support block? I don't need it. The printer uses less filament to print its own support."

- `tab_support` now defaults to false: no pad, and the slicer supports the tab. The option stays for printing with supports off.
- README: support only the tab (painter/enforcer), and block automatic supports from the magnet push-out windows and channels.
- I set `tab_forward = 3` (from 2) in the file myself.
- `cradle_clearance`: I mistyped it as −.07 and then fixed it myself. The file now has −0.4, which I'm still testing.

## Round 8: test-print results, final defaults

"The tab clearance I went with .2, tab_forward 4, cradle clearance -0.4. The cradle is a bit loose, but the magnets hold it."

- `tab_clearance_t` = 0.2: snug in the unmodified Holder Base socket.
- `tab_forward` = 4 (from 3): the sensor clears the box edge. The tab now sits 10.2 mm above the bed as printed.
- `cradle_clearance` = −0.4: slightly loose, but the magnets hold the sensor, so it stays.
- Status: Tested. All parts render with no errors or warnings.

## Next

- [ ] Set `slot_bump_h` from `test_magnet_slots` if magnets slide out on their own (default 0.2)
- [x] Print `test_all`; set `tab_clearance_t` and confirm `cradle_clearance`
- [x] Check that the magnets hold the sensor through the 0.8 mm skin, with the plugin upright
- [ ] Measure the sensor (height, thickness) if a top clip turns out to be needed
- [ ] Final print and photos
