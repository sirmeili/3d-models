// =====================================================================
//  Sonoff SNZB-02D holder for the filament-box corner piece
// ---------------------------------------------------------------------
//  Holds a Sonoff SNZB-02D temperature/humidity sensor inside a cereal-
//  container filament box, hanging from the box's inner corner piece.
//  Two printed parts:
//   - screw block: screwed to the corner piece's tab on the same M3 screw
//     (screw from outside, through the box wall, the corner tab and its
//     nut, then this block and a second captive nut). It steps down under
//     the corner tab's tip to the box wall, and has a slot right through
//     it below the tip.
//   - holder: the sensor plate, with an arm on its top edge that pushes
//     toward the wall into the block's slot. For a battery change, pull
//     the holder straight out; the block stays screwed in.
//  The joint: the slot is solid and carries the weight. Small crush ribs
//  along the arm squash as it slides in, so there's no gap to wobble in
//  and friction holds it. A shoulder on the arm stops it against the
//  block's back face, so it always goes in to the same depth. Nothing has
//  to spring back (spring fingers were tried and took a set).
//
//  Variant of models/snzb-02d-plugin (same plate, cradle and side-loading
//  magnet slots); the sensor stands the same way up, cradle at the bottom.
//
//  Plate, cradle and magnet layout rebuilt from "SNZB-02D Holder" by
//  spengineer (@spengineer), https://www.printables.com/model/829291
//  (CC BY-NC-SA 4.0). Because of that ShareAlike source, THIS FILE IS
//  CC BY-NC-SA 4.0. See README.md / LICENSE.md.
//
//  Fits the corner piece from "The Ultimate Cereal Container Filament
//  Drybox" by GunplaMark (@GunplaMark),
//  https://www.printables.com/model/1305684 (CC BY-NC 4.0).
//  Not included; only its tab was measured.
//
//  Coordinates (all mm), the holder's print orientation; the block is
//  modelled in place in the same frame:
//    X = across the plate
//    Y = up the plate in use, 0 = plate bottom edge
//    Z = out of the plate's back face toward the box wall, 0 = back face on the bed
//  In the box the sensor's display faces the wall (+Z).
//
//  PRINT, no supports on either part:
//   holder: back face down, cradle lip up (the arm is a plain wall).
//   block:  back face down (the face away from the corner piece); the nut
//           pocket and the slot open on the bed.
// =====================================================================

/* [What to render] */
// holder / block = one printable part each; plate = both; preview = both on a stand-in corner tab and box wall, with a dummy sensor; section = cut-away through the screw; test_* = fit coupons
part = "holder"; // [holder, block, plate, preview, preview_holder, preview_block, preview_sensor, preview_corner, preview_wall, section, test_ribs, test_nuts, test_magnet_slots, test_cradle, test_all]

/* [Sensor] */
// Front of bezel to back, measured
sensor_t = 15.5;
// The sensor's front sits this far behind the corner tab's nut face (further into the box).
// Sensor front to box wall = corner_t + sensor_setback
sensor_setback = -3;
// The sensor fills the original mount: its bezel has the plate's outline, and its back body
// (sensor_t - bezel_t deep) sits in the cradle pocket. Bezel outline = plate outline + this
bezel_grow = 0;
bezel_t = 10.5;           // measured
// Air vent on the sensor's top face (measured): starts this far from the sensor's back,
// this tall (front to back) and this wide. Shown on the dummy sensor; the gap above it is echoed
vent_from_back = 6.75;
vent_t = 1.35;
vent_w = 8.8;
// Open space kept between the sensor's top (and its vent) and the shoulder/screw block.
// The holder hangs as low as this needs
vent_clear = 5;

/* [Corner piece] */
// Measured from corner-bracket_x2.stl. Thickness of the corner piece's screw tab
corner_t = 4.39;
// Screw hole centre to the tab's tip (lower end in the box)
corner_hole_to_tip = 16.0;
// The tab's inside face is flat this far above the hole centre (then it curves into the fin)
corner_flat_above = 8.6;
corner_tab_w = 39.4;

/* [Screw block] */
// Plate part that lies on the corner tab's nut face. Thicker = deeper slot for the arm and more
// plastic behind the nut, but a longer screw and a shorter shoulder. 8 = an M3 x 16 (8 mm
// longer than the M3 x 8 that ends at the corner tab's nut) runs through this block's nut
// and ends flush with its back face
block_t = 8;
// How far the block reaches above the screw hole (stay under corner_flat_above)
block_above_hole = 6.5;
// Gap between the block's step and the corner tab's tip (the step carries the weight)
step_gap = 0.3;
// The block's lower part stops this short of the box wall, so the screw clamps on the corner tab
wall_clear = 0.2;
// Plastic above and below the slot
slot_wall = 2;
// Plastic either side of the slot
slot_side_wall = 3.8;

/* [Arm and slot] */
arm_w = 24;
arm_t = 4;
// Slot = arm + these gaps (total, not per side). The ribs take up the gap
arm_clear_t = 0.3;
arm_clear_w = 0.3;
// The arm end stops this short of the box wall when pushed in
arm_wall_gap = 0.2;
arm_chamfer = 0.5;        // lead-in on the arm end

/* [Crush ribs] */
// How much each rib is squashed by the slot wall (on top of the gap). Tune with test_ribs
rib_crush = 0.04;
// Rib radius: the rib is a low round ridge running along the arm
rib_r = 0.6;
// Ribs on each broad face of the arm, at these X positions; one more on each narrow edge
rib_xs = [-8, 0, 8];
// Ribs fade out over this length near the arm end, so the arm starts into the slot easily
rib_lead = 2;

/* [Shoulder] */
// The arm gets thicker just behind the block and stops against the block's back face
shoulder_d = 1.5;         // extra thickness each side (Y): bears on the plastic above and below the slot
shoulder_gap = 0.1;       // gap to the block's back face when pushed fully in
shoulder_r = 1.5;         // rounded corners, seen from above
shoulder_flare = 3;       // widens this much each side (X) where it meets the plate
shoulder_chamfer = 0.4;   // softened top edge

/* [Gusset] */
// Curved fillet between the shoulder's sensor-side face and the neck, for strength.
// It stops gusset_clear above the sensor's top and stays below the sensor's bezel and vent
gusset = true;
gusset_clear = 0.8;

/* [Edge rim] */
// The shoulder carried on along the plate's outer edge, round the top and down both sides,
// sloping away to nothing. It sits on the edge, well clear of the sensor
hood = false;
hood_wall = 2;            // width: hood_inset over the plate's edge, the rest outside it
hood_inset = 0.5;         // overlap onto the plate, so it fuses
hood_h = 5;               // height above the plate
// Full height down to this far below the plate's top edge, then slopes down to nothing by hood_end
hood_full = 8;
hood_end = 22;

/* [Screw and nut] */
screw_d = 3.4;            // M3 clearance
// Nut pocket across the flats. Tested: 5.6 (test_nuts)
nut_flats = 5.6;
nut_depth = 2.8;          // M3 nut = 2.4; same depth as the corner piece's pocket
nut_chamfer = 0.3;        // pocket mouth chamfer on the bed face, beats elephant's foot
// Box wall thickness, only used for the screw echo. From the user's fit: an M3 x 8 ends just
// at the end of the corner tab's nut, so box wall + corner tab = 8
box_wall_t = 3.6;

/* [Plate] */
plate_w = 59.6;   // from the original holder
plate_h = 62.6;
plate_n = 4;      // superellipse exponent (fitted)
plate_t = 4;

/* [Cradle] */
cradle_w = 49.6;
// Extra width added to the cradle pocket (+ = looser, - = tighter). Tested on the plugin
cradle_clearance = -0.4;
cradle_n = 5.2;
cradle_curve_h = 61.6;
cradle_floor = 4.9;
// How far the lip stands off the plate (the sensor's back body is 5 deep, the bezel sits on the lip)
cradle_lip_h = 5;
cradle_lip_top = 25.3;
cradle_chamfer = 0.6;

/* [Magnets] */
magnets = true;
magnet_d = 9.98;
magnet_h = 2;
magnet_skin = 0.8;
magnet_x = 18.1;
magnet_y = 32.0;

/* [Magnet slots] */
slot_clear_w = 0.3;
slot_clear_h = 0.3;
slot_bump_h = 0.2;
slot_bump_len = 2;
slot_bump_inset = 1.5;
push_w = 4;
push_reach = 2.5;
push_past_bump = 1;

/* [Test coupons] */
// test_ribs: one solid screw block + arm stubs with these rib_crush values, engraved
test_rib_crushes = [0.04];
test_nut_sizes = [5.6, 5.7, 5.8, 5.9];
test_slot_bumps = [0.15, 0.2, 0.25, 0.3];
test_cradle_extra = 3;

/* [Hidden] */
eps = 0.01;
big = 500;
steps = 240;
cw = cradle_w + cradle_clearance;
slot_w = magnet_d + slot_clear_w;   // magnet channel (names kept from the plugin)
slot_h = magnet_h + slot_clear_h;
slot_floor = plate_t - magnet_skin - slot_h;
edge_x = plate_w / 2 * pow(1 - pow(abs(magnet_y - plate_h / 2) / (plate_h / 2), plate_n), 1 / plate_n);
slot_mouth = edge_x - magnet_x;

// --- the stack, along Z (toward the box wall)
sensor_front = plate_t + sensor_t;
face_z = sensor_front + sensor_setback;          // corner tab's nut face = block's front face
back_z = face_z - block_t;                       // block's back face (on the bed when printed)
wall_z = face_z + corner_t;                      // box wall's inside surface
front_z = wall_z - wall_clear;                   // block's lower part, front face
arm_end_z = wall_z - arm_wall_gap;
// --- along Y
sensor_top = plate_h + bezel_grow;               // bezel top (the plate's top edge)
// The arm sits high enough that the block's underside is vent_clear above the sensor;
// a flat neck joins it to the plate. Never lower than the plate's top edge
arm_y0 = max(plate_h - 1, sensor_top + vent_clear + arm_clear_t / 2 + slot_wall);
neck_y0 = plate_h - 4;                           // neck starts on the plate, so it fuses
arm_y1 = arm_y0 + arm_t;
aslot_w = arm_w + arm_clear_w;                  // arm slot in the block
slot_y0 = arm_y0 - arm_clear_t / 2;
slot_y1 = arm_y1 + arm_clear_t / 2;
block_y0 = slot_y0 - slot_wall;                  // block bottom
tip_y = slot_y1 + slot_wall + step_gap;          // corner tab's tip
hole_y = tip_y + corner_hole_to_tip;
block_y1 = hole_y + block_above_hole;
block_w = aslot_w + 2 * slot_side_wall;
vent_z0 = plate_t + 0.05 + vent_from_back;       // vent, front to back
vent_z1 = vent_z0 + vent_t;
nut_corners = nut_flats / cos(30);
nut_t = 2.4;                                     // M3 nut thickness
// the nut sits at the bottom of its pocket; the screw comes in from the wall side
screw_reach = box_wall_t + corner_t + block_t - nut_depth;   // screw end just reaches the nut
screw_full = screw_reach + nut_t;                             // screw end through the whole nut

// ---------------------------------------------------------------- checks
echo(str("Screw (box wall ", box_wall_t, " + corner tab ", corner_t, " + block ", block_t, "): reaches the block's nut at ",
         screw_reach, " mm under the head, through the whole nut at ", screw_full,
         "; aim for at least ", screw_reach + 1.5, " (3 threads), up to ", screw_full + 1.5, " is fine"));
// what sits right over the vent: the shoulder (up to its top) or the block (beyond it)
vent_gap = (vent_z0 < back_z - shoulder_gap ? (arm_y0 + arm_y1) / 2 - arm_t / 2 - shoulder_d : block_y0) - sensor_top;
echo(str("Air vent: ", vent_gap, " mm open above it (shoulder/block). The holder hangs ",
         arm_y0 - (plate_h - 1), " mm lower than with the arm on the plate's edge"));
echo(str("Sensor front is ", wall_z - sensor_front, " mm from the box wall; sensor top ",
         block_y0 - sensor_top, " mm below the screw block"));
if (block_above_hole > corner_flat_above)
    echo("WARNING: block_above_hole > corner_flat_above - the block runs into the corner piece's fin root");
if (block_above_hole < nut_corners / 2 + 1)
    echo("WARNING: less than 1 mm of plastic above the nut pocket");
if (back_z - shoulder_gap - plate_t < 3.5)
    echo(str("WARNING: the shoulder is only ", back_z - shoulder_gap - plate_t, " mm tall above the neck - block_t is too thick"));
if (block_t - nut_depth < 1.2)
    echo(str("WARNING: only ", block_t - nut_depth, " mm between the nut and the corner tab"));
if (hood && plate_t + hood_h > back_z - 0.5)
    echo("WARNING: the hood reaches the screw block's back face - lower hood_h");
if (hood_end <= hood_full)
    echo("WARNING: hood_end must be more than hood_full");
if (hood && plate_h - hood_end < magnet_y + slot_w / 2 + 1)
    echo("WARNING: the edge rim reaches down to the magnet slot mouths - lower hood_end");
if (gusset && plate_t + gusset_r > plate_t + 0.05 + sensor_t - bezel_t)
    echo("WARNING: the gusset reaches the bezel's height - raise gusset_clear");
if (sensor_top > block_y0 - 1)
    echo("WARNING: the sensor reaches the screw block - it won't tilt in or out of the cradle");
if (sensor_front > wall_z - 0.5)
    echo("WARNING: the sensor's front is less than 0.5 mm from the box wall");
if (back_z < plate_t + 1)
    echo("WARNING: the screw block's back face reaches the neck - block_t is too thick");
if (shoulder_d > slot_wall - arm_clear_t / 2 - 0.3)
    echo("WARNING: the shoulder is wider than the plastic above/below the slot - lower shoulder_d");
if (shoulder_d - arm_clear_t / 2 - shoulder_chamfer < 0.6)
    echo("WARNING: less than 0.6 mm of the shoulder's top bears on the block - raise shoulder_d");
if (rib_crush > rib_r)
    echo("WARNING: rib_crush is bigger than rib_r - the ribs would be wider than they are round");
if (!hood && plate_t + shoulder_flare > back_z - shoulder_gap - shoulder_chamfer)
    echo("WARNING: the shoulder's flare runs into its top - lower shoulder_flare");
if (slot_floor < 0.6)
    echo(str("WARNING: only ", slot_floor, " mm of plastic behind the magnet channel"));

// ---------------------------------------------------------------- shapes
function se_pts(a, b, n) = [for (i = [0 : 1 : steps - 1])
    let(t = 360 * i / steps, c = cos(t), s = sin(t))
    [a * sign(c) * pow(abs(c), 2 / n), b * sign(s) * pow(abs(s), 2 / n)]];

module superellipse(w, h, n) polygon(se_pts(w / 2, h / 2, n));
module plate_2d() translate([0, plate_h / 2]) superellipse(plate_w, plate_h, plate_n);
module pocket_2d(grow = 0)
    translate([0, cradle_floor + cradle_curve_h / 2])
        offset(delta = grow) superellipse(cw, cradle_curve_h, cradle_n);

module hex(flats, h) cylinder(d = flats / cos(30), h = h, $fn = 6);

// ---------------------------------------------------------------- plate (from snzb-02d-plugin)
module cradle_lip() {
    difference() {
        translate([0, 0, plate_t - eps])
            linear_extrude(cradle_lip_h + eps)
                difference() {
                    intersection() {
                        plate_2d();
                        translate([-big / 2, -1]) square([big, cradle_lip_top + 1]);
                    }
                    pocket_2d();
                }
        hull() {
            translate([0, 0, plate_t + cradle_lip_h - cradle_chamfer]) linear_extrude(eps) pocket_2d();
            translate([0, 0, plate_t + cradle_lip_h]) linear_extrude(eps) pocket_2d(cradle_chamfer);
        }
    }
}

// Side-loading magnet channel, magnet centre at the origin, mouth toward +X
module magnet_slot(mouth = slot_mouth, bump = slot_bump_h) {
    translate([0, 0, slot_floor])
        linear_extrude(slot_h)
            difference() {
                union() {
                    circle(d = slot_w, $fn = 64);
                    translate([0, -slot_w / 2]) square([mouth + 5, slot_w]);
                }
                bx = mouth - slot_bump_inset;
                for (s = [-1, 1])
                    polygon([[bx - slot_bump_len / 2, s * slot_w / 2],
                             [bx, s * (slot_w / 2 - bump)],
                             [bx + slot_bump_len / 2, s * slot_w / 2],
                             [bx + slot_bump_len / 2, s * (slot_w / 2 + 1)],
                             [bx - slot_bump_len / 2, s * (slot_w / 2 + 1)]]);
            }
    xa = -magnet_d / 2 - push_reach + push_w / 2;
    push_end = mouth - slot_bump_inset + push_past_bump - magnet_d / 2;
    xb = push_end - push_w / 2;
    translate([0, 0, -eps])
        linear_extrude(slot_floor + 2 * eps)
            hull() { translate([xa, 0]) circle(d = push_w, $fn = 32); translate([xb, 0]) circle(d = push_w, $fn = 32); }
    translate([0, 0, -eps])
        linear_extrude(slot_floor + slot_h)
            hull() { translate([xa, 0]) circle(d = push_w, $fn = 32); translate([-magnet_d / 2, 0]) circle(d = push_w, $fn = 32); }
}

module magnet_cuts()
    if (magnets)
        for (s = [-1, 1])
            translate([s * magnet_x, magnet_y, 0])
                mirror([s < 0 ? 1 : 0, 0, 0]) magnet_slot();

// ---------------------------------------------------------------- arm (on the holder)
// A plain wall on the plate's top edge, from the bed up to the box wall, with a
// chamfered end, crush ribs along it and a shoulder behind the block.
// crush = rib interference, t = arm thickness (Y)
module arm(crush = rib_crush, t = arm_t) {
    yc = (arm_y0 + arm_y1) / 2;
    hull() {
        translate([-arm_w / 2, yc - t / 2, 0]) cube([arm_w, t, arm_end_z - arm_chamfer]);
        translate([-arm_w / 2 + arm_chamfer, yc - t / 2 + arm_chamfer, arm_end_z - eps])
            cube([arm_w - 2 * arm_chamfer, t - 2 * arm_chamfer, eps]);
    }
    arm_ribs(crush, t, yc);
    shoulder(t, yc);
}

// One rib: a round ridge along Z at (x, y) on a face whose outward normal is n (2D),
// sticking out p. Full height from the shoulder up, fading to nothing at the arm end.
module rib(x, y, n, p) {
    z0 = back_z - shoulder_gap - eps;
    z1 = arm_end_z - arm_chamfer - 0.2;
    c = rib_r - p;                       // centre sits this far inside the face
    hull() {
        translate([x - n[0] * c, y - n[1] * c, z0]) cylinder(r = rib_r, h = z1 - rib_lead - z0, $fn = 24);
        translate([x - n[0] * rib_r, y - n[1] * rib_r, z1 - eps]) cylinder(r = rib_r, h = eps, $fn = 24);
    }
}
module arm_ribs(crush, t, yc) {
    pt = arm_clear_t / 2 + crush;        // gap on each side + squash
    pw = arm_clear_w / 2 + crush;
    for (x = rib_xs) {
        rib(x, yc + t / 2, [0, 1], pt);
        rib(x, yc - t / 2, [0, -1], pt);
    }
    for (s = [-1, 1]) rib(s * arm_w / 2, yc, [s, 0], pw);
}

// Shoulder: rounded block round the arm's lower part, flared out where it meets the plate,
// with a flat top that stops against the block. No overhangs: it only narrows going up.
module rrect(w, h, r, z, hh)
    translate([0, 0, z]) linear_extrude(hh)
        offset(r = r) square([w - 2 * r, h - 2 * r], center = true);
module shoulder(t, yc) {
    th = t + 2 * shoulder_d;
    top = back_z - shoulder_gap;
    c = shoulder_chamfer;
    zf = hood ? plate_t + hood_h : plate_t;          // flared part: up to the hood's top, if any
    // full arm width from here up; with the gusset, the flare narrows over the gusset's height
    // so the shoulder's sides carry straight on from the gusset's
    zn = min(zf + (gusset_on && !hood ? max(shoulder_flare, gusset_r) : shoulder_flare), top - c - eps);
    translate([0, yc, 0]) hull() {
        rrect(arm_w + 2 * shoulder_flare, th, shoulder_r, 0, zf);
        rrect(arm_w, th, shoulder_r, zn, top - c - zn);
        rrect(arm_w - 2 * c, th - 2 * c, shoulder_r - c, top - eps, eps);
    }
}

// The sensor seen from the front: bezel (the plate's outline) and back body (the cradle pocket)
module bezel_2d() offset(delta = bezel_grow) plate_2d();
module body_2d() intersection() { offset(delta = -0.2) pocket_2d(); bezel_2d(); }

// Neck: a flat strip from the plate's top edge up to the arm, as wide as the shoulder's flare,
// behind the sensor (plate_t thick), so it covers nothing
module neck()
    if (arm_y0 > plate_h - 1)
        linear_extrude(plate_t)
            translate([0, (neck_y0 + arm_y0 + 1) / 2])
                offset(r = shoulder_r) square([arm_w + 2 * shoulder_flare - 2 * shoulder_r, arm_y0 + 1 - neck_y0 - 2 * shoulder_r], center = true);

// Edge rim: a band along the plate's outer edge near the top, full height for hood_full
// below the top edge, then sloping down to the bed by hood_end (so the part outside the
// plate fades out too). Its top is a gentle slope,
// so it prints without supports. It stays off the plate face where the sensor sits.
module hood() {
    y_full = plate_h - hood_full;
    y_end = plate_h - hood_end;
    intersection() {
        linear_extrude(plate_t + hood_h)
            intersection() {
                difference() { offset(r = hood_wall - hood_inset) plate_2d(); offset(delta = -hood_inset) plate_2d(); }
                translate([-big / 2, y_end]) square([big, big]);
            }
        // side profile (Y, Z), run along X
        rotate([90, 0, 90]) translate([0, 0, -big / 2]) linear_extrude(big)
            polygon([[y_end, 0], [y_full, plate_t + hood_h], [big, plate_t + hood_h], [big, 0]]);
    }
}

// Gusset: a concave quarter-round in the corner between the shoulder's lower face (toward the
// sensor) and the neck. It narrows going up, from the neck's width to the arm's, with the
// shoulder's rounded corners, so neck, gusset and shoulder run into each other. Built from
// thin rounded slices hulled in pairs. Its curved face looks up as printed: no overhang
gusset_face = arm_y0 - shoulder_d;               // the shoulder's face toward the sensor
// as big as fits above the sensor, but no taller than the shoulder (so it meets its face)
gusset_r = min(gusset_face - (sensor_top + gusset_clear), back_z - shoulder_gap - shoulder_chamfer - plate_t - 0.3);
gusset_on = gusset && arm_y0 > plate_h - 1 && gusset_r > 0.5;
gusset_steps = 24;
module gusset_slice(phi) {
    z = plate_t + gusset_r - gusset_r * cos(phi);
    y0 = gusset_face - gusset_r + gusset_r * sin(phi);
    y1 = gusset_face + 1;                         // into the shoulder
    w = arm_w + 2 * shoulder_flare * cos(phi);    // neck width at the bottom, arm width at the top
    cr = min(shoulder_r, (y1 - y0) / 2 - 0.01);
    translate([0, (y0 + y1) / 2, z - eps]) linear_extrude(eps)
        offset(r = cr) square([w - 2 * cr, y1 - y0 - 2 * cr], center = true);
}
module gusset_part()
    if (gusset_on)
        for (i = [0 : 1 : gusset_steps - 1])
            hull() {
                gusset_slice(90 * i / gusset_steps);
                gusset_slice(90 * (i + 1) / gusset_steps);
            }

module holder()
    difference() {
        union() {
            linear_extrude(plate_t) plate_2d();
            cradle_lip();
            arm();
            neck();
            gusset_part();
            if (hood) hood();
        }
        magnet_cuts();
    }

// ---------------------------------------------------------------- screw block (modelled in place)
module block_body() {
    // plate on the corner tab's nut face
    translate([-block_w / 2, block_y0, back_z]) cube([block_w, block_y1 - block_y0, block_t]);
    // lower part: under the corner tab's tip, out to the box wall
    translate([-block_w / 2, block_y0, face_z - eps]) cube([block_w, tip_y - step_gap - block_y0, front_z - face_z + eps]);
}

module block_cuts() {
    // arm slot, right through
    translate([-aslot_w / 2, slot_y0, back_z - 1]) cube([aslot_w, slot_y1 - slot_y0, big]);
    // screw hole, and the nut pocket opening on the back face (the bed face)
    translate([0, hole_y, back_z - 1]) cylinder(d = screw_d, h = big, $fn = 32);
    translate([0, hole_y, back_z - eps]) rotate(30) hex(nut_flats, nut_depth + eps);
    translate([0, hole_y, back_z - eps]) rotate(30)
        cylinder(d1 = nut_corners + 2 * nut_chamfer, d2 = nut_corners, h = nut_chamfer + eps, $fn = 6);
}

module block(label = "")
    difference() {
        block_body();
        block_cuts();
        if (label != "")
            translate([0, tip_y + 6.5, face_z - 0.4])
                linear_extrude(1)
                    text(label, size = 4, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }

// On the bed: back face down
module block_print(label = "") translate([0, -block_y0, -back_z]) block(label);

// ---------------------------------------------------------------- preview (in use)
// Standing: Y (up) -> Z, the box wall toward -Y
module standing() rotate([90, 0, 0]) children();

module preview_holder() color("#e39b3b") standing() holder();
module preview_block() color("#5fae6e") standing() block();

module preview_sensor()
    color("#eeeeee")
        standing() difference() {
            union() {
                translate([0, 0, plate_t + 0.05]) linear_extrude(sensor_t - bezel_t + eps) body_2d();
                translate([0, 0, plate_t + 0.05 + sensor_t - bezel_t]) linear_extrude(bezel_t) bezel_2d();
            }
            // air vent on the top face
            translate([-vent_w / 2, sensor_top - 3, vent_z0]) cube([vent_w, 4, vent_t]);
        }

// Stand-in for the corner piece's screw tab (the real part has a curved fin above it)
module preview_corner()
    color("#5b7fa8")
        standing() difference() {
            translate([-corner_tab_w / 2, tip_y, face_z]) cube([corner_tab_w, corner_hole_to_tip + 14, corner_t]);
            translate([0, hole_y, face_z - 1]) cylinder(d = screw_d, h = corner_t + 2, $fn = 32);
            translate([0, hole_y, face_z - eps]) rotate(30) hex(5.66, 2.8);
        }

module preview_wall()
    color("#cfe6f2", 0.4)
        standing() translate([-45, -10, wall_z]) cube([90, block_y1 + 30, 2]);

// ---------------------------------------------------------------- test coupons
// Arm stub: the last part of the real arm (with the top of the shoulder), on a flange so
// it stands up on the bed. crush = rib interference; the label is engraved on the flange.
stub_len = arm_end_z - (back_z - 2.5);            // through the slot plus 2.4 mm of shoulder
module arm_stub(crush = rib_crush, label = "") {
    z0 = arm_end_z - stub_len;
    yc = (arm_y0 + arm_y1) / 2;
    translate([0, -yc, -(z0 - 2)])
        difference() {
            union() {
                intersection() {
                    arm(crush);
                    translate([-big / 2, -big / 2, z0]) cube([big, big, big]);
                }
                translate([-arm_w / 2 - 3, yc - 10, z0 - 2]) cube([arm_w + 6, 14, 2 + eps]);
            }
            translate([0, yc - 7.2, z0 - 0.4])
                linear_extrude(1)
                    text(label, size = 3.5, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
        }
}

// One solid screw block and an arm stub per rib_crush value, engraved. Push each stub in
// until the shoulder stops it: pick the one that goes in with a firm push, doesn't wobble
// and pulls out by hand. The block is a finished part: keep it.
stub_pitch = 36;
module test_ribs() {
    block_print("ribs");
    n = len(test_rib_crushes);
    for (k = [0 : 1 : n - 1])
        translate([(k - (n - 1) / 2) * stub_pitch, -14, 0])
            arm_stub(test_rib_crushes[k], str(test_rib_crushes[k]));
}

nut_pitch = 12;
module test_nuts() {
    n = len(test_nut_sizes);
    difference() {
        translate([-(n * nut_pitch) / 2, -6, 0]) cube([n * nut_pitch, 16, block_t]);
        for (k = [0 : 1 : n - 1]) {
            x = (k - (n - 1) / 2) * nut_pitch;
            translate([x, 0, -1]) cylinder(d = screw_d, h = block_t + 2, $fn = 32);
            translate([x, 0, block_t - nut_depth]) rotate(30) hex(test_nut_sizes[k], nut_depth + eps);
            translate([x, 6.5, block_t - 0.4])
                linear_extrude(1)
                    text(str(test_nut_sizes[k]), size = 2.6, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
        }
    }
}

slot_pitch = 17;
module test_magnet_slots() {
    n = len(test_slot_bumps);
    mouth = slot_mouth;
    difference() {
        translate([-(n * slot_pitch) / 2, -mouth, 0])
            cube([n * slot_pitch, mouth + magnet_d / 2 + push_reach + 7, plate_t]);
        for (k = [0 : 1 : n - 1]) {
            x = (k - (n - 1) / 2) * slot_pitch;
            translate([x, 0, 0]) rotate(-90) magnet_slot(mouth, test_slot_bumps[k]);
            translate([x, magnet_d / 2 + push_reach + 3.5, plate_t - 0.4])
                linear_extrude(1)
                    text(str(test_slot_bumps[k]), size = 3.2, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
        }
    }
}

module test_cradle()
    intersection() {
        holder();
        translate([-big / 2, -1, -1]) cube([big, cradle_lip_top + test_cradle_extra + 1, big]);
    }
// ---------------------------------------------------------------- output
module half() translate([0, -big / 2, -big / 2]) cube([big, big, big]);
if (part == "holder") holder();
else if (part == "block") block_print();
else if (part == "plate") {
    holder();
    translate([plate_w / 2 + block_w / 2 + 6, 0, 0]) block_print();
}
else if (part == "preview") { preview_holder(); preview_block(); preview_sensor(); preview_corner(); preview_wall(); }
else if (part == "preview_holder") preview_holder();
else if (part == "preview_block") preview_block();
else if (part == "preview_sensor") preview_sensor();
else if (part == "preview_corner") preview_corner();
else if (part == "preview_wall") preview_wall();
else if (part == "section") {
    // each piece cut on its own, so the cut faces take its colour
    color("#e39b3b") intersection() { preview_holder(); half(); }
    color("#5fae6e") intersection() { preview_block(); half(); }
    color("#eeeeee") intersection() { preview_sensor(); half(); }
    color("#5b7fa8") intersection() { preview_corner(); half(); }
}
else if (part == "test_ribs") test_ribs();
else if (part == "test_nuts") test_nuts();
else if (part == "test_magnet_slots") test_magnet_slots();
else if (part == "test_cradle") test_cradle();
else if (part == "test_all") test_ribs();
