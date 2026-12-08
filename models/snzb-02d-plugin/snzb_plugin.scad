// =====================================================================
//  Sonoff SNZB-02D plugin for the modular hygrometer holder
// ---------------------------------------------------------------------
//  Holds a Sonoff SNZB-02D temperature/humidity sensor in a filament
//  storage box. It plugs into the unmodified "Holder Base" from the
//  modular hygrometer holder for Ultimate Cereal filament boxes, exactly
//  like that set's round-hygrometer plugin does.
//
//  Remix of two Printables designs (see README.md for full credits):
//   - plug tab: copied from "Holder Plugin Digital Round Hygrometer",
//     by Chir (@Chir_3369503)
//     https://www.printables.com/model/1345314  (CC BY-NC 4.0)
//   - plate, cradle and magnet pockets: rebuilt from "SNZB-02D Holder",
//     by spengineer (@spengineer)
//     https://www.printables.com/model/829291   (CC BY-NC-SA 4.0)
//  Because of the ShareAlike source, THIS FILE IS CC BY-NC-SA 4.0.
//
//  How it works: a flat plate stands upright on the base. A U-shaped lip
//  along its lower edge (the "cradle") catches the bottom of the sensor,
//  and two 10 x 2 mm magnets behind a thin skin hold the sensor's back flat against
//  the plate (the cradle alone can't stop it tipping forward). A flat tab
//  on the bottom edge drops into the base's 10 x 3 mm socket.
//
//  Why the outlines are superellipses: the plate and the cradle pocket
//  were measured from the original STL and fitted (plate n = 4, pocket
//  n = 5.2, both within ~0.05 mm), so the proven sensor fit carries over.
//
//  Coordinates (all mm), print orientation:
//    X = across the plate
//    Y = up the plate in use, 0 = bottom edge (the tab hangs below 0)
//    Z = out of the back face, 0 = back face on the bed
//
//  PRINT: back face down, cradle lip up, no supports. Output is already
//  oriented for the bed.
// =====================================================================

/* [What to render] */
// plugin = the printable part; plate = every printable part (just the plugin); preview = plugin on a stand-in socket with a dummy sensor; section = cut-away through the tab; test_* = fit coupons
part = "plugin"; // [plugin, plate, preview, preview_plugin, preview_sensor, preview_socket, section, test_tabs, test_magnets, test_magnet_slots, test_cradle, test_all]

/* [Plate] */
plate_w = 59.6;   // measured from the original holder
plate_h = 62.6;   // measured
plate_n = 4;      // superellipse exponent (fitted; 2 = ellipse, higher = squarer)
plate_t = 4;      // measured

/* [Cradle] */
// Inside width of the cradle at its widest (fitted from the original; tune with test_cradle)
cradle_w = 49.6;
// Extra width added to the cradle pocket (+ = looser, - = tighter)
cradle_clearance = -0.4;
cradle_n = 5.2;           // fitted
cradle_curve_h = 61.6;    // full height of the fitted pocket curve (only its bottom part is used)
cradle_floor = 4.9;       // wall under the sensor, from the plate's bottom edge
cradle_lip_h = 5;         // how far the lip stands off the plate
cradle_lip_top = 25.3;    // the side walls stop this far up from the bottom edge
cradle_chamfer = 0.6;     // lead-in on the inside top edge of the lip

/* [Magnets] */
magnets = true;
// slot = magnets slide in from the side edge past a small bump, no glue, push out through
// the back slot; pocket = press-fit/glue pockets opening on the back face
magnet_style = "slot"; // [slot, pocket]
magnet_d = 9.98;          // measured magnet diameter
magnet_h = 2;             // magnet thickness
// Plastic left between the magnet and the sensor (the original used 0.8)
magnet_skin = 0.8;
magnet_x = 18.1;          // each magnet's distance from the centre line
magnet_y = 32.0;          // magnet centre height above the bottom edge
// pocket style: pocket diameter (pick from test_magnets), glue the magnet at the bottom
magnet_pocket_d = 10.2;
magnet_chamfer = 0.3;     // pocket mouth chamfer, also beats elephant's foot

/* [Magnet slots] */
// Channel = magnet + these gaps: a loose slide fit
slot_clear_w = 0.3;
slot_clear_h = 0.3;
// Bump on each channel wall near the mouth; the magnet clicks past it (tune with test_magnet_slots)
slot_bump_h = 0.2;
slot_bump_len = 2;        // length of each bump along the channel (shallow ramp both ways)
slot_bump_inset = 1.5;    // bump centre this far in from the plate edge
// Push-out window through the back face: a closed, round-ended slot along the channel
// that stops short of the mouth, so the floor at the mouth stays whole
push_w = 4;
// The window starts this far past the magnet's inner edge, cut to full channel depth
// there, so a small screwdriver can catch the magnet's edge
push_reach = 2.5;
// How far past the bump the magnet's centre gets when pushed to the window's far end.
// The window stops there; the magnet then sticks out of the side far enough to pull out
push_past_bump = 1;

/* [Plug tab] */
// Socket in the Holder Base, measured: 10.0 x 3.0 mm, 5.0 deep
socket_w = 10.0;
socket_t = 3.0;
socket_depth = 5.0;
// Gaps on the tab (total, not per side). The original plugin is 9.9 x 2.8 x 4.9
tab_clearance_w = 0.1;
tab_clearance_t = 0.2;    // tune with test_tabs
tab_len = 4.9;            // must stay under socket_depth so the plate sits on the base
tab_chamfer = 0.5;        // in-plane chamfer on the tip corners, eases insertion
// Which face the tab is flush with (in print orientation, bed = back):
// front = top of the cradle lip, the front-most face; plate_front = the plate's front face
// (under the lip); back = the bed face, like the original plugin (no support needed)
tab_side = "front"; // [front, plate_front, back]
// Lower the plate this far above the base on a full-depth neck under its bottom edge
// (the "down"). 0 = no neck, the plate sits on the base like the original plugin
tab_drop = 3;
// Move the tab this much further forward than tab_side puts it (the "forward"), which sits
// the plugin and sensor further back. It is carried by the neck, kept wholly below the
// plate's bottom edge, because the sensor's front bezel overhangs the cradle lip. Needs tab_drop
tab_forward = 4;
neck_w = 14;              // neck width (the base's socket block is 18 wide)
neck_gap = 0.5;           // the forward part of the neck stays this far below the plate edge
// Off = let the slicer support the tab (less filament). On = a built-in break-away pad
// under the tab instead, for printing with slicer supports off
tab_support = false;
support_gap_z = 0.2;      // air between pad and tab: one layer at your layer height
support_gap_y = 0.4;      // air between pad and the plate's bottom edge

/* [Preview] */
// Dummy sensor size for the preview only (a GUESS - not measured)
sensor_t = 15.5;
sensor_h = 52.5;

/* [Test coupons] */
// One tab per value, engraved next to it
test_tab_clearances = [0.1, 0.2, 0.3, 0.4];
// One magnet pocket per diameter, engraved next to it (real depth and skin)
test_magnet_pockets = [10.1, 10.2, 10.3];
// One magnet slot per bump height, engraved next to it (real channel, skin and floor)
test_slot_bumps = [0.15, 0.2, 0.25, 0.3];
// test_cradle is the real part cut off this far above the cradle lip top
test_cradle_extra = 3;

/* [Hidden] */
eps = 0.01;
big = 500;
steps = 240;
tab_w = socket_w - tab_clearance_w;
tab_t = socket_t - tab_clearance_t;
// tab's lowest face in print orientation
tab_z0 = (tab_side == "front" ? plate_t + cradle_lip_h - tab_t
        : tab_side == "plate_front" ? plate_t - tab_t
        : 0) + tab_forward;
front_z = plate_t + cradle_lip_h;   // top of the cradle lip as printed
cw = cradle_w + cradle_clearance;
magnet_depth = plate_t - magnet_skin;
skin = magnet_skin;
slot_w = magnet_d + slot_clear_w;
slot_h = magnet_h + slot_clear_h;
slot_floor = plate_t - magnet_skin - slot_h;   // plastic under the channel on the back
// plate edge at the magnet height, and the channel length from magnet centre to past it
edge_x = plate_w / 2 * pow(1 - pow(abs(magnet_y - plate_h / 2) / (plate_h / 2), plate_n), 1 / plate_n);
slot_mouth = edge_x - magnet_x;
lip_wall = (plate_w - cw) / 2;
// stand-in socket block for the preview (measured from Holder Base)
block_w = 18;
block_d = 4.73;
block_h = 10;
socket_back = 0.92;   // socket's distance from the block's back face

// ---------------------------------------------------------------- checks
if (tab_forward > 0 && tab_drop - neck_gap < 1.5)
    echo("WARNING: tab_forward needs tab_drop >= neck_gap + 1.5 - the forward tab has nothing to hang from");
if (tab_side == "front" && tab_forward > 0 && tab_drop <= 0)
    echo("WARNING: a forward tab without a neck would stick up past the lip into the sensor bezel");
if (tab_len >= socket_depth)
    echo("WARNING: tab_len >= socket_depth - the plate won't sit down on the base");
if (magnets && skin < 0.6)
    echo(str("WARNING: magnet skin is only ", skin, " mm - may break through or print badly"));
if (magnets && magnet_style == "pocket" && magnet_depth < magnet_h)
    echo("WARNING: pocket is shallower than the magnet - it will stick out of the back");
if (magnets && magnet_style == "slot" && slot_floor < 0.6)
    echo(str("WARNING: only ", slot_floor, " mm of plastic behind the magnet channel"));
if (magnets && magnet_style == "slot"
    && slot_mouth - (slot_mouth - slot_bump_inset + push_past_bump - magnet_d / 2) < 2)
    echo("WARNING: push window reaches the mouth - less than 2 mm of floor left there");
if (magnets && magnet_style == "slot" && slot_w - 2 * slot_bump_h >= magnet_d)
    echo("WARNING: slot_bump_h is too small to hold the magnet (opening >= magnet_d)");
if (magnets && skin > 1.2)
    echo(str("WARNING: magnet skin is ", skin, " mm - the sensor may not hold"));
if (lip_wall < 2)
    echo(str("WARNING: cradle side wall is only ~", lip_wall, " mm"));
if (magnets && magnet_style == "pocket" && magnet_y - magnet_pocket_d / 2 < cradle_lip_top && magnet_x + magnet_pocket_d / 2 > cw / 2)
    echo("WARNING: magnet pocket runs under the cradle lip");

// ---------------------------------------------------------------- shapes
function se_pts(a, b, n) = [for (i = [0 : 1 : steps - 1])
    let(t = 360 * i / steps, c = cos(t), s = sin(t))
    [a * sign(c) * pow(abs(c), 2 / n), b * sign(s) * pow(abs(s), 2 / n)]];

module superellipse(w, h, n) polygon(se_pts(w / 2, h / 2, n));

module plate_2d() translate([0, plate_h / 2]) superellipse(plate_w, plate_h, plate_n);

module pocket_2d(grow = 0)
    translate([0, cradle_floor + cradle_curve_h / 2])
        offset(delta = grow) superellipse(cw, cradle_curve_h, cradle_n);

// Tab outline: hangs below the plate edge, overlaps the plate by 1 mm so it fuses
module tab_2d()
    polygon([
        [-tab_w / 2, 1],
        [-tab_w / 2, -tab_len + tab_chamfer],
        [-tab_w / 2 + tab_chamfer, -tab_len],
        [tab_w / 2 - tab_chamfer, -tab_len],
        [tab_w / 2, -tab_len + tab_chamfer],
        [tab_w / 2, 1]]);

// ---------------------------------------------------------------- the part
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
        // lead-in chamfer: the pocket grows by cradle_chamfer at the top face.
        // The pocket is convex, so a hull of two slices is exact.
        hull() {
            translate([0, 0, plate_t + cradle_lip_h - cradle_chamfer])
                linear_extrude(eps) pocket_2d();
            translate([0, 0, plate_t + cradle_lip_h])
                linear_extrude(eps) pocket_2d(cradle_chamfer);
        }
    }
}

module magnet_pocket(d = magnet_pocket_d) {
    translate([0, 0, -eps]) cylinder(d = d, h = magnet_depth + eps, $fn = 64);
    // mouth chamfer at the bed face
    translate([0, 0, -eps])
        cylinder(d1 = d + 2 * magnet_chamfer, d2 = d, h = magnet_chamfer + eps, $fn = 64);
}

// Side-loading magnet channel, magnet centre at the origin, mouth toward +X at
// distance `mouth` (cut runs on past it). Inside the plate between the back floor and
// the front skin; the ceiling is a slot_w bridge.
module magnet_slot(mouth = slot_mouth, bump = slot_bump_h) {
    translate([0, 0, slot_floor])
        linear_extrude(slot_h)
            difference() {
                union() {
                    circle(d = slot_w, $fn = 64);
                    translate([0, -slot_w / 2]) square([mouth + 5, slot_w]);
                }
                // click-past bumps on both walls, vertical faces so they print true
                bx = mouth - slot_bump_inset;
                for (s = [-1, 1])
                    polygon([[bx - slot_bump_len / 2, s * slot_w / 2],
                             [bx, s * (slot_w / 2 - bump)],
                             [bx + slot_bump_len / 2, s * slot_w / 2],
                             [bx + slot_bump_len / 2, s * (slot_w / 2 + 1)],
                             [bx - slot_bump_len / 2, s * (slot_w / 2 + 1)]]);
            }
    // push-out window through the back floor. A tool at its far end has moved the
    // magnet's inner edge there, i.e. its centre to push_end + magnet_d / 2.
    xa = -magnet_d / 2 - push_reach + push_w / 2;          // first round end's centre
    push_end = mouth - slot_bump_inset + push_past_bump - magnet_d / 2;
    xb = push_end - push_w / 2;                               // far round end's centre
    translate([0, 0, -eps])
        linear_extrude(slot_floor + 2 * eps)
            hull() { translate([xa, 0]) circle(d = push_w, $fn = 32); translate([xb, 0]) circle(d = push_w, $fn = 32); }
    // tool notch at the inner end: full channel depth, past the magnet's edge
    translate([0, 0, -eps])
        linear_extrude(slot_floor + slot_h)
            hull() { translate([xa, 0]) circle(d = push_w, $fn = 32); translate([-magnet_d / 2, 0]) circle(d = push_w, $fn = 32); }
}

module magnet_cuts()
    if (magnets)
        for (s = [-1, 1])
            translate([s * magnet_x, magnet_y, 0])
                if (magnet_style == "slot") mirror([s < 0 ? 1 : 0, 0, 0]) magnet_slot();
                else magnet_pocket();

module plugin() {
    difference() {
        union() {
            linear_extrude(plate_t) plate_2d();
            cradle_lip();
            // flush with the front or back face (tab_side)
            translate([0, -tab_drop, tab_z0]) linear_extrude(tab_t) tab_2d();
            neck();
        }
        magnet_cuts();
    }
}

// Break-away pad under a front-flush tab. It touches nothing: support_gap_z of air
// above it (so it snaps off like a slicer support) and support_gap_y from the plate.
module tab_pad()
    if (tab_side != "back" && tab_support && tab_z0 - support_gap_z > 0.2)
        linear_extrude(tab_z0 - support_gap_z)
            intersection() {
                translate([0, -tab_drop]) tab_2d();
                translate([-big / 2, -big - tab_drop]) square([big, big - support_gap_y]);
            }

// Neck under the plate's bottom edge: full depth from the bed (no support), so the
// plate sits tab_drop higher. Where it reaches forward past the plate to carry the
// tab (tab_forward), it stays neck_gap below the plate edge, clear of the sensor bezel.
module neck() {
    if (tab_drop > 0) {
        translate([-neck_w / 2, -tab_drop, 0]) cube([neck_w, tab_drop + 1, front_z]);
        translate([-neck_w / 2, -tab_drop, 0])
            cube([neck_w, tab_drop - neck_gap, max(front_z, tab_z0 + tab_t)]);
    }
}

// What actually goes on the bed
module plugin_print() { plugin(); tab_pad(); }

// ---------------------------------------------------------------- preview (in use)
// Rotate print coordinates to "standing": Y (up the plate) -> Z, back face at Y = 0,
// front of the plate toward -Y.
module standing() rotate([90, 0, 0]) children();

module preview_plugin() standing() plugin();

module preview_sensor()
    color("#eeeeee")
        standing() translate([0, cradle_floor + 0.1, plate_t + 0.05])
            linear_extrude(sensor_t)
                translate([0, sensor_h / 2]) superellipse(cw - 0.4, sensor_h, cradle_n);

// Stand-in for the Holder Base's socket block (the real base is not modified)
module preview_socket()
    color("#9a9a9a")
        difference() {
            // tab occupies Y in [-tab_z0 - tab_t, -tab_z0]; centre it in the socket
            translate([-block_w / 2, -tab_z0 - (tab_t + socket_t) / 2 - (block_d - socket_back - socket_t), -block_h - tab_drop])
                cube([block_w, block_d, block_h]);
            translate([-socket_w / 2, -tab_z0 - (tab_t + socket_t) / 2, -socket_depth - tab_drop])
                cube([socket_w, socket_t, socket_depth + eps]);
        }

// ---------------------------------------------------------------- test coupons
// A short bar with one tab, its clearance engraved on top. Try each in the base socket.
module tab_coupon(c) {
    tw = socket_w - tab_clearance_w;
    tt = socket_t - c;
    difference() {
        union() {
            translate([-9, 0, 0]) cube([18, 8, plate_t]);
            linear_extrude(tt)
                polygon([[-tw / 2, 1], [-tw / 2, -tab_len + tab_chamfer], [-tw / 2 + tab_chamfer, -tab_len],
                         [tw / 2 - tab_chamfer, -tab_len], [tw / 2, -tab_len + tab_chamfer], [tw / 2, 1]]);
        }
        translate([0, 4, plate_t - 0.4])
            linear_extrude(1)
                text(str(c), size = 4, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

module test_tabs()
    for (k = [0 : 1 : len(test_tab_clearances) - 1])
        translate([(k - (len(test_tab_clearances) - 1) / 2) * 22, 0, 0]) tab_coupon(test_tab_clearances[k]);

// A bar at the real plate thickness with one pocket per diameter: find the pocket
// your magnets press into (or drop into for glue), and check the pull through the skin
mag_pitch = 13;
module test_magnets() {
    n = len(test_magnet_pockets);
    difference() {
        translate([-(n * mag_pitch) / 2, -7, 0]) cube([n * mag_pitch, 20, plate_t]);
        for (k = [0 : 1 : n - 1]) {
            x = (k - (n - 1) / 2) * mag_pitch;
            translate([x, 0, 0]) magnet_pocket(test_magnet_pockets[k]);
            translate([x, 9, plate_t - 0.4])
                linear_extrude(1)
                    text(str(test_magnet_pockets[k]), size = 3.2, halign = "center", valign = "center",
                         font = "Liberation Sans:style=Bold");
        }
    }
}

// A bar at the real plate thickness with one side-loading slot per bump height,
// entering from the front edge (-Y). Labels are engraved beyond the tool notch.
slot_pitch = 17;
module test_magnet_slots() {
    n = len(test_slot_bumps);
    mouth = slot_mouth;   // same mouth length as the real part, so the window tests true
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

// The real part, cut just above the cradle: checks the sensor fit and the tab together
module test_cradle()
    intersection() {
        plugin_print();
        translate([-big / 2, -big / 2, -1]) cube([big, big / 1.90 + cradle_lip_top + test_cradle_extra, big]);
    }

// ---------------------------------------------------------------- output
if (part == "plugin") plugin_print();
else if (part == "plate") plugin_print();   // only one printable part
else if (part == "preview") { preview_plugin(); preview_sensor(); preview_socket(); }
else if (part == "preview_plugin") preview_plugin();
else if (part == "preview_sensor") preview_sensor();
else if (part == "preview_socket") preview_socket();
else if (part == "section")
    intersection() {
        union() { preview_plugin(); preview_sensor(); preview_socket(); }
        translate([0, -big / 2, -big / 2]) cube([big, big, big]);
    }
else if (part == "test_tabs") test_tabs();
else if (part == "test_magnets") test_magnets();
else if (part == "test_magnet_slots") test_magnet_slots();
else if (part == "test_cradle") test_cradle();
else if (part == "test_all") {
    test_cradle();
    translate([0, -tab_len - 18, 0]) test_tabs();
    translate([0, -tab_len - 48, 0])
        if (magnet_style == "slot") test_magnet_slots(); else test_magnets();
}
