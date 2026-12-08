// =====================================================================
//  <Model name>  -  <one-line summary>
// ---------------------------------------------------------------------
//  What it is: <what the part does and what it holds / mounts to>.
//
//  Why <key feature>: <the reason it exists, so a later round can
//  tell whether it is still needed>.
//
//  Coordinates (all mm):
//    X = <direction>, 0 = <origin>
//    Y = <direction>, 0 = <origin>
//    Z = up, 0 = <bed / bottom face>
//
//  PRINT: <orientation> , no supports, because <reason>. All outputs
//  are already oriented for the bed.
// =====================================================================

/* [What to render] */
// part_a = printable part; plate = every printable part, laid out apart (one object each in a 3MF with lazy-union); preview = assembled; section = cut-away; test_* = fit coupons
part = "preview"; // [part_a, plate, preview, section, test_fit, test_all]

/* [Main dimensions] */
// Overall width (measured)
width = 40;     // [10:0.5:200]
// Overall depth (guess, check against the real part)
depth = 30;     // [10:0.5:200]
height = 20;    // [5:0.5:100]
wall = 2.4;     // [0.8:0.2:6]

/* [Fit] */
// Gap at EACH side of a mating part (tune with test_fit)
clearance = 0.25; // [0:0.05:1]

/* [Options] */
// Edge style
edge = "chamfer"; // [chamfer, round, sharp]

/* [Test coupons] */
// Clearances printed side by side by test_fit
test_clearances = [0.15, 0.2, 0.25, 0.3, 0.35];

/* [Hidden] */
$fn = 64;
eps = 0.01;
big = 1000;

// ---------------------------------------------------------------------
//  Helpers
// ---------------------------------------------------------------------

module part_a() {
    // Placeholder body: replace with the real part.
    difference() {
        cube([width, depth, height]);
        translate([wall, wall, wall]) cube([width - 2 * wall, depth - 2 * wall, height]);
    }
}

module test_fit() {
    // One small coupon per clearance, so the best fit can be read off a print.
    for (i = [0 : len(test_clearances) - 1])
        translate([i * 12, 0, 0]) cube([10, 10, 3]);
}

// ---------------------------------------------------------------------
//  Output
// ---------------------------------------------------------------------

if (part == "part_a") part_a();
// Each part is its own top-level statement so a lazy-union 3MF keeps them separate.
else if (part == "plate") {
    part_a();
}
else if (part == "preview") part_a();
else if (part == "section")
    difference() { part_a(); translate([-big / 2, depth / 2, -big / 2]) cube(big); }
else if (part == "test_fit") test_fit();
else if (part == "test_all") test_fit();
