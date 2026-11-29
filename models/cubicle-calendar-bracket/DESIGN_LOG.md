# Design log: cubicle calendar bracket

Designed with Claude (Anthropic) as an agentic CAD partner, November 2026.

## Brief

A framed whiteboard calendar rests on top of a plywood cubicle wall (see the reference photo). I need a holder that:

- slides down over the wall as an inverted U, about 75 mm deep, friction fit (wall measured 19.56 mm, start at 20 mm);
- wraps and encloses the end of the calendar, about 75 mm up, friction fit (calendar measured 10.31 mm, start at 10.5 mm);
- lines up the calendar's end with the wall's end (their faces may not be coplanar);
- pivots between the two parts so one calendar can span two perpendicular walls.

## Round 1: concept check

Before any CAD, I asked for a picture of the agent's understanding. It produced end, front and top views, and asked four questions:

- Does a flat calendar cut diagonally across the corner? **Yes.**
- What kind of pivot? **Print-in-place, with the two parts solidly connected.**
- Should the clip have a floor? **Yes.**
- Wall thickness? **3 mm to start, adjustable.**

I also set two constraints: **use OpenSCAD**, and **include test prints for fitment**.

## Round 2: first model (keel pivot)

- The part prints lying on its outer end face, which turns the pivot axis horizontal so every clearance gap is a vertical wall.
- The pivot was a mushroom-headed pin captured in a pocket in the clip, with a keel holding the pin head up off the build plate during printing.
- Fit coupons were added: wall gaps, calendar slots and pivot clearances, each labeled with its size.

## Round 3: questioning the open back

**Q:** Why are the backs of the pivot open?
**A:** The keel needs a slot to swing through, and that slot also acted as a ±50° stop.
**Q:** What about a 30/60 corner? → The range went up to ±65°, at the cost of less retaining lip.
**Q:** Can the pin be fully enclosed? I'd prefer full rotation.

## Round 4: fully captive 360° pivot

The pivot was inverted. The clip now has a round disc on a shaft, which the strap encloses in a box: the strap's top below, side walls, and a ring on top with a teardrop hole for the shaft. The disc, ring, clip floor and strap all rest on the build plate, so nothing needs support, and there is no slot or stop. The retaining overlap went from a partial 2.5 mm lip to a full ring overlapping by about 5.6 mm. The calendar also sits 3 mm lower.

## Round 5: fixes from review

- **See-through rendering:** two cuts in the clip sat exactly on existing faces, which OpenSCAD's preview draws as holes. Both cuts now run slightly past those faces.
- **Pivot box 0.35 mm too wide:** the disc's radius was a fixed parameter with the clearance added outside it. Now the box walls line up with the strap legs and the disc radius is calculated as `wall_t/2 - pivot_clearance`.

## Round 6: test prints and in use

I printed `test_all`, but the best wall and calendar fits fell outside the default coupon ranges. So I widened the ranges, printed extra coupons until I found the right fit, then printed a pair with those values. They work on my cubicle.

| Parameter | Default | Measured | Chosen for my setup | Default coupon range |
|---|---|---|---|---|
| `wall_t` | 20 mm | 19.56 mm | **18.2 mm** | 19.4–20.2 mm |
| `cal_t` | 10.5 mm | 10.31 mm | **11.2 mm** | 10.1–10.9 mm |
| `pivot_clearance` | 0.35 mm | — | **0.25 mm** | 0.25–0.45 mm |

What the numbers say:

- **The wall gap ended up 1.36 mm *smaller* than the measured wall.** Most likely the 75 mm strap legs flex outward and pinch the plywood, so a gap smaller than the wall gives a firm grip.
- **The calendar slot ended up 0.89 mm *larger* than the measured calendar.** The clip has a floor and an end cap, so it is stiffer than the strap, and the calendar frame needs room to slide in.
- **The pivot turned freely at the tightest clearance tried.** The smallest coupon worked, so it may go even tighter.

So measuring with calipers is only a starting point. The right gap depends on how the part flexes, not just on the size of what goes into it.

**These values are for my wall, my calendar and my printer.** Wall boards, calendar frames and printers all vary, so anyone else should print `test_all` and choose their own values rather than copying these. Expect to widen the coupon ranges: `test_wall_gaps`, `test_cal_slots` and `test_clearances` are at the bottom of the `.scad` file's parameters.

![Close-up: the strap on the plywood wall and the clip on the calendar's end](images/in-use-closeup.png)

![The calendar held by a pair of brackets, one at each end](images/in-use-front.webp)

## Multi-object export

Added `plate` as another name for `pair`, so every model has a `plate` part. Each bracket is its own top-level object, so OpenSCAD with lazy-union exports them as two objects in a 3MF.

## Next

- [x] Print `test_all` and record the chosen values here.
- [x] Print a pair and test on the cubicle.
- [x] Add photos of the prints to `images/`.
