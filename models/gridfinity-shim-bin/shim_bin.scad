// =====================================================================
//  Gridfinity shim bin  -  open bin with removable, tabbed dividers
// ---------------------------------------------------------------------
//  Holds flat 3D-printed shims (default: 101.6 x 28.7 mm, five
//  thicknesses from 1/4" to 1/32") standing on their long edge, with
//  the shim length running ACROSS the bin. Dividers slide into vertical
//  slots on a fixed pitch along both side walls, so compartments can be
//  re-sized at any time.
//
//  Why the side walls are thick: the shim (101.6 mm) is too long for a
//  2-unit bin (~79 mm inside) and far too short for a 3-unit bin
//  (~121 mm inside). The spare width is turned into solid side walls so
//  the cavity is shim_length + a small clearance; the walls also give
//  the divider slots something deep to bite into.
//
//  Why the finger channel: shims are packed face to face, so you can't
//  get a finger between them. A channel along the top of each side wall
//  lets you pinch a shim by its ends. Below the channel the wall still
//  locates the shim ends.
//
//  Coordinates (all mm):
//    X = along the bin length (grid_x units), dividers are YZ planes
//    Y = across the bin, along the shim length
//    Z = up, 0 = bottom of the gridfinity feet
//
//  Lid: drops into the stacking lip and is held by flexible latch tongues
//  that hook into pockets on the long walls (lid_latches = false gives a
//  plain bin with no pockets).
//
//  PRINT: bin on its feet, no supports. Dividers lie flat, label up.
//  Lid prints top-down with the tongues pointing up. All outputs are
//  already oriented for the bed.
// =====================================================================

/* [What to render] */
// bin / dividers / lid = printable parts; plate = all three, laid out apart (one object each in a 3MF with lazy-union); preview = bin + dividers + shims; section = cut-away; test_* = fit coupons
part = "preview"; // [bin, dividers, lid, plate, preview, preview_closed, preview_bin, preview_dividers, preview_shims, preview_lid, section, test_fit, test_divider, test_lid, test_all]

/* [Bin size] */
// Length in gridfinity units (6 = all five sizes in one bin; or e.g. 4 + 3 for two bins)
grid_x = 6; // [1:1:10]
// Height in 7 mm units (rim height, stacking lip goes on top)
height_u = 4; // [2:1:10]
// Width in gridfinity units; 0 = smallest that fits the shim
grid_y = 0; // [0:1:6]
stacking_lip = true;

/* [Shims] */
shim_length = 101.6;     // measured from the 3MF (4")
shim_height = 28.7;      // measured from the 3MF (1 1/8"), preview only
// Gap at EACH end of the shim (tune with test_fit)
shim_end_clearance = 1.0;
// Thicknesses of every shim size (preview layout + fit check)
shim_thicknesses = [6.35, 4.7625, 3.175, 1.5875, 0.79375];
shim_counts      = [13, 13, 13, 13, 13];
shim_labels      = ["1/4\"", "3/16\"", "1/8\"", "1/16\"", "1/32\""];
// Which sizes (indices into the lists above) go in THIS bin, front to back
bin_sizes = [0, 1, 2, 3, 4];

/* [Walls] */
end_wall      = 3;     // end walls (X); must be >= 2.6 to carry the stacking lip
min_side_wall = 3;     // solid wall left outside the finger channel
floor_t       = 1.2;   // floor above the feet

/* [Divider slots] */
slot_pitch      = 5;     // spacing of slots along the bin
slot_depth      = 2;     // how far each slot goes into the side wall
slot_clearance  = 0.2;   // slot width = divider_t + this (0.2 tested good; tune with test_fit)
slot_end_margin = 4;     // keep slots this far from the end walls

/* [Finger channel] */
finger_channel = true;
finger_depth   = 10;   // down from the rim
finger_width   = 7;    // into the side wall (clipped to leave min_side_wall)

/* [Dividers] */
divider_t      = 2;
// Gap between divider edge and the bottom of each slot
divider_fit    = 0.25;
// 45 deg bevel on both faces of the bottom edge, so a divider self-centres in its slot
divider_bevel  = 0.5;
// Extra blank dividers on top of the ones bin_sizes needs
extra_dividers = 0; // [0:1:10]
// text = raised size label; blank = plain tab for a sticker; grab = tab with a finger hole
tab_style  = "text"; // [text, blank, grab]
tab_width  = 22;
tab_height = 10;     // how far the tab rises above the rim
text_size  = 5;
text_raise = 0.6;
font       = "Liberation Sans:style=Bold";

/* [Lid] */
// On = latch tongues on the lid + matching notches in the bin. Off = plain drop-on lid (still located by the stacking lip) and a bin with no notches
lid_latches  = true;
lid_wall     = 2;      // lid skirt wall
lid_top_t    = 2;      // lid top plate
lid_headroom = 1;      // air above the tallest thing in the bin (tab or shim)
lid_fit      = 0.25;   // gap between the lid's locating ring and the stacking lip
latch_w      = 16;     // width of each latch tongue
latch_t      = 2.0;    // tongue thickness (thinner = easier on/off)
latch_drop   = 16;     // tongue tip sits this far below the rim (keeps the notch below the finger channel)
// Tongue thickens on its inner face toward the lid (spreads the bending stress at the root)
latch_root_t   = 1.0;  // extra thickness where the tongue meets the lid
latch_root_len = 4;    // ...tapering to the plain tongue over this length

// Detent hook: sloped on both faces, so the lid snaps on and pulls straight off
hook_d       = 1.2;    // how far the hook bites into the wall (more = firmer hold)
// Retention face (top in use), degrees from horizontal. Must be >= 45 to print without supports; lower = firmer
retain_angle = 45;     // [45:5:75]
// Lead-in face (bottom in use), degrees from vertical; lower = easier to push on
leadin_angle = 30;     // [15:5:60]
hook_flat    = 0.6;    // vertical land at the hook tip
latch_clear  = 0.3;    // clearance around tongue and hook

/* [Test coupons] */
test_height_u    = 4;   // same as the real bin so the latch tests true
// Hook depth of each of the test lid's four latches (engraved on the lid top)
test_hook_depths = [0.8, 1.0, 1.2, 1.5];
// One slot per value, increasing in +X; the value is engraved on the floor
test_clearances  = [0.2, 0.3, 0.4, 0.5, 0.6];

/* [Hidden] */
$fn      = 32;
gf_pitch = 42;
gf_gap   = 0.5;
gf_r     = 3.75;
base_h   = 4.75;   // gridfinity foot height
lip_h    = stacking_lip ? 4.4 : 0;
eps      = 0.01;
big      = 500;

// ---------------------------------------------------------------- derived
function outer(n) = gf_pitch * n - gf_gap;
function rim_z(hu) = 7 * hu;
floor_z = base_h + floor_t;
iy      = shim_length + 2 * shim_end_clearance;            // cavity width
side_needed = min_side_wall + (finger_channel ? finger_width : 0);
gy      = grid_y > 0 ? grid_y : ceil((iy + 2 * side_needed + gf_gap) / gf_pitch);
oy      = outer(gy);
side_wall = (oy - iy) / 2;
fw      = finger_channel ? max(0, min(finger_width, side_wall - min_side_wall)) : 0;
function ix(gx) = outer(gx) - 2 * end_wall;                 // cavity length
sw      = divider_t + slot_clearance;                       // slot width

// Slot centres, symmetric about X = 0
function slot_xs(gx) =
    let(m = floor((ix(gx) / 2 - slot_end_margin - sw / 2) / slot_pitch))
    [for (i = [-m : 1 : m]) i * slot_pitch];

// Preview layout: each entry = [stack start, stack end, divider centre or undef]
function stack_len(k) = shim_counts[bin_sizes[k]] * shim_thicknesses[bin_sizes[k]];
function next_slot(xs, xmin, k = 0) =
    k >= len(xs) ? undef : (xs[k] - sw / 2 >= xmin ? xs[k] : next_slot(xs, xmin, k + 1));
// Stops at the first stack that would run past the far end wall, so the
// preview never shows shims outside the bin. The divider in front of a
// stack is only kept if that stack is placed.
function layout(xs, k, x, xmax) =
    k >= len(bin_sizes) ? [] :
    let(e = x + stack_len(k))
    e > xmax ? [] :
    let(d    = k < len(bin_sizes) - 1 ? next_slot(xs, e + 0.5) : undef,
        rest = is_undef(d) ? [] : layout(xs, k + 1, d + sw / 2, xmax))
    concat([[x, e, len(rest) > 0 ? d : undef]], rest);

the_slots  = slot_xs(grid_x);
the_layout = layout(the_slots, 0, -ix(grid_x) / 2, ix(grid_x) / 2);
n_fit      = len(the_layout);
fits       = n_fit == len(bin_sizes);

// Divider labels: each divider labels the compartment behind it (+X side).
// Only sizes that actually fit get a divider.
div_labels = concat(
    [for (k = [1 : 1 : n_fit - 1]) shim_labels[bin_sizes[k]]],
    [for (k = [0 : 1 : extra_dividers - 1]) ""]);

echo(str("Bin ", grid_x, " x ", gy, " units, ", outer(grid_x), " x ", oy,
         " mm; cavity ", ix(grid_x), " x ", iy, " mm; side walls ", side_wall,
         " mm; ", len(the_slots), " slot positions"));
echo(str("Shim stacks need ", [for (k = [0 : 1 : len(bin_sizes) - 1]) stack_len(k)], " mm"));
if (!fits) echo(str("WARNING: only ", [for (k = [0 : 1 : n_fit - 1]) shim_labels[bin_sizes[k]]],
                    " fit in ", grid_x, " units; left out ",
                    [for (k = [n_fit : 1 : len(bin_sizes) - 1]) shim_labels[bin_sizes[k]]],
                    " - increase grid_x or change bin_sizes"));

// ---------------------------------------------------------------- helpers
module rrect(sx, sy, r, h) {
    linear_extrude(h) offset(r = r) square([sx - 2 * r, sy - 2 * r], center = true);
}

// Standard gridfinity foot: 0.8 chamfer, 1.8 straight, 2.15 chamfer
module foot() {
    hull() {
        rrect(35.6, 35.6, 0.8, eps);
        translate([0, 0, 0.8])  rrect(37.2, 37.2, 1.6, eps);
        translate([0, 0, 2.6])  rrect(37.2, 37.2, 1.6, eps);
        translate([0, 0, base_h - eps]) rrect(41.5, 41.5, gf_r, eps);
    }
}

// Space removed to form the stacking lip (standard 0.7 / 1.8 / 1.9 profile)
module lip_cut(ox, zt) {
    module slice(z, inset) translate([0, 0, z])
        rrect(ox - 2 * inset, oy - 2 * inset, max(gf_r - inset, 0.5), eps);
    hull() {
        slice(zt + 1, -1);
        slice(zt - 0.7, 0.7);
        slice(zt - 2.5, 0.7);
        slice(zt - 4.4, 2.6);
    }
}

// ---------------------------------------------------------------- bin
// slots = [[x centre, width], ...]; labels = optional text engraved on the floor under each slot
module bin(gx, hu, slots, labels = [], latches = undef) {
    lat = is_undef(latches) ? latch_list(gx) : latches;
    ox = outer(gx);
    H  = rim_z(hu);
    difference() {
        union() {
            for (i = [0 : gx - 1], j = [0 : gy - 1])
                translate([(i - (gx - 1) / 2) * gf_pitch, (j - (gy - 1) / 2) * gf_pitch, 0]) foot();
            translate([0, 0, base_h - eps]) rrect(ox, oy, gf_r, H - base_h + lip_h + eps);
        }
        if (stacking_lip) lip_cut(ox, H + lip_h);
        // cavity: exactly shim length + clearance wide
        translate([0, 0, floor_z]) rrect(ix(gx), iy, 0.8, big);
        // finger channels along both side walls
        if (fw > 0) for (s = [-1, 1])
            translate([-ix(gx) / 2, s > 0 ? iy / 2 - eps : -iy / 2 - fw + eps, H - finger_depth])
                cube([ix(gx), fw + eps, big]);
        // divider slots, floor to top
        for (s = slots)
            translate([s[0] - s[1] / 2, -(iy / 2 + slot_depth), floor_z])
                cube([s[1], iy + 2 * slot_depth, big]);
        if (lid_latches) latch_pockets(hu, lat);
        // floor engraving (test coupon: which clearance is which)
        for (k = [0 : 1 : len(labels) - 1])
            translate([slots[k][0], 0, floor_z - 0.4])
                linear_extrude(0.4 + eps) rotate(90)
                    text(labels[k], size = 2.5, font = font, halign = "center", valign = "center");
    }
}

// ---------------------------------------------------------------- lid + latches
// The lid locates in the stacking lip (like a stacked bin) and is held by
// flexible tongues that hang down the long walls. Each tongue ends in a
// detent hook sloped on BOTH faces, seated in a matching V-notch:
//  - lead-in (bottom) face: shallow ramp, so the lid pushes on easily;
//  - retention (top) face: 45 deg - the flattest (firmest) angle that still
//    prints without supports with the lid top-down;
//  - the lid pulls straight off, no prying.
// The notch in the bin is the same V, so the bin has no overhangs either.
// Tongues sit in recesses with their outer face flush with the bin wall,
// so the closed bin still fits the 42 mm grid.
// Printed top-down, the tongues flex across layer lines (the weak way),
// hence the thicker tongue, root gussets and a long free length.

// A latch = [x centre, side (+1 / -1 in Y), hook depth]
function latch_list(gx) = [for (x = gx <= 3 ? [0] : [-outer(gx) / 4, outer(gx) / 4], s = [-1, 1]) [x, s, hook_d]];
function lip_top(hu)  = rim_z(hu) + lip_h;
// clamped so short bins keep the notch clear of the gridfinity feet
function latch_tip(hu) = max(rim_z(hu) - latch_drop, base_h + 4.5);
pocket_d = latch_t + latch_clear;                 // recess for the tongue
tongue_y = oy / 2 - latch_clear / 2 - latch_t;     // tongue inner face (Y > 0 side)

function notch_top(hu, d) = latch_tip(hu) + 0.5 + d / tan(leadin_angle) + hook_flat + d * tan(retain_angle) + latch_clear;
function notch_hits_channel(hu, d) = fw > 0 && notch_top(hu, d) > rim_z(hu) - finger_depth
                                     && tongue_y - d - latch_clear < iy / 2 + fw + 1;
if (lid_latches && notch_hits_channel(height_u, hook_d))
    echo("WARNING: latch notch runs into the finger channel - increase latch_drop or reduce hook_d / finger_depth");
if (retain_angle < 45) echo("WARNING: retain_angle < 45 will need supports on the lid hooks");

// Hook cross-section in (Y, Z), Y = 0 at the tongue's inner face, pointing -Y
module hook_2d(tip, d) {
    z0 = tip + 0.5;
    z1 = z0 + d / tan(leadin_angle);   // top of the lead-in ramp
    z2 = z1 + hook_flat;
    z3 = z2 + d * tan(retain_angle);   // top of the retention face
    polygon([[0, z0], [-d, z1], [-d, z2], [0, z3]]);
}

// Matching V-notch: the hook grown by the clearance, opened out to the pocket
module notch_2d(tip, d) {
    offset(delta = latch_clear) union() {
        hook_2d(tip, d);
        translate([-eps, tip + 0.5]) square([latch_clear + 1, d / tan(leadin_angle) + hook_flat + d * tan(retain_angle)]);
    }
}

// Root gusset in (Y, Z): the tongue thickens on its INNER face toward the
// lid, by latch_root_t at the lid's underside, tapering to nothing over
// latch_root_len. Above the underside it runs back into the skirt at 45 deg,
// so it prints unsupported. Being on the inner face it sits in the open
// space of the stacking lip and needs no relief cut in the bin wall, so
// nothing shows beside the tongue when the lid is on.
module root_gusset_2d(zt) {
    yi = tongue_y;                    // tongue inner face
    ys = oy / 2 - lid_wall;           // skirt inner face
    g  = latch_root_t;
    polygon([[yi + eps, zt - latch_root_len], [yi - g, zt],
             [ys + eps, zt + (ys - (yi - g))], [oy / 2 - 1, zt + (ys - (yi - g))],
             [oy / 2 - 1, zt - latch_root_len]]);
}

module latch_pockets(hu, latches) {
    tip = latch_tip(hu);
    zt  = lip_top(hu);
    for (L = latches) scale([1, L[1], 1]) {
        x = L[0];
        // tongue recess, extends 4 mm below the tip so a fingernail can reach it
        translate([x - latch_w / 2 - latch_clear, oy / 2 - pocket_d, tip - 4])
            cube([latch_w + 2 * latch_clear, pocket_d + 1, big]);
        // V-notch for the hook
        translate([x - latch_w / 2 - latch_clear, tongue_y, 0])
            rotate([90, 0, 90]) linear_extrude(latch_w + 2 * latch_clear) notch_2d(tip, L[2]);
    }
}

function lid_inner_top(hu) = max(rim_z(hu) + tab_height + text_raise, floor_z + shim_height) + lid_headroom;

// Lid in its USE position (sitting on the bin). labels = engrave each latch's hook depth on the top.
module lid_use(gx, hu, latches_in, labels = false) {
    latches = lid_latches ? latches_in : [];   // latches off = plain drop-on lid
    ox = outer(gx);
    zt = lip_top(hu);
    wall_h = lid_inner_top(hu) - zt;
    top = zt + wall_h + lid_top_t;
    tip = latch_tip(hu);
    c = lid_fit;

    module slice(z, inset) translate([0, 0, z])
        rrect(ox - 2 * inset, oy - 2 * inset, max(gf_r - inset, 0.5), eps);
    ring_in = 2.6 + c + 2;                      // ring inner face, inset from the outside
    // sx x sy prism below the ring top, widened by f at 45 deg over its top f mm
    module ring_cut(sx, sy, rr, f) hull() {
        translate([0, 0, zt - 10]) rrect(sx, sy, max(rr, 0.5), eps);
        translate([0, 0, zt + 0.5 - f]) rrect(sx, sy, max(rr, 0.5), eps);
        translate([0, 0, zt + 0.5]) rrect(sx + 2 * f, sy + 2 * f, rr + f, eps);
    }
    // shell: skirt + top, outer faces flush with the bin
    difference() {
        translate([0, 0, zt]) rrect(ox, oy, gf_r, wall_h + lid_top_t);
        translate([0, 0, zt - eps]) rrect(ox - 2 * lid_wall, oy - 2 * lid_wall, gf_r - lid_wall, wall_h + eps);
        if (labels) for (L = latches)
            translate([L[0], L[1] * (oy / 2 - 9), top - 0.4])
                linear_extrude(0.4 + eps)
                    text(str(L[2]), size = 4, font = font, halign = "center", valign = "center");
    }
    // locating ring: matches the stacking-lip profile, hollow so it clears
    // the shims and dividers; trimmed back over the cavity ends, and slit
    // around each tongue so the tongue flexes from the skirt, not the ring
    if (stacking_lip) difference() {
        hull() {
            slice(zt + 0.5, c);
            slice(zt, c);
            slice(zt - 0.7, 0.7 + c);
            slice(zt - 2.5, 0.7 + c);
            slice(zt - 4.4 + c, 2.6 + c);
        }
        // Both inner cuts flare out at 45 deg to meet the skirt's inner face
        // at the ring's top, so (printed top-down) the ring grows out of the
        // skirt at 45 deg instead of hanging off it as a flat ledge.
        ring_cut(ox - 2 * ring_in, oy - 2 * ring_in, gf_r - ring_in, ring_in - lid_wall);
        ring_cut(ix(gx), iy, 0.8, end_wall - lid_wall);
        for (L = latches) scale([1, L[1], 1])
            translate([L[0] - latch_w / 2 - 1, oy / 2 - 6, zt - 10])
                cube([latch_w + 2, 7, 10]);
    }
    // tongues, root gussets, hooks
    for (L = latches) scale([1, L[1], 1]) {
        x = L[0];
        translate([x - latch_w / 2, tongue_y, tip])
            cube([latch_w, latch_t, zt - tip + 1]);   // gusset + skirt carry it above this
        translate([x - latch_w / 2, 0, 0])
            rotate([90, 0, 90]) linear_extrude(latch_w) root_gusset_2d(zt);
        translate([x - latch_w / 2, tongue_y, 0])
            rotate([90, 0, 90]) linear_extrude(latch_w) hook_2d(tip, L[2]);
    }
}

// Lid in PRINT orientation: top on the bed, tongues up
module lid(gx, hu, latches, labels = false) {
    top = lid_inner_top(hu) + lid_top_t;
    translate([0, 0, top]) mirror([0, 0, 1]) lid_use(gx, hu, latches, labels);
}

// Test lid / test bin: four latches on a 1-unit bin, one hook depth each
// Same latch positions as the first test print (was latch_w/2 + fillet 1.5 + 1), so a new test lid fits an already-printed test bin
test_dx = latch_w / 2 + 2.5;
test_latches = [for (k = [0 : 1 : 3])
    [(k % 2 == 0 ? -1 : 1) * test_dx, k < 2 ? 1 : -1, test_hook_depths[k]]];

// ---------------------------------------------------------------- dividers
function div_h(hu) = rim_z(hu) - floor_z;   // body: floor to rim
div_w = iy + 2 * slot_depth - 2 * divider_fit;

// 2D outline: X across the bin, Y up from the floor
module divider_2d(hu, style) {
    h = div_h(hu); w = div_w / 2; c = 1;
    difference() {
        union() {
            // chamfered bottom corners ease it into the slots
            polygon([[-w + c, 0], [w - c, 0], [w, c], [w, h], [-w, h], [-w, c]]);
            translate([0, h - eps]) hull() {
                translate([-tab_width / 2, 0]) square([tab_width, 1]);
                for (s = [-1, 1]) translate([s * (tab_width / 2 - 2), tab_height - 2]) circle(r = 2);
            }
        }
        if (style == "grab")
            translate([0, h + tab_height / 2]) circle(d = min(tab_height - 3, tab_width - 6));
    }
}

// Printable divider, lying flat, label up
module divider(hu, label = "", style = tab_style) {
    b = min(divider_bevel, divider_t / 2 - 0.2);
    difference() {
        linear_extrude(divider_t) divider_2d(hu, style);
        // bevels along the bottom edge (Y = 0), on the bed face and the top face
        if (b > 0) for (zf = [0, 1])
            translate([-big / 2, 0, zf * divider_t]) rotate([90, 0, 90]) linear_extrude(big)
                polygon(zf == 0 ? [[-1, -1], [b, -1], [b, 0], [-1, b + 1]]
                                : [[-1, 1], [b, 1], [b, 0], [-1, -b - 1]]);
    }
    if (style == "text" && label != "")
        translate([0, div_h(hu) + tab_height / 2, divider_t - eps])
            linear_extrude(text_raise + eps)
                text(label, size = text_size, font = font, halign = "center", valign = "center");
}

// Divider stood up in a slot at X = x (label faces +X, toward the stack it names)
module placed_divider(x, hu, label) {
    translate([x - divider_t / 2, 0, floor_z]) rotate([90, 0, 90]) divider(hu, label);
}

// ---------------------------------------------------------------- shims (preview)
module shims() {
    for (k = [0 : 1 : len(the_layout) - 1]) {
        t = shim_thicknesses[bin_sizes[k]];
        for (n = [0 : 1 : shim_counts[bin_sizes[k]] - 1])
            translate([the_layout[k][0] + n * t, -shim_length / 2, floor_z])
                cube([t - min(0.1, t * 0.1), shim_length, shim_height]);
    }
}

module preview_dividers() {
    for (k = [0 : 1 : len(the_layout) - 1])
        if (!is_undef(the_layout[k][2]))
            placed_divider(the_layout[k][2], height_u, div_labels[k]);
}

module main_bin() bin(grid_x, height_u, [for (x = the_slots) [x, sw]]);

// ---------------------------------------------------------------- test coupons
test_slots = [for (k = [0 : 1 : len(test_clearances) - 1])
    [(k - (len(test_clearances) - 1) / 2) * slot_pitch, divider_t + test_clearances[k]]];

module test_fit() bin(1, test_height_u, test_slots, [for (c = test_clearances) str(c)], test_latches);
module test_divider() divider(test_height_u, "", "blank");

// ---------------------------------------------------------------- plate
// Every printable part, print-oriented and spaced apart: lid behind the
// bin (+Y), dividers in front (-Y). Each part is its own top-level
// statement, so OpenSCAD with the lazy-union feature exports them as
// separate objects in a 3MF. Older versions merge them into one mesh,
// which a slicer can still split ("Split to objects") since nothing touches.
plate_gap = 10;
div_pitch = div_h(height_u) + tab_height + 5;
module all_dividers()
    for (k = [0 : 1 : len(div_labels) - 1])
        translate([0, k * div_pitch, 0]) divider(height_u, div_labels[k]);

// ---------------------------------------------------------------- output
if (part == "bin") main_bin();
else if (part == "dividers") all_dividers();
else if (part == "lid") lid(grid_x, height_u, latch_list(grid_x));
else if (part == "plate") {
    main_bin();
    translate([0, oy + plate_gap, 0]) lid(grid_x, height_u, latch_list(grid_x));
    translate([0, -oy / 2 - plate_gap - len(div_labels) * div_pitch, 0]) all_dividers();
    echo(str("Plate: ", outer(grid_x), " x ", 2 * oy + 2 * plate_gap + len(div_labels) * div_pitch,
             " mm overall - more than one bed? Let the slicer arrange the objects across plates"));
}
else if (part == "preview") { main_bin(); preview_dividers(); shims(); }
else if (part == "preview_closed") { main_bin(); preview_dividers(); shims(); lid_use(grid_x, height_u, latch_list(grid_x)); }
else if (part == "preview_lid") lid_use(grid_x, height_u, latch_list(grid_x));
else if (part == "preview_bin") main_bin();
else if (part == "preview_dividers") preview_dividers();
else if (part == "preview_shims") shims();
else if (part == "section")
    intersection() {
        union() { main_bin(); preview_dividers(); shims(); }
        translate([slot_pitch / 2, -big / 2, -1]) cube([big, big, big]);
    }
else if (part == "test_fit") test_fit();
else if (part == "test_divider") test_divider();
else if (part == "test_lid") lid(1, test_height_u, test_latches, true);
else if (part == "test_all") {
    test_fit();
    translate([outer(1) / 2 + 5, 0, 0]) rotate(-90) test_divider();
    translate([-outer(1) - 5, 0, 0]) lid(1, test_height_u, test_latches, true);
}
