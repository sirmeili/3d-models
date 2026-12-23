// PROTOTYPE - throwaway. Issue #12: V2 of the Dock, next to PROTOTYPE-dock-v1.scad (the printed set).
// Question: is it better with the Stream Deck 60 mm farther back, and with every Arm joint hidden under the Dock?
// Changes from V1: Stream Deck 60 mm back with the MuteMe where it was, Gap 169, all four sockets open only
// at the bottom and the sides (no joint blocks), Arms joined straight across from each foot, and the MuteMe's
// cable under the Dock instead of a tunnel through it. The space under the Stream Deck is hollow, so either Neuron
// fits: turn the Dock over, lay the Neuron and cables in, and snap the bottom panel on. Print the Dock with supports
// under the hollow's flat ceiling only. A 180 deg adapter folds the computer cable back over the Neuron.
// Between the MuteMe and the Stream Deck the Dock is a narrow neck at full height: it hides the MuteMe's plug, and
// the cable runs level inside it and on over the Neuron. Plug the MuteMe in from below, with the Dock upside down.
// Without the Arms the Dock is a plain stand for the Stream Deck and MuteMe. V1's Arms do not fit this Dock.
// Axes: x = right, y = away from the typist, z = up. Platform front face is y = 0.

part = "preview"; // [preview, section, dock, arms, print_arms, bottom, test_joint, test_snap, test_plug, stand, deck, mute, cable, neuron, legs, halves]

/* [Devices] */
mute_d = 59.5;     // measured
mute_h = 23.5;     // measured
mute_plug_z = 5.75; // measured: underside of the plug above the MuteMe's bottom

/* [Platform] */
platform_h = 26;   // height the Stream Deck stand sits at; the 19 mm adapter lies in the hollow under it
lip = 4;           // [1:0.25:4] depth of the stand recess; its walls flare with the stand
margin = 4;        // rim width around the stand
cable_gap = 24;    // [0:40] opening in the rim behind the stand, where its cable comes out

/* [MuteMe seat] */
slab_h = 10;
seat_depth = 5;    // [2:6] how far the MuteMe sits into the slab
seat_wall = 8;     // beside the MuteMe
front_wall = 5;    // in front of the MuteMe; thinner, to keep the Dock well inside a 256 mm bed
seat_gap = 90;     // [40:100] space between the MuteMe and the Stream Deck platform

/* [MuteMe cable, in the neck] */
groove_w = 7;      // [5:10] channel, open to the desk
clip_gap = 3.6;    // [2:0.2:7] opening between the nubs that hold the cable up; a little less than the cable (measured: about 4)
plug_out = 20;     // measured: how far the plug sticks out of the MuteMe
plug_room_w = 20;  // [14:24] opening under the plug, wide enough for fingers
plug_room_l = 34;  // [30:45] the plug sticks out 20 mm and needs about 9 mm more to slide in
plug_h = 7;        // GUESS: height of the plug body (the metal and collar measured 6.1)
neck_w = 22;       // [16:50] narrowest part of the neck
neck_from = 43;    // [30:60] length of the curve behind the MuteMe
neck_to = 28;      // [10:40] length of the curve into the Stream Deck block

/* [Hollow and snap-on bottom] */
room_wall = 4.5;   // [3.5:0.5:8]
ceiling = 3;       // [2:0.5:5]
bottom_t = 2.4;    // the panel sits flush in the underside
bottom_clear = 0.25; // [0.1:0.05:0.5] gap around the panel
clip_bump = 0.8;   // [0.4:0.1:1.2] how far each clip's bump sticks out; bigger = holds harder
clip_play = 0.2;   // gap between a clip and the wall
clip_t = 1.4;
clip_z = 12.5;     // height of the bump
clip_w = 10;

/* [Neuron, under the Stream Deck] */
neuron_l = 46;     // measured
neuron_w = 19.1;   // measured
neuron_t = 6.1;    // measured
adapter_h = 19;    // measured: the 180 deg adapter, top to bottom
adapter_below = 1.9; // measured: how far it sticks out under the Neuron
adapter_out = 7.5; // from a photo: how far it sticks out past the Neuron's end
adapter_w = 13;    // GUESS
kb_plug_w = 11.6;  // from a photo
kb_plug_t = 7;     // GUESS
kb_plug_l = 28;    // from a photo, with strain relief
neuron_x = -8;     // middle of the Neuron
neuron_y = 36;     // far enough forward that every plug ends under the platform
neuron_turn = 139; // [125:160] 180 = the computer port faces the typist
kb_exit = [40.4, 88.4]; // where the keyboard cables leave, mirrored left and right
exit_d = 5.5;           // [4:0.25:8] cable openings: room for one cable, clearance included; the middle one takes two side by side
mouth_flare = 1.5;      // [0:0.5:4] how far the openings widen at the back

/* [Keyboard feet] */
gap = 169;         // between the two Top Leg tips; changes the Arms only
splay = 40;        // [0:2.5:60] total angle between the two lines through each Half's feet (20 per side); changes the Arms only
leg_spacing = 136; // Top Leg tip to Bottom Leg tip (from a reference holder)
deck_forward = -60; // [-80:0] how far the whole Dock sits toward the typist, relative to the feet; negative = farther back; changes the Arms only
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
tab_trim = 0.04;   // taken off each side of the Arms' tabs, because the sockets are closed on top; bigger = looser. 0.04 chosen from V1's test_tabs print
shoulder_gap = 0.05; // between the Arm's shoulders and the Dock block; also set by the Dock only
top_joint_y = 22;  // [21:74] where the back joints sit along the platform's tapered sides; nearly straight across from the Top Legs
bottom_joint_y = -100; // [-100:-14] where the front joints sit along the MuteMe slab, just behind its seat
shoulder_w = 19;   // width of the flat face each Arm butts against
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
chan_top = slab_h - seat_depth + mute_plug_z + plug_h + 0.5;   // roof of the cable channel and of the space around the plug
cable_z = chan_top - 0.5 - plug_h/2;                          // the cable leaves the plug at this height and stays there
if (platform_h - chan_top < 2.5) echo("WARNING: less than 2.5 mm of roof over the MuteMe's cable");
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

echo(str("Dock ", plat_w, " x ", plat_d - seat_y + seat_r + front_wall, " mm; stand sits ", deck_z,
         " mm up; MuteMe top ", slab_h - seat_depth + mute_h, " mm; cable runs ", cable_z, " mm up"));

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
// [x, y, angle] of each Arm's shoulder: back joints square to the platform's tapered side, front ones to the slab's side
top_joint = [side_x(top_joint_y), top_joint_y, side_ang];
bottom_joint = [seat_r + seat_wall, bottom_joint_y, 0];
joints = [top_joint, bottom_joint];
module joint_frame(s, j) scale([s, 1, 1]) translate([j[0], j[1], 0]) rotate(j[2]) children();

// dovetail pointing at the Dock (-x), root at x = 0
module dovetail(c = 0) translate([0, 0, -eps]) linear_extrude(arm_t + 2*eps) offset(delta = c)
  polygon([[0.5, -joint_neck/2], [-joint_l, -joint_head/2], [-joint_l, joint_head/2], [0.5, joint_neck/2]]);
// All sockets are closed on top, so the Dock goes down over the Arms' tabs.
roof_gap = 0.4;    // room above the tab for a slightly sagging socket roof
module joint_slots() for (s = [-1, 1], j = joints) joint_frame(s, j) {
  scale([1, 1, (arm_t + roof_gap)/arm_t]) dovetail(joint_clear);
  translate([-shoulder_gap, -shoulder_w/2, -eps]) cube([1, shoulder_w, arm_t + roof_gap]);
}
if (slab_h - arm_t - roof_gap < 3) echo("WARNING: less than 3 mm of roof over the front sockets");
if (norm([bottom_joint[0] - joint_l, bottom_joint_y - joint_head/2 - seat_y]) < seat_r + 1.2) echo("WARNING: the front sockets run into the MuteMe seat; raise bottom_joint_y");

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
    joint_frame(s, joints[i]) intersection() { dovetail(-tab_trim); translate([-50, -50, 0]) cube([100, 100, arm_t]); }
  }
}
module arm(s) {
  difference() { arm_solid(s); foot_frame(s) at_feet() foot_pocket(); }
  foot_frame(s) at_feet() foot_boss();
}
module arms() for (s = [-1, 1]) arm(s);
module dock() difference() { dock_body(); joint_slots(); }
module bridge() { dock(); arms(); }
// both Arms on one bed, each turned so its foot rail runs front to back
module print_arms() {
  // how far each tab reaches inward once the Arm is turned
  reach = max([for (j = joints) let (d = [gap/2 - j[0], top_leg_y - j[1]])
    d[0]*cos(splay/2) + d[1]*sin(splay/2) + joint_l + joint_head/2]);
  for (s = [-1, 1]) translate([s*(reach + 1), 0, 0]) rotate(-s*splay/2) translate([-s*gap/2, -top_leg_y, 0]) arm(s);
}
// Neuron, adapter, plugs and the start of each cable
module neuron() {
  translate([0, 0, bottom_t]) neuron_parts();
  color("#1d9e75") { z = concat(pc_z, [2.6]); q = concat(pc_path, [[2.75, plat_d + 30]]);
    for (i = [0:len(q) - 2]) hull() for (k = [i, i + 1]) translate([q[k][0], q[k][1], z[k]]) sphere(d = 5, $fn = 24); }
}
module neuron_parts() {
  zm = adapter_below + neuron_t/2;
  nf() {
    color("#333") translate([0, 0, adapter_below]) linear_extrude(neuron_t) neuron_outline();
    color("#555") { translate([-adapter_w/2, neuron_l/2, 0]) cube([adapter_w, adapter_out, adapter_h]);
      translate([-adapter_w/2, neuron_l/2 - 8, adapter_below + neuron_t + 0.5]) cube([adapter_w, 8 + eps, adapter_h - adapter_below - neuron_t - 0.5]); }
    color("#1d9e75") translate([-kb_plug_w/2, -4, 11.2]) cube([kb_plug_w, neuron_l/2 - 4, 7]);
    color("#7f77dd") { end_port() translate([0, -kb_plug_w/2, zm - kb_plug_t/2]) cube([kb_plug_l, kb_plug_w, kb_plug_t]);
      side_port() translate([0, -kb_plug_w/2, zm - kb_plug_t/2]) cube([kb_plug_l, kb_plug_w, kb_plug_t]); }
  }
}
// one side clip cut from the real Dock, and the piece of the panel that snaps into it
module test_snap() {
  c = clips[1];
  module zone(h) translate([c[0], c[1], 0]) rotate(c[2]) translate([-12, -11, -1]) cube([30, 22, h + 1]);
  intersection() { dock(); zone(17); }
  translate([22, 0, 0]) intersection() { bottom(); zone(17); }
}
// the plug cover behind the MuteMe: can the plug be slid in from below?
module test_plug() intersection() { dock(); translate([-19, seat_back - 8, 0]) cube([38, plug_room_l + 26, 40]); }

// one front joint cut from the real Dock and Arm
module test_joint() {
  intersection() { dock(); joint_frame(1, bottom_joint) translate([-joint_l - 5, -shoulder_w/2 - 2, 0]) cube([joint_l + 10, shoulder_w + 4, slab_h]); }
  translate([10, 0, 0]) intersection() { arm_solid(1); joint_frame(1, bottom_joint) translate([-20, -20, 0]) cube([32, 40, arm_t]); }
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
// ---- neck ----
seat_back = seat_y + seat_r;
neck_y0 = seat_back + 2;       // the shoulders end here, clear of the front Arm joints
wide = seat_r + seat_wall;
function neck_half(y) = y <= neck_y0 ? wide
  : y < neck_y0 + neck_from ? neck_w/2 + (wide - neck_w/2)*(1 + cos(180*(y - neck_y0)/neck_from))/2
  : y < -neck_to ? neck_w/2
  : neck_w/2 + 30*(1 - sqrt(max(0, 1 - pow((y + neck_to)/neck_to, 2))));
module front_plan() {
  translate([0, seat_y]) scale([1, (seat_r + front_wall)/wide]) circle(r = wide);
  ys = concat([seat_y], [for (y = [neck_y0:1:-0.5]) y], [0, 4]);
  polygon(concat([for (y = ys) [neck_half(min(y, 0)), y]], [for (i = [len(ys) - 1:-1:0]) [-neck_half(min(ys[i], 0)), ys[i]]]));
}
// low in front of the MuteMe, sweeping up beside it to the platform's height
function neck_top(y) = let (a = seat_y, b = neck_y0 + 2, t = min(1, max(0, (y - a)/(b - a)))) slab_h + (platform_h - slab_h)*(1 - cos(180*t))/2;
module front_body() intersection() {
  linear_extrude(platform_h) front_plan();
  rotate([90, 0, 90]) translate([0, 0, -100]) linear_extrude(200)
    polygon(concat([[seat_y - 60, 0], [seat_y - 60, slab_h]], [for (y = [seat_y:1:neck_y0 + 2]) [y, neck_top(y)]], [[10, platform_h], [10, 0]]));
}
// open to the desk: slide the plug in from below, then press the cable up past the nubs
module cable_groove() {
  difference() {
    translate([-groove_w/2, seat_back, -1]) cube([groove_w, 6 - seat_back, chan_top + 1]);
    for (y = [-46, -26, -6], m = [0, 1]) mirror([m, 0, 0]) translate([0, y + 3, 0]) rotate([90, 0, 0]) linear_extrude(6)
      polygon([[groove_w/2 + 1, cable_z - 8], [groove_w/2, cable_z - 7], [clip_gap/2, cable_z - 4.8], [clip_gap/2, cable_z - 3.6], [groove_w/2, cable_z - 2.4], [groove_w/2 + 1, cable_z - 2.4]]);
  }
  translate([-plug_room_w/2, seat_back - 4, -1]) cube([plug_room_w, plug_room_l + 4, chan_top + 1]);
}
// ---- Neuron bay ----
// Neuron frame: origin at its middle, computer port at +y, angled side port on +x (logo up).
module nf() translate([neuron_x, neuron_y, 0]) rotate(neuron_turn) children();
module neuron_outline() polygon([[-neuron_w/2, neuron_l/2], [neuron_w/2, neuron_l/2], [neuron_w/2, -0.5], [8, -10], [8, -neuron_l/2], [-neuron_w/2, -neuron_l/2]]);
module end_port() translate([-0.7, -neuron_l/2, 0]) rotate(-90) children();   // +x points out of the port
module side_port() translate([8.8, -5, 0]) rotate(-15.5) children();
function to_dock(p) = [neuron_x + p[0]*cos(neuron_turn) - p[1]*sin(neuron_turn), neuron_y + p[0]*sin(neuron_turn) + p[1]*cos(neuron_turn)];
// computer cable: from the folded plug to the middle of the back edge; the MuteMe's cable runs beside it
pc_path = [to_dock([0, -4]), [0.5, 48], [3.8, 61], [3.8, 72], [2.75, 82], [2.75, plat_d + 3]];
pc_z = [17.1, 18, 14.5, 9, 5.3, 5.3];
// x, y, height of the MuteMe's cable: level in the neck, then loose in the hollow
mute_path = [[0, 1, cable_z], [0, 20, 14], [0, 34, 12.6], [0, 46, 12.6], [-2.5, 58, 11.5], [-3.2, 72, 8], [-2.75, 82, 5.2], [-2.75, plat_d + 3, 5.2]];
kb_turn = 50;           // heading of the keyboard cable openings
exit_top = bottom_t + exit_d + 0.1;   // the cables pass over the bottom panel

// post with a domed top: hulls of these are tunnels with an arched roof, which prints without supports
module dome(x, y, d, top) translate([x, y, 0]) { translate([0, 0, -1]) cylinder(d = d, h = top - d/2 + 1, $fn = 48); translate([0, 0, top - d/2]) sphere(d = d, $fn = 48); }
// arched opening that widens like a trumpet toward p, heading a; n cables side by side
// full = true gives the closed round shape, for the bottom panel's half
module mouth(p, a, n = 1, l = 10, full = false) {
  k = 8;
  function at(i) = let (t = min(1, max(0, i - 4)/(k - 4)), g = mouth_flare*(1 - sqrt(1 - t*t))) [-l + l*i/k, exit_d + 2*g, exit_top + g];
  module ring(q) for (y = n > 1 ? [-(n - 1)/2, (n - 1)/2] : [0]) if (full) translate([q[0], y*exit_d, q[2] - q[1]/2]) sphere(d = q[1], $fn = 48); else dome(q[0], y*exit_d, q[1], q[2]);
  translate([p[0], p[1], 0]) rotate(a) {
    for (i = [0:k - 1]) hull() { ring(at(i)); ring(at(i + 1)); }
    hull() { ring(at(k)); ring(at(3*k)); }
  }
}
// The openings split at their middle: the Dock has the top half, and blocks on the bottom panel fill in the lower half.
exit_z = exit_top - exit_d/2;
block_side = 1.6;      // how far each block reaches past the flared opening
module block(n, from, to, c = 0) {
  w = n*exit_d/2 + mouth_flare + block_side - c;
  // sloped shoulders, so the Dock's side of the joint prints without supports
  translate([from, 0, 0]) rotate([90, 0, 90]) linear_extrude(to - from)
    polygon([[-w, c > 0 ? 0 : -1], [w, c > 0 ? 0 : -1], [w, exit_z - 1 - c], [w - 1, exit_z - c], [-w + 1, exit_z - c], [-w, exit_z - 1 - c]]);
}
module at_exits() {
  for (m = [0, 1]) mirror([m, 0, 0]) { $n = 1; translate([kb_exit[0], kb_exit[1], 0]) rotate(kb_turn) children(); }
  { $n = 2; translate([0, plat_d + 0.3, 0]) rotate(90) children(); }
}
// ---- hollow ----
room_top = platform_h - ceiling;
module room_plan(grow = 0) difference() {
  offset(-room_wall + grow) plat_outline();
  // solid around the back Arm joints and in the corners in front of them
  for (m = [-1, 1]) scale([m, 1]) translate([top_joint[0], top_joint[1]]) rotate(top_joint[2])
    offset(delta = -grow) translate([-joint_l - 3.5, -joint_head/2 - 28.5]) square([joint_l + 10, joint_head + 32]);
}
// clips: [x, y, direction the wall faces] of the inside of the wall, right half
clips = [[30, room_wall, -90], [side_x(50) - room_wall/cos(side_ang), 50, side_ang], [20, plat_d - room_wall, 90]];
module at_clips() for (m = [-1, 1], c = clips) scale([m, 1, 1]) translate([c[0], c[1], 0]) rotate(c[2]) children();
ledge = 2.2;       // step the panel rests on
module hollow() {
  translate([0, 0, -1]) linear_extrude(room_top + 1) room_plan();
  translate([0, 0, -1]) linear_extrude(bottom_t + 0.2 + 1) room_plan(ledge);
  at_clips() clip_bump_shape(clip_bump - clip_play + 0.25, clip_w + 1.5);
  for (m = [0, 1]) mirror([m, 0, 0]) mouth(kb_exit, kb_turn);
  mouth([0, plat_d + 0.3], 90, 2);
  at_exits() block($n, -12, 20);
  // finger notch at the front edge of the panel, hidden under the neck
  translate([0, 0, -1]) linear_extrude(7) offset(3) square([10, 12], center = true);
}
// 45 deg ridge along the wall, x = 0 at the wall
module clip_bump_shape(d, w) translate([0, w/2, clip_z]) rotate([90, 0, 0]) linear_extrude(w) polygon([[-0.6, -d - 0.6], [d, 0], [-0.6, d + 0.6]]);
module bottom() {
  linear_extrude(bottom_t) offset(-bottom_clear) room_plan(ledge);
  difference() {
    intersection() { at_exits() block($n, -7, 15, 0.2); linear_extrude(20) plat_outline(); }
    for (m = [0, 1]) mirror([m, 0, 0]) mouth(kb_exit, kb_turn, full = true);
    mouth([0, plat_d + 0.3], 90, 2, full = true);
  }
  at_clips() translate([-clip_play, 0, 0]) {
    translate([-clip_t, -clip_w/2, bottom_t - eps]) cube([clip_t, clip_w, clip_z + 2 - bottom_t]);
    clip_bump_shape(clip_bump, clip_w);
    // stiffer root
    translate([-clip_t + eps, clip_w/2, bottom_t - eps]) rotate([90, 0, 0]) linear_extrude(clip_w) polygon([[0, 0], [-1.2, 0], [0, 1.2]]);
  }
}
if (room_top - bottom_t - adapter_h < 1) echo("WARNING: the 180 deg adapter does not fit under the ceiling; raise platform_h");
echo(str("Hollow: ", 2*(side_x(35) - room_wall), " mm wide in the middle, ", plat_d - 2*room_wall, " mm deep, ", room_top - bottom_t, " mm high"));

module dock_body() difference() {
  union() {
    linear_extrude(deck_z) plat_outline();
    translate([0, 0, deck_z]) stand_rim();
    front_body();
  }
  cable_groove();
  hollow();
  // MuteMe seat
  translate([0, seat_y, slab_h - seat_depth]) cylinder(r = seat_r, h = 40);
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
  back = seat_y + mute_d/2;
  translate([-6, back, cable_z - plug_h/2]) cube([12, plug_out, plug_h]);
  pts = concat([[0, back + plug_out, cable_z]], mute_path, [[-2.75, plat_d + 30, 2.5]]);
  for (i = [0:len(pts) - 2]) hull() for (p = [pts[i], pts[i + 1]]) translate(p) sphere(d = 4, $fn = 24);
}

if (part == "dock") dock();
else if (part == "arms") arms();
else if (part == "print_arms") print_arms();
else if (part == "test_joint") test_joint();
else if (part == "test_snap") test_snap();
else if (part == "test_plug") test_plug();
else if (part == "bottom") bottom();
else if (part == "neuron") neuron();
else if (part == "legs") legs();
else if (part == "halves") halves();
else if (part == "stand") stand();
else if (part == "deck") deck();
else if (part == "mute") mute();
else if (part == "cable") cable();
else if (part == "preview") { color("#8fb3d9") bridge(); stand_in(); mute(); cable(); neuron(); color("#6d93bd") bottom(); legs(); }
else if (part == "section") {
  color("#8fb3d9") difference() { dock(); translate([0, -200, -1]) cube([200, 500, 200]); }
  cable();
  difference() { union() { stand_in(); mute(); } translate([0, -200, -1]) cube([200, 500, 200]); }
}
