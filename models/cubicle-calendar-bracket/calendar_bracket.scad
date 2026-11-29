// =====================================================================
//  Cubicle calendar bracket  -  print-in-place, fully captive pivot
// ---------------------------------------------------------------------
//  Inverted-U strap slides over the cubicle wall; a C-clip wraps the
//  calendar's end edge; a captive vertical-axis pivot joins them so a
//  flat calendar can span two walls at any angle (full 360 rotation).
//
//  Pivot: the clip carries a round hub on a shaft. The strap carries a
//  closed yoke around the hub: strap bridge below, side walls, and a
//  ring on top that the shaft passes through. The hub is trapped on
//  all sides - no slots, no stops.
//
//  Coordinates (USE frame, all mm):
//    X = along the wall / calendar, 0 = outer end of the bracket
//    Y = through the wall thickness, 0 = wall centre-line
//    Z = up, 0 = top of the cubicle wall
//
//  PRINT: lying on the outer end face (X=0 on the bed). The pivot axis
//  is then horizontal, every clearance gap is a vertical wall, hub /
//  ring / clip floor / strap all sit on the bed, the shaft is a short
//  bridge, and the ring hole is a teardrop. No supports needed.
// =====================================================================

/* [What to render] */
// bracket = one bracket in print orientation; pair / plate = two (second mirrored), one object each in a 3MF with lazy-union; preview = assembled on ghost wall + calendar; section = cut-away to inspect the pivot; test_* = fit coupons
part = "preview"; // [bracket, pair, plate, preview, section, test_strap, test_clip, test_pivot, test_all]
// Clip rotation shown in preview / section (deg)
preview_angle = 60; // [-180:5:180]

/* [Cubicle wall strap] */
wall_t        = 20;    // gap for the wall (measured 19.56)
strap_depth   = 75;    // how far the legs go down the wall
strap_width   = 20;    // strap width along the wall (must be >= axis_x + hub_r)
lead_in       = 1.2;   // chamfer at the leg bottoms to ease sliding on

/* [Calendar clip] */
cal_t         = 10.5;  // slot for the calendar (measured 10.31)
clip_height   = 75;    // how far the clip goes up the calendar edge
clip_depth    = 18;    // how far the clip lips wrap onto the calendar face (incl. end cap)
cal_offset    = 0;     // shift calendar centre-line vs wall centre-line (non-planar faces)
clip_lead_in  = 1.0;   // chamfer at the top of the clip slot

/* [General] */
t             = 3;     // wall thickness of the printed part
grip_rib      = 0;     // height of optional friction ribs (0 = off, try 0.2-0.4)
rib_pitch     = 12;    // spacing of friction ribs

/* [Pivot] */
pivot_clearance = 0.35; // gap between moving parts (tune with test_pivot)
hub_h           = 4;    // captive hub thickness
shaft_r         = 4;    // shaft radius (hub overlaps ring by hub_r - shaft_r)
ring_t          = 3;    // retaining ring thickness

/* [Test coupons] */
test_wall_gaps   = [19.4, 19.6, 19.8, 20.0, 20.2];
test_cal_slots   = [10.1, 10.3, 10.5, 10.7, 10.9];
test_clearances  = [0.25, 0.30, 0.35, 0.40, 0.45];
test_strap_depth = 15;
test_strap_width = 10;
test_clip_height = 20;
label_size       = 3.5;
label_depth      = 0.6;
label_font       = "Liberation Sans:style=Bold";

/* [Hidden] */
$fn = 64;
eps = 0.01;

// ---------- derived ----------
// Yoke side walls line up with the strap legs; the hub is sized to fit
// inside them minus the clearance, so nothing sticks out past the strap.
function hub_rad(c)  = wall_t/2 - c;        // hub radius for a given clearance
hub_r  = hub_rad(pivot_clearance);
axis_x = hub_r * cos(45);                   // hub flat on the bed at 45 deg -> self-supporting
yoke_x = axis_x + hub_r;                    // yoke / ring length along X
function hub_z0(c)   = t + c;               // hub bottom (above strap bridge)
function ring_z0(c)  = hub_z0(c) + hub_h + c;
function floor_z0(c) = ring_z0(c) + ring_t + c;   // clip floor bottom
function yoke_in(c)  = wall_t/2;            // yoke inner half-width = strap leg inner face

assert(strap_width >= yoke_x, "strap_width must be >= axis_x + hub_r");
assert(shaft_r < hub_r - 2, "hub must overlap the ring by at least 2 mm");

// =====================================================================
//  Helpers
// =====================================================================
module xpos() { translate([0,-200,-300]) cube([400,400,600]); }
module along_x(len) { rotate([90,0,90]) linear_extrude(len) children(); }   // 2D (Y,Z) -> extruded +X
module print_orient() { rotate([0,-90,0]) children(); }                      // X(use) -> Z(print)
module rot_axis(ang) { translate([axis_x,0,0]) rotate([0,0,ang]) translate([-axis_x,0,0]) children(); }

module label(txt, y0, y1, z0, z1, xlen) {
    difference() {
        translate([0, y0, z0]) cube([xlen, y1-y0, z1-z0]);
        translate([xlen-label_depth, (y0+y1)/2, (z0+z1)/2])
            along_x(label_depth+1)
                text(txt, size=label_size, halign="center", valign="center", font=label_font);
    }
}

// =====================================================================
//  Strap (inverted U over the wall)
// =====================================================================
module strap_profile(gap, depth) {
    wi = gap/2; wo = wi + t; ch = min(lead_in, t-0.8);
    union() {
        polygon([[-wo,-depth],[-wi-ch,-depth],[-wi,-depth+ch],[-wi,0],
                 [ wi,0],[ wi,-depth+ch],[ wi+ch,-depth],[ wo,-depth],
                 [ wo,t],[-wo,t]]);
        if (grip_rib > 0)
            for (z = [-depth+rib_pitch/2 : rib_pitch : -rib_pitch/2])
                for (s = [-1,1])
                    polygon([[s*wi, z-1],[s*wi, z+1],[s*(wi-grip_rib), z]]);
    }
}
module strap(gap=wall_t, depth=strap_depth, width=strap_width) {
    along_x(width) strap_profile(gap, depth);
}

// =====================================================================
//  Pivot - strap side: closed yoke (side walls + retaining ring)
// =====================================================================
module yoke(c) {
    yi = yoke_in(c);
    // side walls, from the bridge up to the ring top
    for (s = [-1,1])
        translate([0, s > 0 ? yi : -yi-t, 0])
            cube([yoke_x, t, ring_z0(c) + ring_t]);
    // retaining ring with teardrop hole (point toward +X = up when printing)
    difference() {
        translate([0, -yi-t, ring_z0(c)]) cube([yoke_x, 2*(yi+t), ring_t]);
        translate([0,0,ring_z0(c)-1]) linear_extrude(ring_t+2)
            hull() {
                translate([axis_x,0]) circle(r=shaft_r+c);
                translate([axis_x+(shaft_r+c)*sqrt(2), 0]) square(0.02, center=true);
            }
    }
}

// =====================================================================
//  Pivot - clip side: hub + shaft
// =====================================================================
module hub_shaft(c) {
    intersection() {
        translate([axis_x,0,hub_z0(c)]) cylinder(r=hub_rad(c), h=hub_h);
        xpos();                                     // flat on the bed
    }
    translate([axis_x,0,hub_z0(c)+hub_h-eps])
        cylinder(r=shaft_r, h=floor_z0(c)-hub_z0(c)-hub_h+2*eps);
}

// =====================================================================
//  Calendar clip (floor + end cap + lips)
// =====================================================================
module clip_profile(slot, depth) {
    union() {
        difference() {
            translate([0, cal_offset-slot/2-t]) square([depth, slot+2*t]);
            translate([t, cal_offset-slot/2])   square([depth+1, slot]);   // runs past the open end
        }
        if (grip_rib > 0)
            for (x = [t+rib_pitch/2 : rib_pitch : depth-2])
                for (s = [-1,1])
                    polygon([[x-1, cal_offset+s*slot/2],[x+1, cal_offset+s*slot/2],
                             [x, cal_offset+s*(slot/2-grip_rib)]]);
    }
}
module clip(z0, slot=cal_t, height=clip_height, depth=clip_depth, hub_floor=true) {
    ztop = z0 + t + height;
    ch = min(clip_lead_in, t-0.8);
    difference() {
        union() {
            // floor
            intersection() {
                hull() {
                    translate([0, cal_offset-slot/2-t, z0]) cube([depth, slot+2*t, t]);
                    if (hub_floor) translate([axis_x,0,z0]) cylinder(r=shaft_r+2, h=t);
                }
                xpos();
            }
            // cap + lips
            translate([0,0,z0]) linear_extrude(t+height) clip_profile(slot, depth);
        }
        // lead-in chamfers at the slot mouth
        // (start slightly inside the slot so no face sits exactly on the slot wall)
        for (s = [-1,1])
            translate([t-eps,0,0]) along_x(depth+1)
                polygon([[cal_offset+s*(slot/2-0.1), ztop+1],
                         [cal_offset+s*(slot/2+ch+1), ztop+1],
                         [cal_offset+s*(slot/2+ch), ztop],
                         [cal_offset+s*slot/2, ztop-ch],
                         [cal_offset+s*(slot/2-0.1), ztop-ch]]);
    }
}

// =====================================================================
//  Assemblies (USE frame)
// =====================================================================
module strap_side(c=pivot_clearance) { strap(); yoke(c); }
module clip_side(c=pivot_clearance)  { hub_shaft(c); clip(floor_z0(c)); }

module bracket_use(ang=0) {
    color("teal") strap_side();
    color("lightseagreen") rot_axis(ang) clip_side();
}

// =====================================================================
//  Test coupons (built in USE frame, laid out in print orientation)
// =====================================================================
module coupon_strap(g) {
    strap(gap=g, depth=test_strap_depth, width=test_strap_width);
    label(str(g), -g/2-t, g/2+t, t, t+8, test_strap_width);
}
module coupon_clip(s) {
    clip(0, slot=s, height=test_clip_height, hub_floor=false);
    label(str(s), cal_offset-s/2-t, cal_offset+s/2+t, -8, 0, clip_depth);
}
module coupon_pivot(c) {
    w = yoke_in(c) + t;
    // strap side: base plate + label + yoke
    translate([0,-w,0]) cube([yoke_x, 2*w, t]);
    label(str(c), -w, w, -8, eps, yoke_x);
    yoke(c);
    // clip side: hub + shaft + floor plate + twist handle
    hub_shaft(c);
    intersection() {
        translate([axis_x,0,floor_z0(c)]) cylinder(r=hub_r, h=t);
        xpos();
    }
    translate([0,-1.5,floor_z0(c)+t-eps]) cube([2*axis_x, 3, 10]);
}

// =====================================================================
//  Output
// =====================================================================
if (part == "bracket") {
    print_orient() { strap_side(); clip_side(); }
}
// pair (alias plate, the name every model in this repo uses for "all
// printable parts"): each bracket is its own top-level statement, so with
// the lazy-union feature they export as two objects in a 3MF.
else if (part == "pair" || part == "plate") {
    print_orient() { strap_side(); clip_side(); }
    translate([0, 2*(yoke_in(pivot_clearance)+t) + 10, 0])
        print_orient() mirror([0,1,0]) { strap_side(); clip_side(); }
}
else if (part == "preview") {
    bracket_use(preview_angle);
    %translate([-10, -19.56/2, -120]) cube([130, 19.56, 120]);                 // ghost wall
    %rot_axis(preview_angle)
        translate([t, cal_offset-10.31/2, floor_z0(pivot_clearance)+t]) cube([200, 10.31, 150]); // ghost calendar
}
else if (part == "section") {
    intersection() {
        bracket_use(preview_angle);
        translate([-100, 0, -200]) cube([400, 200, 400]);
    }
}
else {
    show_strap = part == "test_strap" || part == "test_all";
    show_clip  = part == "test_clip"  || part == "test_all";
    show_pivot = part == "test_pivot" || part == "test_all";
    if (show_strap)
        for (i = [0:len(test_wall_gaps)-1])
            translate([0, i*(max(test_wall_gaps)+2*t+6), 0])
                print_orient() coupon_strap(test_wall_gaps[i]);
    if (show_clip)
        translate([part == "test_all" ? 45 : 0, 0, 0])
            for (i = [0:len(test_cal_slots)-1])
                translate([0, i*(max(test_cal_slots)+2*t+8), 0])
                    print_orient() coupon_clip(test_cal_slots[i]);
    if (show_pivot)
        translate([part == "test_all" ? 95 : 0, 0, 0])
            for (i = [0:len(test_clearances)-1])
                translate([0, i*(2*(hub_r+max(test_clearances)+t)+8), 0])
                    print_orient() coupon_pivot(test_clearances[i]);
}
