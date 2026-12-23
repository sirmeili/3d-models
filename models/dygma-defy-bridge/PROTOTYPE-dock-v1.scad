// PROTOTYPE - throwaway. Issue #12: simplified V1 Dock.
// Question: does a one-piece Dock with a raised Stream Deck platform, a MuteMe
// recess, one open cable channel and fixed foot registrations look and lay out right?
// Three prints: the Dock plus a left and right Arm that drop into it. At the wanted Splay (about 50)
// one piece would be over 330 mm wide. Fixed Splay and Gap: reprint the Arms to change. No Deck Riser, Hub Bay, Neuron Bay,
// Pivots, Detents or Spacers. MuteMe sizes are MEASURED and the Stream Deck stand is traced from
// Elgato's MK.2 STEP file. Foot registrations and MuteMe seat passed their test prints.
// Test prints: part = "test_plate" has all four, or pick one test_* part.
// Axes: x = right, y = away from the typist, z = up. Platform front face is y = 0.

part = "preview"; // [preview, section, dock, arms, print_arms, test_joint, test_fits, test_tabs, test_plate, test_foot, test_feet, test_seat, test_stand, stand, deck, mute, cable, legs, halves]

/* [Devices] */
mute_d = 59.5;     // measured
mute_h = 23.5;     // measured
mute_plug_z = 5.75; // measured: underside of the plug above the MuteMe's bottom

/* [Platform] */
platform_h = 17;   // height the Stream Deck stand sits at
tunnel_w = 14;     // one cable tunnel, sized to thread the MuteMe plug (11.5 x 6.1) through from the back
tunnel_h = 12;
lip = 4;           // [1:0.25:4] depth of the stand recess; its walls flare with the stand
margin = 4;        // rim width around the stand
cable_gap = 24;    // [0:40] opening in the rim behind the stand, where its cable comes out
arch_flat = 6;     // [2:14] flat top of the tunnel; the sides slope up to it at 45 deg, so no supports

/* [MuteMe seat] */
floor_t = 2;       // floor under the tunnel and the channel
slab_h = 10;
seat_depth = 5;    // [2:6] how far the MuteMe sits into the slab
seat_wall = 8;
seat_gap = 30;     // [8:60] space between the MuteMe and the Stream Deck platform
channel_w = 8;

/* [Keyboard feet] */
gap = 164;         // between the two Top Leg tips; changes the Arms only
splay = 40;        // [0:2.5:60] total angle between the two lines through each Half's feet (20 per side); changes the Arms only
leg_spacing = 136; // Top Leg tip to Bottom Leg tip (from a reference holder)
deck_forward = 0;  // [-60:20] how far the whole Dock sits toward the typist, relative to the feet; negative = farther back; changes the Arms only
boss_d = 10.4;     // boss inside the leg loop (from the reference holder)
loop_r = 13;       // outer radius of the loop's rounded end (upper bound from the holder's stop)
foot_floor = 2;    // floor under each foot
reg_h = 4.5;       // height of the boss and lip above that floor
lip_t = 2.5;
pad_out = 16;      // how far the foot pads reach outside the boss (16 = full pad, as tested)

/* [Arm joints] */
joint_l = 9;       // dovetail length
joint_neck = 8;
joint_head = 13;
joint_clear = -0.05; // gap per side, cut into the Dock only; negative = squeeze. -0.05 chosen from the test_fits print
tab_trim = 0.04;   // taken off each side of the Arms' back tabs, for a Dock that is already printed; bigger = looser. 0.04 chosen from the test_tabs print
shoulder_gap = 0.05; // between the Arm's shoulders and the Dock block; also set by the Dock only
top_joint_y = 62;  // [51:74] where the back joints sit along the platform's tapered sides
bottom_joint_y = -52.8; // [-60:-14] where the front joints sit; fixed, so splay and gap change the Arms only
block_w = 24;      // block on the MuteMe slab that holds each front dovetail
block_l = 12;
arm_w = 18;
arm_t = 5;

/* [Keyboard stand-in] */
tent = 25;
// Plan outline of a Half at 25 deg tent, traced from a top-down photo (inner edge about +/-3 mm;
// outer edge rough). Origin at the Top Leg boss, +x outward, +y away from the typist.
half_outline = [[-15.6, 35.4], [-20.0, 29.1], [-24.2, 7.5], [-28.4, -14.0], [-31.5, -32.6], [-39.0, -48.2], [-46.2, -58.7], [-50.2, -72.2], [-44.9, -86.3], [-33.8, -95.0], [-29.8, -103.1], [-29.7, -118.5], [-28.9, -137.4], [-27.5, -154.9], [-25.9, -158.9], [81.0, -163.0], [100.3, -89.0], [109.9, -9.4], [66.9, 25.2], [7.6, 38.6]];

/* [Fit] */
clear = 0.5;

$fn = 96;
eps = 0.01;

// Stream Deck MK.2 stand, outline 2 mm above the desk (right half; front edge at y = 0).
// It tapers toward the back, and is wider higher up, so the rim must stay about 2 mm tall.
stand_half = [[0,0],[53.13,0],[54.29,.21],[55.38,.81],[56.65,2.17],[57.18,3.26],[55.28,3.46],[54.08,3.87],[53.16,4.61],[52.54,5.82],
  [38.68,73.56],[37.9,76.23],[36.6,78.78],[35.52,79.89],[33.94,80.84],[32.62,81.23],[30.63,81.39],[0,81.39]];
stand_w = 2*57.18;
stand_d = 81.39;
module stand_outline() for (m = [0, 1]) mirror([m, 0]) polygon(stand_half);
// Right-half outlines of the stand every 0.25 mm of height, first one at 0.75 mm (same y origin as above)
stand_slices = [[[0.0,80.68],[0.0,1.58],[53.03,1.58],[53.84,1.68],[54.74,2.04],[54.83,2.16],[54.71,2.3],[53.4,2.55],[52.3,3.13],[51.61,3.9],[51.23,4.8],[36.72,75.76],[36.22,77.23],[35.52,78.32],[34.53,79.23],[33.17,79.98],[31.47,80.48],[29.25,80.69]],
  [[0.0,80.82],[0.0,1.27],[53.08,1.27],[54.21,1.47],[55.33,2.08],[55.55,2.29],[55.5,2.48],[53.82,2.71],[52.56,3.34],[51.87,4.11],[51.49,5.0],[37.12,75.32],[36.6,77.08],[35.77,78.41],[34.77,79.37],[33.4,80.14],[31.37,80.69],[29.53,80.83]],
  [[0.0,80.97],[0.0,0.95],[53.09,0.95],[54.23,1.15],[55.34,1.76],[56.08,2.46],[56.04,2.7],[54.52,2.83],[53.26,3.26],[52.26,4.13],[51.75,5.22],[37.51,74.88],[36.9,77.01],[36.01,78.51],[34.91,79.57],[33.63,80.3],[31.69,80.82],[29.81,80.97]],
  [[0.0,81.11],[0.0,0.63],[53.1,0.63],[54.25,0.84],[55.35,1.44],[56.23,2.28],[56.53,2.85],[54.56,3.08],[53.52,3.47],[52.52,4.34],[52.0,5.44],[37.9,74.44],[37.16,77.0],[36.25,78.61],[35.05,79.77],[33.72,80.49],[32.01,80.96],[30.08,81.11]],
  [[0.0,81.25],[0.0,0.32],[53.12,0.32],[54.27,0.53],[55.37,1.13],[56.25,1.97],[56.83,2.8],[56.88,3.06],[56.67,3.17],[55.03,3.25],[53.78,3.68],[52.78,4.55],[52.26,5.67],[38.29,74.0],[37.3,77.2],[36.89,78.05],[36.32,78.84],[35.11,79.96],[33.75,80.71],[32.34,81.09],[30.35,81.25]],
  [[0.0,81.39],[0.0,0.0],[53.13,0.0],[54.29,0.21],[55.38,0.81],[56.65,2.17],[57.18,3.26],[56.97,3.38],[55.28,3.46],[54.08,3.87],[53.16,4.61],[52.54,5.82],[38.68,73.56],[37.9,76.23],[37.34,77.59],[36.6,78.78],[35.52,79.89],[33.94,80.84],[32.62,81.23],[30.63,81.4]],
  [[0.0,81.54],[0.0,-0.32],[53.14,-0.32],[54.31,-0.1],[55.39,0.49],[56.67,1.85],[57.36,3.08],[57.45,3.45],[57.29,3.58],[55.38,3.71],[54.3,4.1],[53.3,4.98],[52.8,6.02],[39.08,73.12],[38.28,75.82],[37.5,77.67],[36.77,78.86],[35.76,79.95],[34.27,80.88],[33.09,81.31],[30.9,81.54]],
  [[0.0,81.68],[0.0,-0.63],[53.15,-0.63],[54.33,-0.42],[55.41,0.18],[56.69,1.55],[57.37,2.76],[57.66,3.65],[57.52,3.79],[55.65,3.92],[54.56,4.32],[53.56,5.19],[53.06,6.23],[39.47,72.68],[38.66,75.41],[37.58,77.88],[36.93,78.96],[35.86,80.07],[34.6,80.92],[32.75,81.54],[31.17,81.68]],
  [[0.0,81.82],[0.0,-0.95],[53.17,-0.95],[54.35,-0.73],[55.42,-0.14],[56.3,0.7],[57.06,1.8],[57.86,3.79],[57.71,4.0],[56.03,4.11],[54.81,4.53],[53.82,5.4],[53.32,6.44],[39.86,72.24],[39.46,73.78],[38.52,76.28],[37.48,78.4],[36.93,79.17],[35.89,80.23],[34.33,81.21],[32.6,81.72],[31.45,81.82]],
  [[0.0,81.96],[0.0,-1.27],[53.18,-1.27],[54.37,-1.05],[55.43,-0.46],[56.31,0.38],[57.07,1.49],[57.68,2.82],[58.02,4.04],[57.83,4.22],[56.03,4.37],[55.07,4.74],[54.2,5.46],[53.58,6.62],[40.25,71.8],[39.84,73.38],[38.91,75.84],[37.63,78.42],[36.94,79.38],[35.74,80.53],[34.31,81.37],[32.74,81.83],[31.33,81.96]],
  [[0.0,82.11],[0.0,-1.58],[53.19,-1.58],[54.39,-1.36],[55.45,-0.78],[56.33,0.06],[57.09,1.18],[57.7,2.51],[58.15,4.25],[57.99,4.43],[56.52,4.54],[55.33,4.95],[54.46,5.67],[53.84,6.83],[40.64,71.37],[40.22,72.98],[39.3,75.41],[37.81,78.37],[36.94,79.6],[35.94,80.56],[34.28,81.51],[32.86,81.94],[31.08,82.11]],
  [[0.0,82.25],[0.0,-1.9],[53.2,-1.9],[54.41,-1.68],[55.45,-1.1],[56.34,-0.25],[57.19,1.03],[57.95,2.91],[58.27,4.42],[58.13,4.63],[56.51,4.8],[55.33,5.33],[54.56,6.08],[54.1,7.06],[41.04,70.92],[40.59,72.58],[39.7,74.96],[38.23,77.88],[37.39,79.23],[36.09,80.58],[34.88,81.37],[33.18,82.0],[30.84,82.25]],
  [[0.0,82.39],[0.0,-2.22],[53.22,-2.22],[54.43,-1.99],[55.47,-1.42],[56.51,-0.36],[57.44,1.18],[58.0,2.71],[58.34,4.68],[58.17,4.86],[56.68,5.04],[55.59,5.54],[54.82,6.3],[54.36,7.24],[41.43,70.48],[40.97,72.18],[40.09,74.53],[38.59,77.48],[37.37,79.42],[36.04,80.74],[34.47,81.68],[32.64,82.23],[30.6,82.39]],
  [[0.0,82.53],[0.0,-2.53],[53.23,-2.53],[54.45,-2.31],[55.48,-1.73],[56.54,-0.66],[57.45,0.86],[58.18,3.05],[58.41,4.87],[58.24,5.07],[56.59,5.37],[55.8,5.79],[55.07,6.51],[54.63,7.45],[41.82,70.04],[41.11,72.52],[40.36,74.34],[38.98,77.05],[37.34,79.6],[36.07,80.84],[34.33,81.85],[32.39,82.37],[30.35,82.53]]];
slice_h = 0.25;
stand_shift = 0.7; // centres the flared recess front to back on the platform
rim_t = 2.1;       // rim wall at the top of the recess
if (lip > 4) echo("WARNING: the stand is only traced up to 4 mm");

plat_w = stand_w + 2*(margin + clear);
plat_d = stand_d + 2*(margin + clear);
deck_z = platform_h;
if (platform_h < floor_t + tunnel_h + 2) echo("WARNING: less than 2 mm of roof over the cable tunnel");
// Platform outline: follows the stand's taper, just outside the rim. Its straight sides run along side_a to side_b.
plat_grow = rim_t + clear + 0.6;
stand_y0 = margin + clear + stand_shift;
side_a = [58.41, 4.87];              // the two points of the widest stand outline that the straight side touches
side_b = [41.82, 70.04];
side_ang = atan((side_a[0] - side_b[0])/(side_b[1] - side_a[1]));
function side_x(y) = side_a[0] - (y - stand_y0 - side_a[1])*tan(side_ang) + plat_grow/cos(side_ang);
module plat_outline() intersection() {
  translate([0, stand_y0]) hull() offset(plat_grow) for (m = [0, 1]) mirror([m, 0]) polygon(stand_slices[len(stand_slices) - 1]);
  translate([-100, 0]) square([200, plat_d]);
}
seat_r = mute_d/2 + clear;
seat_y = -(seat_gap + seat_r);

echo(str("Dock ", plat_w, " x ", plat_d - seat_y + seat_r + seat_wall, " mm; stand sits ", deck_z,
         " mm up; MuteMe top ", slab_h - seat_depth + mute_h, " mm; tunnel ", tunnel_w, " x ", tunnel_h, " mm"));

module rounded(w, d, h, r = 5) linear_extrude(h) offset(r) square([w - 2*r, d - 2*r], center = true);

// ---- foot registrations ----
top_leg_y = 75 + deck_forward;                 // the platform front stays at y = 0, so the feet move back
// Foot frame: origin at the Top Leg tip, +x outward along the legs, -y toward the typist.
module foot_frame(s) scale([s, 1, 1]) translate([gap/2, top_leg_y, 0]) rotate(splay/2) children();
module at_feet() for (y = [0, -leg_spacing]) translate([0, y, 0]) children();
pocket_r = loop_r + clear;
pad_r = pocket_r + lip_t;

module foot_pad() intersection() {
  cylinder(r = pad_r, h = foot_floor);
  translate([-50, -50, 0]) cube([50 + pad_out, 100, 50]);
}
module foot_lip() intersection() {
  cylinder(r = pad_r, h = foot_floor + reg_h);
  translate([-pad_r - 1, -pad_r, 0]) cube([pad_r - 2, 2*pad_r, 50]);
}
module foot_pocket() translate([0, 0, foot_floor]) {
  cylinder(r = pocket_r, h = 20);
  translate([0, -pocket_r, 0]) cube([40, 2*pocket_r, 20]);
}
module foot_boss() {
  cylinder(d = boss_d, h = foot_floor + reg_h - 1);
  translate([0, 0, foot_floor + reg_h - 1]) cylinder(d1 = boss_d, d2 = boss_d - 2, h = 1);
}

// where each Arm meets the Dock
bottom_leg_y = top_leg_y - leg_spacing*cos(splay/2);
// [x, y, angle] of each Arm's shoulder; the back joints are inside the platform, square to its tapered side
top_joint = [side_x(top_joint_y), top_joint_y, side_ang];
bottom_joint = [seat_r + seat_wall + block_l + 0.3, bottom_joint_y, 0];
joints = [top_joint, bottom_joint];
module joint_frame(s, j) scale([s, 1, 1]) translate([j[0], j[1], 0]) rotate(j[2]) children();

// dovetail pointing at the Dock (-x), root at x = 0
module dovetail(c = 0) translate([0, 0, -eps]) linear_extrude(arm_t + 2*eps) offset(delta = c)
  polygon([[0.5, -joint_neck/2], [-joint_l, -joint_head/2], [-joint_l, joint_head/2], [0.5, joint_neck/2]]);
module joint_blocks() for (s = [-1, 1]) joint_frame(s, bottom_joint) translate([-block_l - 1.3, -block_w/2, 0]) cube([block_l + 1.3 - shoulder_gap, block_w, arm_t]);
// The back sockets are closed on top, so the Dock goes down over the Arms' tabs.
roof_gap = 0.4;    // room above the tab for a slightly sagging socket roof
module joint_slots() for (s = [-1, 1]) {
  joint_frame(s, bottom_joint) scale([1, 1, 1.1]) dovetail(joint_clear);
  joint_frame(s, top_joint) {
    scale([1, 1, (arm_t + roof_gap)/arm_t]) dovetail(joint_clear);
    translate([-shoulder_gap, -block_w/2, -eps]) cube([1, block_w, arm_t + roof_gap]);
  }
}

// solid frame of one Arm, before the pockets are cut
module arm_solid(s) {
  foot_frame(s) {
    at_feet() foot_pad();
    translate([-arm_w/2, -leg_spacing, 0]) cube([arm_w, leg_spacing, arm_t]);
    // lip only around the rounded end, so the leg's two sides leave outward
    at_feet() foot_lip();
  }
  for (i = [0, 1]) {
    hull() {
      foot_frame(s) translate([0, -i*leg_spacing, 0]) cylinder(d = arm_w, h = arm_t);
      joint_frame(s, joints[i]) translate([0, -arm_w/2, 0]) cube([1, arm_w, arm_t]);
    }
    joint_frame(s, joints[i]) intersection() { dovetail(i == 0 ? -tab_trim : 0); translate([-50, -50, 0]) cube([100, 100, arm_t]); }
  }
}
module arm(s) {
  difference() { arm_solid(s); foot_frame(s) at_feet() foot_pocket(); }
  foot_frame(s) at_feet() foot_boss();
}
module arms() for (s = [-1, 1]) arm(s);
module dock() difference() { union() { dock_body(); joint_blocks(); } joint_slots(); }
module bridge() { dock(); arms(); }
// both Arms on one bed, each turned so its foot rail runs front to back
module print_arms() {
  // how far each tab reaches inward once the Arm is turned
  reach = max([for (j = joints) let (d = [gap/2 - j[0], top_leg_y - j[1]])
    d[0]*cos(splay/2) + d[1]*sin(splay/2) + joint_l + joint_head/2]);
  for (s = [-1, 1]) translate([s*(reach + 1), 0, 0]) rotate(-s*splay/2) translate([-s*gap/2, -top_leg_y, 0]) arm(s);
}
// one back joint cut from the real Dock and Arm: does the Dock press down over the tab, snug and flush?
module test_joint() {
  intersection() { dock(); joint_frame(1, top_joint) translate([-joint_l - 5, -block_w/2, 0]) cube([joint_l + 10, block_w, arm_t + 4]); }
  translate([10, 0, 0]) intersection() { arm_solid(1); joint_frame(1, top_joint) translate([-20, -20, 0]) cube([32, 40, arm_t]); }
}

// Four sockets, each a different joint_clear, to try with one Arm tab. Holes count them: 1 = first value.
fit_values = [0, -0.05, -0.10, -0.15];
module test_fits() for (i = [0:len(fit_values) - 1]) translate([0, i*block_w, 0]) difference() {
  translate([-6, 0, 0]) cube([block_l + 6.3 - shoulder_gap, block_w + (i < len(fit_values) - 1 ? eps : 0), arm_t]);
  translate([block_l + 0.3, block_w/2, 0]) scale([1, 1, 1.1]) dovetail(fit_values[i]);
  for (h = [0:i]) translate([-2.5, block_w/2 + (h - i/2)*4, -1]) cylinder(d = 2, h = arm_t + 2, $fn = 24);
}

// Three loose tabs with a grip, to try in the printed Dock's back sockets. Holes count them: 1 = first value.
tab_values = [0.02, 0.04, 0.06];
module test_tabs() for (i = [0:len(tab_values) - 1]) translate([0, i*(arm_w + 4), 0]) difference() {
  union() {
    translate([0, -arm_w/2, 0]) cube([14, arm_w, arm_t]);
    intersection() { dovetail(-tab_values[i]); translate([-50, -50, 0]) cube([100, 100, arm_t]); }
  }
  for (h = [0:i]) translate([8, (h - i/2)*4, -1]) cylinder(d = 2, h = arm_t + 2, $fn = 24);
}

module legs() color("#555") for (s = [-1, 1]) foot_frame(s) at_feet() translate([0, 0, foot_floor + 0.1]) difference() {
  union() { cylinder(r = loop_r, h = 6); translate([0, -loop_r, 0]) cube([125, 2*loop_r, 6]); }
  translate([0, 0, -1]) { cylinder(r = 6.5, h = 9); translate([0, -6.5, 0]) cube([112, 13, 9]); }
}
// sheared, not rotated, so the plan outline stays true: the inner edge is the high side
module halves() color("#999", 0.35) for (s = [-1, 1]) foot_frame(s)
  multmatrix([[1, 0, 0, 0], [0, 1, 0, 0], [-tan(tent), 0, 1, 8 + 110*tan(tent)], [0, 0, 0, 1]]) linear_extrude(18) polygon(half_outline);

bx = 2*(gap/2 + leg_spacing*sin(splay/2) + pad_out*cos(splay/2) + sqrt(max(0, pad_r*pad_r - pad_out*pad_out))*sin(splay/2));
echo(str("Assembled width ", bx, " mm; Bottom Legs ", gap + 2*leg_spacing*sin(splay/2), " mm apart"));
if (gap/2 - pad_r < side_x(top_leg_y) + 1) echo("WARNING: Top Leg pads run into the Dock; raise gap");

module stand_slice(i) for (m = [0, 1]) mirror([m, 0]) polygon(stand_slices[i]);
// rim with a stepped recess: each step is the stand's own outline at the top of that step
module stand_rim() {
  n = round((lip - 0.5)/slice_h);      // slices used; the first covers 0 to 0.75 mm
  translate([0, margin + clear + stand_shift, 0]) difference() {
    linear_extrude(lip) offset(rim_t + clear) stand_slice(n - 1);
    for (i = [0:n - 1]) translate([0, 0, i == 0 ? -1 : 0.5 + i*slice_h]) linear_extrude(lip + 2) offset(clear) stand_slice(i);
    translate([-cable_gap/2, stand_d - 8, -1]) cube([cable_gap, 25, lip + 2]);
  }
}
// tunnel cross-section: x across, y up from its floor
module tunnel_shape() {
  rise = min((tunnel_w - arch_flat)/2, tunnel_h - 1);
  offset(1) offset(delta = -1) polygon([[-tunnel_w/2, 0], [tunnel_w/2, 0], [tunnel_w/2, tunnel_h - rise], [tunnel_w/2 - rise, tunnel_h], [rise - tunnel_w/2, tunnel_h], [-tunnel_w/2, tunnel_h - rise]]);
}
module dock_body() difference() {
  union() {
    linear_extrude(deck_z) plat_outline();
    translate([0, 0, deck_z]) stand_rim();
    // MuteMe slab, flowing into the platform
    hull() {
      translate([0, seat_y, 0]) cylinder(r = seat_r + seat_wall, h = slab_h);
      translate([-(seat_r + seat_wall), 0, 0]) cube([2*(seat_r + seat_wall), 8, slab_h]);
    }
  }
  // cable tunnel, open front and back
  translate([0, plat_d + 1, floor_t]) rotate([90, 0, 0]) linear_extrude(plat_d + 2) tunnel_shape();
  // MuteMe seat
  translate([0, seat_y, slab_h - seat_depth]) cylinder(r = seat_r, h = seat_depth + 1);
  // open channel from the MuteMe to the tunnel, as wide as the tunnel so the plug can come up through it
  translate([-tunnel_w/2, seat_y + seat_r - 2, floor_t]) cube([tunnel_w, seat_gap + 2.01, slab_h]);
  // cable channel: starts under the MuteMe's centre, so a side OR bottom cable exit works
  translate([0, seat_y, floor_t]) cylinder(d = channel_w, h = slab_h);
  translate([-channel_w/2, seat_y, floor_t]) cube([channel_w, -seat_y + 1, slab_h]);
}

// Stream Deck MK.2 on its stand: key positions and angle from Elgato's file, shapes simplified
deck_tilt = 49.7;
module stand_in() { stand(); deck(); }
module on_stand() translate([0, margin + clear + stand_shift + 1.89, deck_z]) children(); // STEP frame: front of the underside at y = 0
module stand() color("#444") on_stand() hull() {
  translate([0, -1.89, 0.6]) linear_extrude(1.4) stand_outline();
  translate([0, 1.5, 0]) linear_extrude(0.1) offset(-3) stand_outline();
  for (s = [-1, 1]) { translate([s*55, -4, 7]) sphere(3, $fn = 16); translate([s*55, 50, 63]) sphere(3, $fn = 16); }
  translate([-42, 82, 10]) cube([84, 2.8, 2]);
}
module deck() on_stand() translate([0, -7.2, 6.5]) rotate([deck_tilt, 0, 0]) {
  color("#222") translate([0, 42, 0]) rounded(117.7, 84, 5, 6);
  color("#6cf") for (c = [-2:2], r = [0:2]) translate([c*20, 18.5 + r*21, 5]) rounded(17, 17, 1.8, 3);
}
module mute() translate([0, seat_y, slab_h - seat_depth]) {
  color("#eee") cylinder(d = mute_d, h = mute_h - 6);
  color("#f39") translate([0, 0, 6]) cylinder(d = mute_d + 0.6, h = 4);
  color("#ddd") translate([0, 0, mute_h - 6]) cylinder(d1 = mute_d, d2 = mute_d - 10, h = 6);
}
// Plug body size (12 x 22 x 7) is a guess; only its underside height is measured.
module cable() color("#ff7f00") {
  base = slab_h - seat_depth + mute_plug_z;
  back = seat_y + mute_d/2;
  translate([-6, back, base]) cube([12, 22, 7]);
  pts = [[back + 21, base + 3.5], [3, 11], [20, floor_t + 2.5], [plat_d + 30, floor_t + 2.5]];
  for (i = [0:2]) hull() for (p = [pts[i], pts[i+1]]) translate([0, p[0], p[1]]) sphere(d = 4, $fn = 24);
}

// ---- test prints: flat on the bed, no supports ----
// One foot of the real bridge: does the leg loop drop over the boss and inside the lip?
module test_foot() {
  difference() {
    union() {
      foot_pad();
      foot_lip();
    }
    foot_pocket();
  }
  foot_boss();
}
// Both bosses of one Half on a thin strip, no lips, so only tip spacing decides the fit.
// Boss tops sit as high above the strip as on the bridge. Same part for either Half.
strip_t = 1.2;
module test_feet() {
  hull() at_feet() cylinder(d = arm_w, h = strip_t);
  at_feet() { cylinder(r = pad_r, h = strip_t); translate([0, 0, strip_t - foot_floor]) intersection() { foot_boss(); translate([-20, -20, foot_floor - strip_t]) cube(40); } }
}
// MuteMe seat, its channel and the mouth of the tunnel, cut from the real dock.
// The seat's middle is open to save filament.
module test_seat() difference() {
  intersection() {
    dock_body();
    union() {
      translate([0, seat_y, 0]) cylinder(r = seat_r + 3, h = 50);
      translate([-14, seat_y, 0]) cube([28, -seat_y + 15, deck_z]);
    }
  }
  translate([0, seat_y, -1]) cylinder(r = seat_r - 5, h = 50);
}
// The full rim the stand drops into, without the platform under it.
module test_stand() stand_rim();
module test_plate() {
  translate([pad_r, 0, 0]) rotate(90) test_feet();                       // along the back
  translate([-10, -plat_d - pad_r - 6, 0]) test_stand();
  translate([-10, -plat_d/2 - pad_r - 6, 0]) test_foot();                // inside the rim
  translate([-10 + plat_w/2 + 6 + seat_r + 3, -pad_r - 6 - 15, 0]) test_seat();
}

if (part == "dock") dock();
else if (part == "arms") arms();
else if (part == "print_arms") print_arms();
else if (part == "test_joint") test_joint();
else if (part == "test_fits") test_fits();
else if (part == "test_tabs") test_tabs();
else if (part == "test_plate") test_plate();
else if (part == "test_foot") test_foot();
else if (part == "test_feet") test_feet();
else if (part == "test_seat") translate([0, -seat_y, 0]) test_seat();
else if (part == "test_stand") test_stand();
else if (part == "legs") legs();
else if (part == "halves") halves();
else if (part == "stand") stand();
else if (part == "deck") deck();
else if (part == "mute") mute();
else if (part == "cable") cable();
else if (part == "preview") { color("#8fb3d9") bridge(); stand_in(); mute(); cable(); legs(); }
else if (part == "section") {
  color("#8fb3d9") difference() { dock(); translate([0, -200, -1]) cube([200, 500, 200]); }
  cable();
  difference() { union() { stand_in(); mute(); } translate([0, -200, -1]) cube([200, 500, 200]); }
}
