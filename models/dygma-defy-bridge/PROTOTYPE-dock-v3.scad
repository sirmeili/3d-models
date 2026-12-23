// PROTOTYPE - throwaway. Issue #12: V3 of the Dock, next to PROTOTYPE-dock-v2.scad (V2, saved and tagged).
// Question: can the Dock hold the bare Stream Deck, so a USB hub and the Neuron fit in the space behind it?
// Changes from V2: Elgato's stand is gone. The Dock itself is the wedge, and the Stream Deck's body plugs into it with a
// light friction fit, like it does in its own stand. A Tripp Lite U460-004-2A2C-2 hub sits under its front edge, tilted
// 24 deg so the ports angle up at the typist, and the Neuron lies loose behind it. The Stream Deck sits 1 mm lower than in V2.
// Assembly: hub, Neuron and all cables onto the bottom panel, with the cables in their openings (the plugs do not fit
// through once it is closed). Then the Dock: front tongues first, back snaps down. The Stream Deck goes in last.
// The Dock is about 257 mm long: print it diagonally (part "print_dock"). Supports: under the lintel over the ports,
// and under the top edge of the cradle if your printer needs it. V2's Arms fit this Dock.
// Axes: x = right, y = away from the typist, z = up. The front of the wedge is y = 0.

part = "preview"; // [preview, section, dock, print_dock, arms, print_arms, bottom, test_cradle, test_ports, test_snap, test_hub_front, test_hub_base, test_back, test_back_base, test_plug, deck, hub, neuron, mute, cables, legs, halves]

/* [Devices] */
mute_d = 59.5;     // measured
mute_h = 23.5;     // measured
mute_plug_z = 5.75; // measured: underside of the plug above the MuteMe's bottom

/* [Stream Deck cradle] */
deck_z = 25;       // [15:0.5:35] height of the bottom of Elgato's own stand above the desk, if it were here (V2: 26)
test_ring = 0;     // [0:1:5] for part test_cradle: 0 = deck_clear, 1 = 0.1, 2 = 0.2, 3 = 0.3, 4 = 0.0, 5 = -0.1 mm
deck_clear = 0.1;  // [-0.1:0.05:0.6] gap around the Stream Deck's body; 0.1 chosen from the printed test ring 1; Elgato's own stand has about 0.1
wedge_wall = 3.4;  // [2.4:0.2:5]
depth = 100;       // [90.4:0.5:106] front to back of the wedge (V2: 90.4)

/* [Hub: Tripp Lite U460-004-2A2C-2] */
hub_l = 60.1;      // spec sheet
hub_w = 39.7;      // spec sheet
hub_h = 9.5;       // spec sheet
hub_x = 0;         // middle of the hub
hub_cable_y = 19.9; // GUESS: where the cable leaves the hub's right end, from the front edge
hub_z = 24;        // [13:0.5:32] height of the middle of the ports
hub_tilt = 24;     // [3:1:35] ports angled up; more tilt needs a higher hub_z and deck_z
hub_clear = 0.35;  // gap around the hub
hub_lip = 0.7;     // [0.5:0.1:2] how much of the hub's front edge the Dock covers, all around

/* [Neck between the hub and the MuteMe] */
neck_roof = 2.5;   // [2:0.25:5] thickness over the MuteMe's plug; sets the height of the whole neck
neck_w = 22;       // [16:50] narrowest part, as in V2
neck_from = 43;    // [30:60] length of the curve behind the MuteMe
neck_to = 30;      // [20:40] length of the curve into the wedge

/* [MuteMe seat] */
slab_h = 10;
seat_depth = 5;    // [2:6] how far the MuteMe sits into the slab
seat_wall = 8;     // beside the MuteMe
front_wall = 5;    // in front of the MuteMe
seat_gap = 90;     // space between the MuteMe and the wedge

/* [MuteMe cable, in the neck] */
groove_w = 7;      // [5:10] channel, open to the desk
clip_gap = 3.6;    // [2:0.2:7] opening between the nubs that hold the cable up; a little less than the cable (measured: about 4)
plug_out = 20;     // measured: how far the plug sticks out of the MuteMe
plug_room_w = 20;  // [14:24] opening under the plug, wide enough for fingers
plug_room_l = 34;  // [30:45] the plug sticks out 20 mm and needs about 9 mm more to slide in
plug_h = 7;        // GUESS: height of the plug body (the metal and collar measured 6.1)

/* [Snap-on bottom] */
room_wall = 4.5;   // [3.5:0.5:8]
bottom_t = 2.4;    // the panel sits flush in the underside
bottom_clear = 0.25; // [0.1:0.05:0.5] gap around the panel
clip_bump = 0.8;   // [0.4:0.1:1.2] how far each clip's bump sticks out; bigger = holds harder
clip_play = 0.2;   // gap between a clip and the wall
clip_t = 1.4;
clip_z = 12.5;     // height of the bump
clip_w = 10;

/* [Neuron, behind the hub] */
neuron_kind = "wireless"; // [wireless, wired]
// wired Neuron, Y-shaped: 34.2 long, 30.6 wide, 10 thick (all measured); its outline is from the photos
wired_l = 34.2;
wired_t = 10;
wired_ang = 23.5;  // from a photo: how far each keyboard port points outward
wired_pos = [0, 44.2, 10.8];
wired_turn = 180;
wired_tilt = 16.1; // it lies loose, leaning on the hub's back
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
neuron_pos = [-17.6, 49.3, 7.2]; // middle of the Neuron; the last number is its height above the panel
neuron_turn = 129.5;
neuron_tilt = 12.6; // it lies loose, leaning on the hub's back; these three only place the stand-in
kb_exit = [40.4, 98];   // where the keyboard cables leave, mirrored left and right
exit_d = 5.5;           // [4:0.25:8] cable openings: room for one cable, clearance included; the middle one takes three side by side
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

// Footprint of the wedge: V2's platform, which followed the top of Elgato's stand (right half)
foot_half = [[0.0,82.53],[0.0,-2.53],[53.23,-2.53],[54.45,-2.31],[55.48,-1.73],[56.54,-0.66],[57.45,0.86],[58.18,3.05],[58.41,4.87],[58.24,5.07],[56.59,5.37],[55.8,5.79],[55.07,6.51],[54.63,7.45],[41.82,70.04],[41.11,72.52],[40.36,74.34],[38.98,77.05],[37.34,79.6],[36.07,80.84],[34.33,81.85],[32.39,82.37],[30.35,82.53]];
stand_w = 2*57.18;
stand_d = 81.39;
// From Elgato's CAD file, in its own frame: +y up the face, +z out of the screen
plate = [[-58.68,-38.53],[-58.11,-39.97],[-57.14,-41.19],[-55.87,-42.08],[-53.77,-42.65],[54.4,-42.58],[56.42,-41.77],[57.57,-40.74],[58.39,-39.41],[58.84,-37.27],[58.75,36.83],[57.94,38.84],[56.91,40.0],[55.59,40.82],[53.44,41.26],[-54.71,41.11],[-56.15,40.53],[-57.36,39.57],[-58.26,38.3],[-58.75,36.83]];   // the faceplate's outline
plate_z = [55.9, 60.8];
// outline of the body behind the faceplate, at several depths [z, points]
body = [[55.7,[[53.23,-40.47],[53.88,-40.4],[54.52,-40.21],[55.1,-39.91],[55.62,-39.48],[56.05,-38.97],[56.36,-38.38],[56.56,-37.74],[56.62,-37.08],[56.56,36.31],[56.38,36.94],[56.07,37.53],[55.65,38.05],[55.14,38.48],[54.53,38.81],[53.9,39.0],[53.24,39.07],[-53.23,39.07],[-53.87,39.01],[-54.51,38.82],[-55.12,38.49],[-55.63,38.07],[-56.05,37.56],[-56.36,36.97],[-56.56,36.34],[-56.62,35.7],[-56.62,-37.05],[-56.56,-37.72],[-56.37,-38.35],[-56.06,-38.95],[-55.65,-39.45],[-55.13,-39.88],[-54.54,-40.2],[-53.9,-40.4],[-53.24,-40.47]]],[54,[[-53.15,38.99],[-53.88,38.92],[-55.03,38.43],[-55.92,37.56],[-56.44,36.43],[-56.54,35.83],[-56.51,-37.51],[-56.35,-38.13],[-56.05,-38.76],[-55.58,-39.38],[-55.03,-39.83],[-54.41,-40.15],[-53.74,-40.34],[53.15,-40.39],[53.92,-40.31],[54.58,-40.08],[55.18,-39.72],[55.7,-39.24],[56.15,-38.59],[56.41,-37.95],[56.54,-37.25],[56.49,36.21],[56.05,37.37],[55.21,38.3],[54.55,38.69],[53.96,38.9],[53.3,38.99]]],[52.5,[[56.32,35.94],[56.14,36.59],[55.48,37.66],[54.99,38.1],[54.45,38.41],[53.25,38.71],[-53.0,38.71],[-53.79,38.63],[-54.4,38.43],[-54.95,38.12],[-55.43,37.72],[-55.84,37.2],[-56.13,36.64],[-56.32,35.99],[-56.38,-36.21],[-56.16,-37.56],[-55.53,-38.71],[-55.06,-39.17],[-54.48,-39.54],[-53.87,-39.75],[-53.2,-39.83],[53.02,-39.83],[53.84,-39.76],[54.45,-39.55],[55.03,-39.19],[55.5,-38.74],[55.88,-38.18],[56.31,-36.97],[56.38,-36.29]]],[51,[[56.15,34.91],[56.08,35.59],[55.87,36.29],[55.49,36.95],[55.01,37.48],[54.43,37.89],[53.85,38.14],[53.22,38.28],[-52.8,38.3],[-53.54,38.22],[-54.16,38.03],[-54.69,37.73],[-55.23,37.27],[-55.66,36.71],[-55.97,36.01],[-56.13,35.3],[-56.09,-36.06],[-55.68,-37.28],[-55.31,-37.83],[-54.86,-38.29],[-54.26,-38.68],[-53.67,-38.89],[-53.06,-38.97],[52.83,-38.97],[53.59,-38.91],[54.18,-38.71],[54.79,-38.34],[55.25,-37.9],[55.63,-37.37],[55.91,-36.76],[56.15,-35.41]]],[49.5,[[-55.86,-35.16],[-55.45,-36.41],[-55.1,-36.95],[-54.66,-37.4],[-54.16,-37.74],[-53.47,-38.02],[-52.73,-38.11],[52.64,-38.11],[53.33,-38.05],[54.03,-37.81],[54.55,-37.49],[55.37,-36.55],[55.83,-35.36],[55.91,-34.76],[55.91,34.5],[55.84,35.2],[55.61,35.94],[55.3,36.49],[54.85,37.0],[54.36,37.38],[53.6,37.73],[52.96,37.87],[-53.22,37.83],[-53.84,37.65],[-54.42,37.35],[-55.0,36.86],[-55.45,36.25],[-55.71,35.68],[-55.88,34.99]]],[48.8,[[55.81,34.31],[55.73,35.02],[55.49,35.78],[55.06,36.46],[54.51,37.01],[53.79,37.43],[53.17,37.62],[-52.5,37.69],[-53.14,37.63],[-53.76,37.44],[-54.49,37.02],[-55.05,36.48],[-55.48,35.8],[-55.73,35.04],[-55.81,34.31],[-55.76,-34.74],[-55.35,-36.0],[-54.57,-36.98],[-54.03,-37.35],[-53.38,-37.61],[-52.63,-37.71],[53.21,-37.65],[53.93,-37.41],[54.57,-36.98],[55.35,-36.0],[55.76,-34.74]]],[48.3,[[-55.68,-34.44],[-55.27,-35.71],[-54.5,-36.69],[-53.93,-37.08],[-53.32,-37.32],[-52.55,-37.43],[53.13,-37.37],[53.85,-37.12],[54.5,-36.69],[55.27,-35.71],[55.68,-34.44],[55.7,34.22],[55.63,34.89],[55.35,35.72],[54.92,36.38],[54.35,36.92],[53.25,37.43],[52.61,37.54],[-52.44,37.54],[-53.18,37.45],[-53.82,37.23],[-54.35,36.92],[-54.88,36.43],[-55.33,35.76],[-55.67,34.59]]],[47.9,[[55.6,29.65],[55.29,30.91],[49.22,37.12],[48.38,37.34],[46.9,37.44],[-47.55,37.43],[-48.83,37.25],[-55.24,31.0],[-55.51,30.26],[-55.67,28.11],[-55.62,-34.2],[-55.21,-35.48],[-54.45,-36.45],[-53.86,-36.86],[-53.26,-37.09],[-52.49,-37.2],[53.06,-37.14],[53.79,-36.89],[54.45,-36.45],[55.21,-35.48],[55.62,-34.2]]],[47.5,[[-55.6,26.67],[-55.56,-33.96],[-55.18,-35.19],[-54.44,-36.17],[-53.78,-36.64],[-53.21,-36.86],[-52.43,-36.97],[52.99,-36.91],[53.73,-36.66],[54.4,-36.21],[54.85,-35.73],[55.41,-34.62],[55.6,-33.36],[55.58,27.65],[55.44,28.35],[47.0,37.06],[46.42,37.27],[45.06,37.33],[-45.72,37.33],[-46.42,37.27],[-47.0,37.06],[-55.24,28.72],[-55.5,28.11]]],[46,[[42.72,36.92],[-42.72,36.92],[-43.33,36.72],[-55.14,24.79],[-55.37,24.06],[-55.33,-33.0],[-55.19,-33.66],[-54.93,-34.28],[-54.56,-34.81],[-54.08,-35.21],[53.86,-35.29],[54.47,-34.91],[54.93,-34.28],[55.33,-33.04],[55.37,24.06],[55.23,24.66],[43.33,36.72]]],[44,[[-55.06,21.77],[-55.06,-28.2],[-54.8,-28.74],[54.61,-28.79],[55.05,-28.32],[55.06,21.77],[41.05,36.22],[-40.6,36.37],[-54.89,22.23]]],[42.5,[[39.8,35.96],[-39.8,35.96],[-54.68,21.14],[-54.83,-26.94],[-54.56,-27.48],[54.37,-27.53],[54.82,-27.06],[54.83,20.75],[40.16,35.81]]],[41.7,[[-54.27,-26.79],[54.27,-26.79],[54.57,-26.2],[54.71,-23.92],[54.71,20.38],[39.87,35.6],[38.84,35.74],[-39.52,35.74],[-54.56,20.76],[-54.71,15.22],[-54.67,-25.18],[-54.48,-26.64]]],[39.5,[[50.8,-13.82],[53.98,-11.29],[54.23,-10.55],[54.37,-8.26],[54.37,19.9],[39.64,34.98],[29.5,35.13],[-39.29,35.13],[-54.22,20.25],[-54.33,-9.53],[-54.17,-10.86],[-50.8,-13.82]]],[38,[[50.57,-3.15],[53.75,-0.62],[54.0,0.12],[54.13,2.41],[54.13,19.73],[39.65,34.57],[29.14,34.72],[-39.3,34.72],[-53.99,20.08],[-54.04,0.49],[-53.95,-0.15],[-50.57,-3.15]]],[37,[[50.42,3.96],[53.6,6.49],[53.84,7.24],[53.98,9.53],[53.98,19.62],[39.65,34.29],[30.66,34.44],[-39.3,34.44],[-53.84,19.97],[-53.89,7.64],[-53.81,7.04],[-50.42,3.96]]],[36.3,[[39.31,34.25],[-39.31,34.25],[-53.73,19.89],[-53.83,13.23],[-53.65,11.83],[-50.31,8.94],[50.31,8.94],[53.49,11.48],[53.73,12.22],[53.87,14.47],[53.87,19.54],[39.66,34.1]]],[35.6,[[50.2,13.93],[53.38,16.46],[53.62,17.2],[53.76,19.46],[39.66,33.91],[34.27,34.06],[-39.31,34.06],[-53.62,19.81],[-53.76,19.16],[-53.59,17.0],[-50.2,13.93]]],[35,[[-39.32,33.89],[-51.09,22.09],[-51.9,21.0],[-49.69,18.19],[49.6,18.19],[51.97,20.73],[51.7,21.32],[49.57,23.74],[39.67,33.74],[35.82,33.89]]],[34.3,[[39.32,33.7],[-39.32,33.7],[-46.01,27.02],[-46.8,25.97],[-43.42,25.69],[46.8,25.69],[46.58,26.3],[44.32,28.85],[39.67,33.55]]],[33.6,[[-41.74,30.69],[41.69,30.67],[41.47,31.29],[39.77,33.25],[-39.33,33.5],[-40.08,32.92],[-41.12,31.74],[-41.59,31.1]]]];
// rear of Elgato's stand at several heights above its bottom, right half [z, points]
back = [[4,[[41.16,77.63],[37.19,84.96],[34.69,86.85],[30.42,87.69]]],[10,[[46.35,74.89],[42.0,80.31],[37.38,85.12],[30.49,89.76],[25.49,91.06]]],[14,[[47.08,74.54],[38.88,83.19],[29.07,90.71]]],[20,[[48.6,72.3],[41.12,80.31],[31.97,87.23]]],[30,[[50.85,69.12],[44.8,75.55],[37.67,81.01],[32.71,81.29]]],[42,[[53.85,64.74],[49.25,69.81],[43.8,73.81],[40.5,74.14]]],[54,[[58.53,52.59],[56.82,60.37],[56.04,61.67],[53.52,64.21],[49.54,66.73],[26.65,66.99]]],[64,[[57.56,48.29],[58.74,48.67],[58.32,55.74],[56.42,59.33],[54.34,60.76],[51.82,61.0]]]];
deck_tilt = 49.68;
module on_deck() translate([0, 11.6, deck_z]) rotate([deck_tilt, 0, 0]) translate([0, 39.8, -42.5]) children();

margin = 4;
plat_w = stand_w + 2*(margin + clear);
plat_d0 = stand_d + 2*(margin + clear);   // V2's depth
plat_d = depth;
plat_grow = 2.1 + clear + 0.6;
stand_y0 = margin + clear + 0.7;
side_a = [58.41, 4.87];              // the two points of the widest stand outline that the straight side touches
side_b = [41.82, 70.04];
side_ang = atan((side_a[0] - side_b[0])/(side_b[1] - side_a[1]));
function side_x(y) = side_a[0] - (y - stand_y0 - side_a[1])*tan(side_ang) + plat_grow/cos(side_ang);
stretch_y = 54;                      // everything behind this is stretched to the new depth
stretch = (depth - stretch_y)/(plat_d0 - stretch_y);
function sy(y) = y > stretch_y ? stretch_y + (y - stretch_y)*stretch : y;
module plat0() intersection() {
  translate([0, stand_y0]) hull() offset(plat_grow) for (m = [0, 1]) mirror([m, 0]) polygon(foot_half);
  translate([-100, 0]) square([200, plat_d0]);
}
module plat_outline() {
  intersection() { plat0(); translate([-100, -1]) square([200, stretch_y + 1.01]); }
  translate([0, stretch_y]) scale([1, stretch]) translate([0, -stretch_y]) intersection() { plat0(); translate([-100, stretch_y]) square([200, 100]); }
}
seat_r = mute_d/2 + clear;
seat_y = -(seat_gap + seat_r);
chan_top = slab_h - seat_depth + mute_plug_z + plug_h + 0.5;   // roof of the space around the MuteMe's plug
cable_z = chan_top - 0.5 - plug_h/2;                          // the cable leaves the plug at this height

// ---- foot registrations ----
top_leg_y = 75 + deck_forward;                 // the wedge's front stays at y = 0, so the feet move back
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
  translate([-shoulder_gap, -shoulder_w/2, -eps]) cube([4, shoulder_w, arm_t + roof_gap]);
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
  { $n = 3; translate([0, plat_d + 0.3, 0]) rotate(90) children(); }
}
// 45 deg ridge along the wall, x = 0 at the wall
module clip_bump_shape(d, w) translate([0, w/2, clip_z]) rotate([90, 0, 0]) linear_extrude(w) polygon([[-0.6, -d - 0.6], [d, 0], [-0.6, d + 0.6]]);

// ---- front: MuteMe seat, plug cover, neck and port panel ----
seat_back = seat_y + seat_r;
neck_y0 = seat_back + 2;       // the shoulders end here, clear of the front Arm joints
wide = seat_r + seat_wall;
flare = 58.85;
function neck_half(y) = y <= neck_y0 ? wide
  : y < neck_y0 + neck_from ? neck_w/2 + (wide - neck_w/2)*(1 + cos(180*(y - neck_y0)/neck_from))/2
  : y < 2 - neck_to ? neck_w/2
  : y < 2 ? neck_w/2 + (flare - neck_w/2)*(1 - sqrt(max(0, 1 - pow((y - 2 + neck_to)/neck_to, 2)))) : flare;
panel_y = -1.5;                // front of the port panel
panel_top = deck_z + 5.5;
function smax(a, b, k) = let (h = max(0, k - abs(a - b))/k) max(a, b) + h*h*k/4;
neck_h = chan_top + neck_roof;
neck_low = min(neck_h, hub_z - (hub_h/2 - hub_lip)*cos(hub_tilt) - 1.2); // at the ports: stays clear of the plugs
// height along the middle: up from the MuteMe's sides across the whole width, as in V2, a slight fall to just under the ports, then
// up the panel, which leans with the hub
function neck_top(y) = let (a = seat_y, b = neck_y0 + 2, t = min(1, max(0, (y - a)/(b - a)))) slab_h + (neck_h - slab_h)*(1 - cos(180*t))/2
  - (neck_h - neck_low)*(1 - cos(180*min(1, max(0, (y - b)/(-12 - b)))))/2;
function front_top(y) = min(panel_top, smax(neck_top(y), hub_z + (y - panel_y)/tan(hub_tilt), 4));
module front_body() {
  intersection() {
    linear_extrude(panel_top) {
      ys = concat([seat_y], [for (y = [neck_y0:1:2]) y], [2, 4]);
      polygon(concat([for (y = ys) [neck_half(y), y]], [for (i = [len(ys) - 1:-1:0]) [-neck_half(ys[i]), ys[i]]]));
    }
    rotate([90, 0, 90]) translate([0, 0, -100]) linear_extrude(200)
      polygon(concat([[seat_y, 0]], [for (y = [seat_y:1:-12]) [y, front_top(y)]], [for (y = [-11.5:0.25:4]) [y, front_top(y)]], [[4, 0]]));
  }
  linear_extrude(slab_h) intersection() {
    translate([0, seat_y]) scale([1, (seat_r + front_wall)/wide]) circle(r = wide);
    translate([-100, seat_y - 100]) square([200, 100.01]);
  }
}
// The MuteMe's cable, open to the desk: slide the plug in from below, then press the cable up past the nubs.
groove_z = 9;                  // roof of the channel where it reaches the room under the hub
module cable_groove() {
  difference() {
    rotate([90, 0, 90]) translate([0, 0, -groove_w/2]) linear_extrude(groove_w)
      polygon([[seat_back, -1], [seat_back, chan_top], [-34, chan_top], [-8, groove_z], [room_wall + 1, groove_z], [room_wall + 1, -1]]);
    for (y = [-38, -26, -14], m = [0, 1]) mirror([m, 0, 0]) translate([0, y + 3, 0]) rotate([90, 0, 0]) linear_extrude(6)
      polygon([[groove_w/2 + 1, 0], [groove_w/2, 0.2], [clip_gap/2, 1.2], [clip_gap/2, 1.8], [groove_w/2, 2.8], [groove_w/2 + 1, 2.8]]);
  }
  translate([-plug_room_w/2, seat_back - 4, -1]) cube([plug_room_w, plug_room_l + 4, chan_top + 1]);
}

// ---- the wedge ----
plane_z = plate_z[0];          // the faceplate rests on the wedge's rim here
module back_slices(w) for (s = back) translate([0, 0, deck_z + s[0]]) linear_extrude(eps) offset(delta = -w)
  hull() for (m = [0, 1]) mirror([m, 0]) polygon([for (p = s[1]) [p[0], sy(p[1])]]);
module wedge() hull() {
  linear_extrude(deck_z) plat_outline();
  on_deck() translate([0, 0, plane_z - eps]) linear_extrude(eps) polygon(plate);
  back_slices(0);
}
block_z = arm_t + roof_gap + 3; // the blocks around the back Arm joints end here
module cavity() {
  translate([0, 0, -1]) linear_extrude(deck_z + 1) room_plan();
  hull() {
    translate([0, 0, block_z]) linear_extrude(deck_z - block_z) offset(-room_wall) plat_outline();
    on_deck() translate([0, 0, plane_z + 0.3]) linear_extrude(eps) offset(delta = -wedge_wall) polygon(plate);
    back_slices(wedge_wall);
  }
}
// the Stream Deck's body, grown by c. Only the top 3 mm grips; below that the cradle is 0.5 mm looser.
module deck_body(c = 0, cradle = false) on_deck() {
  for (i = [0:len(body) - 2]) hull() for (k = [i, i + 1]) translate([0, 0, body[k][0]]) linear_extrude(eps) offset(delta = cradle && body[k][0] < 53 ? c + 0.5 : c) polygon(body[k][1]);
  translate([0, 0, body[0][0] - eps]) linear_extrude(1) offset(delta = c) polygon(body[0][1]);
}
module at_hub() translate([hub_x, panel_y, hub_z]) rotate([-hub_tilt, 0, 0]) translate([0, 1.6, 0]) children();   // middle of the hub's port face
module hub_bay() at_hub() {
  c = hub_clear;
  translate([-hub_l/2 - c, 0, -hub_h/2 - 0.1]) cube([hub_l + 2*c, hub_w + 8, hub_h + 0.7]);   // extra height, to tip the hub in
  // one wide window, so it does not matter exactly where the ports are
  rotate([90, 0, 0]) translate([0, 0, -1]) linear_extrude(20) offset(1.5) square([hub_l - 2*hub_lip - 3, hub_h - 2*hub_lip - 3], center = true);
}
module room_plan(grow = 0) difference() {
  offset(-room_wall + grow) plat_outline();
  // solid around the back Arm joints and in the corners in front of them
  for (m = [-1, 1]) scale([m, 1]) translate([top_joint[0], top_joint[1]]) rotate(top_joint[2])
    offset(delta = -grow) translate([-joint_l - 3.5, -joint_head/2 - 28.5]) square([joint_l + 10, joint_head + 32]);
}
// clips: [x, y, direction the wall faces] of the inside of the wall, right half. The front edge has two tongues instead.
clips = [[side_x(50) - room_wall/cos(side_ang), 50, side_ang], [21, plat_d - room_wall, 90]];
module at_clips() for (m = [-1, 1], c = clips) scale([m, 1, 1]) translate([c[0], c[1], 0]) rotate(c[2]) children();
ledge = 2.2;       // step the panel rests on
tongue_x = [-17, 17];
module dock_body() difference() {
  union() { front_body(); wedge(); }
  translate([0, seat_y, slab_h - seat_depth]) cylinder(r = seat_r, h = 40);
  cable_groove();
  cavity();
  deck_body(deck_clear, true);
  hub_bay();
  // bottom panel
  translate([0, 0, -1]) linear_extrude(bottom_t + 0.2 + 1) room_plan(ledge);
  for (x = tongue_x) translate([x - 6.4, room_wall - ledge - 2.9, 1]) cube([12.8, 4, 2.6]);
  at_clips() clip_bump_shape(clip_bump - clip_play + 0.25, clip_w + 1.5);
  for (m = [0, 1]) mirror([m, 0, 0]) mouth(kb_exit, kb_turn);
  mouth([0, plat_d + 0.3], 90, 3);
  at_exits() block($n, -12, 20);
  // notches for a screwdriver, to take the panel off
  for (m = [0, 1]) mirror([m, 0, 0]) translate([side_x(66) - 12, 66, -1]) cube([30, 9, 5]);
}

// ---- bottom panel, with the hub's holders; the Neuron lies loose behind the hub ----
module neuron_outline() polygon([[-neuron_w/2, neuron_l/2], [neuron_w/2, neuron_l/2], [neuron_w/2, -0.5], [8, -10], [8, -neuron_l/2], [-neuron_w/2, -neuron_l/2]]);
module end_port() translate([-0.7, -neuron_l/2, 0]) rotate(-90) children();   // +x points out of the port
module side_port() translate([8.8, -5, 0]) rotate(-15.5) children();
is_wired = neuron_kind == "wired";
n_pos = is_wired ? wired_pos : neuron_pos; n_turn = is_wired ? wired_turn : neuron_turn; n_tilt = is_wired ? wired_tilt : neuron_tilt;
module nf() translate(n_pos + [0, 0, bottom_t]) rotate([-n_tilt, 0, 0]) rotate(n_turn) children();
// the wired Neuron: computer port at +y, the two keyboard ports on the slanted faces at -y
module wired_port(k) translate([k*8, wired_l/2 - 31.2, wired_t/2]) rotate(-90 + k*wired_ang) children();
module wired_neuron() {
  h = [[1.5, 32.2], [1.5, 34.2], [15.28, 28.2], [15.28, 27.4], [13.6, 23], [11.3, 18], [9.6, 13], [8.6, 9], [8.2, 4], [8.2, 0]];
  color("#333") translate([0, wired_l/2, 0]) scale([1, -1, 1]) linear_extrude(wired_t) difference() {
    polygon(concat([for (p = h) p], [for (i = [len(h) - 1:-1:0]) [-h[i][0], h[i][1]]]));
    translate([0, 34.2]) circle(1.5, $fn = 24); }
  color("#555") { translate([-adapter_w/2, wired_l/2, 0]) cube([adapter_w, adapter_out, adapter_h]);
    translate([-adapter_w/2, wired_l/2 - 8, wired_t + 0.3]) cube([adapter_w, 8 + eps, adapter_h - wired_t - 0.3]); }
  color("#1d9e75") translate([-kb_plug_w/2, wired_l/2 - 27, 11.2]) cube([kb_plug_w, 19, 7]);
  color("#7f77dd") for (k = [-1, 1]) wired_port(k) translate([0, -kb_plug_w/2, -kb_plug_t/2]) cube([kb_plug_l, kb_plug_w, kb_plug_t]);
}
// a point on the hub, in the Dock: x from its middle, y back from the port panel, z up from its middle
function hub_at(p) = [hub_x + p[0], panel_y + p[1]*cos(hub_tilt) + p[2]*sin(hub_tilt), hub_z - p[1]*sin(hub_tilt) + p[2]*cos(hub_tilt)];
hub_rib = 7;       // a rib under the front right
module hub_rests() {
  fl = bottom_t - eps;
  difference() {
    union() {
      // a rib under the back and one under the front right; the MuteMe's cable passes between them
      translate([hub_x - 24, 25, fl]) cube([48, 3, 20]);
      translate([hub_x + 12, hub_rib, fl]) cube([16, 3, 25]);
      for (x = [12, 25.6]) translate([hub_x + x, hub_rib - 2, fl]) cube([2.4, 8, 25]);
      // stops behind the hub's back corners, against the push of a plug
      for (x = [-hub_l/2 + 0.5, hub_l/2 - 7.5]) translate([hub_x + x, hub_at([0, hub_w - 2, 0])[1], fl]) cube([7, 11, 7.5]);
      // sides
      for (m = [-1, 1]) translate([hub_x + m*(hub_l/2 + 1.3) - 1, 29, fl]) cube([2, 8, 7.5]);
    }
    // room for the hub itself, and everything above it
    at_hub() translate([-hub_l/2 - 0.3, -20, -hub_h/2]) cube([hub_l + 0.6, hub_w + 20.35, 60]);
  }
}
module bottom() {
  linear_extrude(bottom_t) offset(-bottom_clear) room_plan(ledge);
  for (x = tongue_x) translate([x - 6, room_wall - ledge - 2.4, 1.3]) cube([12, 6, bottom_t - 1.3]);
  difference() {
    intersection() { at_exits() block($n, -7, 15, 0.2); linear_extrude(20) plat_outline(); }
    for (m = [0, 1]) mirror([m, 0, 0]) mouth(kb_exit, kb_turn, full = true);
    mouth([0, plat_d + 0.3], 90, 3, full = true);
  }
  at_clips() translate([-clip_play, 0, 0]) {
    translate([-clip_t, -clip_w/2, bottom_t - eps]) cube([clip_t, clip_w, clip_z + 2 - bottom_t]);
    clip_bump_shape(clip_bump, clip_w);
    // stiffer root
    translate([-clip_t + eps, clip_w/2, bottom_t - eps]) rotate([90, 0, 0]) linear_extrude(clip_w) polygon([[0, 0], [-1.2, 0], [0, 1.2]]);
  }
  hub_rests();
}

// ---- devices ----
module neuron() {
  zm = adapter_below + neuron_t/2;
  if (is_wired) nf() wired_neuron();
  else nf() {
    color("#333") translate([0, 0, adapter_below]) linear_extrude(neuron_t) neuron_outline();
    color("#555") { translate([-adapter_w/2, neuron_l/2, 0]) cube([adapter_w, adapter_out, adapter_h]);
      translate([-adapter_w/2, neuron_l/2 - 8, adapter_below + neuron_t + 0.5]) cube([adapter_w, 8 + eps, adapter_h - adapter_below - neuron_t - 0.5]); }
    color("#1d9e75") translate([-kb_plug_w/2, -4, 11.2]) cube([kb_plug_w, neuron_l/2 - 4, 7]);
    color("#7f77dd") { end_port() translate([0, -kb_plug_w/2, zm - kb_plug_t/2]) cube([kb_plug_l, kb_plug_w, kb_plug_t]);
      side_port() translate([0, -kb_plug_w/2, zm - kb_plug_t/2]) cube([kb_plug_l, kb_plug_w, kb_plug_t]); }
  }
}
// USB sockets are GUESSES from the photo: C, A, C in front and one A on the left end
module hub() at_hub() {
  color("#555") difference() { translate([-hub_l/2, 0, -hub_h/2]) cube([hub_l, hub_w, hub_h]);
    for (p = [[-20, 9, 3.2], [0, 13.2, 5.6], [20, 9, 3.2]]) translate([p[0] - p[1]/2, -1, -p[2]/2]) cube([p[1], 7, p[2]]);
    translate([-hub_l/2 - 1, hub_w/2 - 6.6, -2.8]) cube([7, 13.2, 5.6]); }
}
module deck() {
  color("#222") on_deck() { translate([0, 0, plate_z[0]]) linear_extrude(plate_z[1] - plate_z[0]) polygon(plate);
    for (c = [-2:2], r = [0:2]) translate([c*20, -24 + r*21, plate_z[1]]) linear_extrude(1.6) offset(3) square(11, center = true); }
  color("#222") deck_body(0);
}
module mute() translate([0, seat_y, slab_h - seat_depth]) {
  color("#eee") cylinder(d = mute_d, h = mute_h - 6);
  color("#f39") translate([0, 0, 6]) cylinder(d = mute_d + 0.6, h = 4);
  color("#ddd") translate([0, 0, mute_h - 6]) cylinder(d1 = mute_d, d2 = mute_d - 10, h = 6);
}
module wire(p, d) for (i = [0:len(p) - 2]) hull() for (q = [p[i], p[i + 1]]) translate(q) sphere(d = d, $fn = 16);
function nf_at(p) = let (a = [p[0]*cos(n_turn) - p[1]*sin(n_turn), p[0]*sin(n_turn) + p[1]*cos(n_turn), p[2]])
  n_pos + [a[0], a[1]*cos(n_tilt) + a[2]*sin(n_tilt), bottom_t - a[1]*sin(n_tilt) + a[2]*cos(n_tilt)];
// the hub's cable: out of its right end, back along the side wall, then to the middle opening
module hub_cable() let (back_y = plat_d + 0.3, x = hub_l/2, y = 1.6 + hub_cable_y) color("#e08030") {
  at_hub() translate([x, hub_cable_y - 4, -3.5]) cube([9, 8, 7]);
  wire([hub_at([x + 8, y, 0]), hub_at([x + 11.5, y + 1.5, 0]), hub_at([x + 14, y + 5, 2]), [hub_x + x + 14, 32, 16], [hub_x + x + 12, 46, 20], [hub_x + x + 8, 60, 22], [hub_x + x - 2, 74, 20], [hub_x + x - 14, 86, 14.5], [exit_d + 1, 94, exit_z + 0.5], [exit_d, back_y + 2, exit_z], [exit_d, back_y + 28, 2.6]], 4.6);
}
module cables() {
  back_y = plat_d + 0.3;
  // MuteMe: its plug, the neck, under the hub, and a right-angle plug in the hub's left end
  color("#e0b020") {
    translate([-6, seat_y + mute_d/2, cable_z - plug_h/2]) cube([12, plug_out, plug_h]);
    wire(concat([[0, -70.5, cable_z], [0, -36, cable_z], [0, -24, 9], [0, -8, 5.5], [0, 6, 4.6], [-2, 11, 4.8], [-7, 15, 5], [-14, 16, 5], [-24, 12.5, 5], [-34, 9, 5.5], [-40, 9, 8], [-41, 14, 10]], [hub_at([-41, 21.4, 0])]), 4);
    at_hub() translate([-hub_l/2 - 15, hub_w/2 - 6, -3.5]) cube([15, 12, 7]);
  }
  hub_cable();
  if (is_wired) color("#1d9e75") wire([nf_at([0, wired_l/2 - 27, 14.7]), nf_at([0, wired_l/2 - 36, 14.7]), [-3, 84, 19], [-5, 90, 11], [-exit_d, 94, exit_z + 1], [-exit_d, back_y + 2, exit_z], [-exit_d, back_y + 28, 2.6]], 4.6);
  else color("#1d9e75") wire([nf_at([0, -4, 14.7]), nf_at([0, -14, 14.7]), [-3.5, 77, 20], [-5.2, 86, 13], [-exit_d, 93, exit_z + 1], [-exit_d, back_y + 2, exit_z], [-exit_d, back_y + 28, 2.6]], 4.6);
  color("#b0457a") { on_deck() translate([-29, 8.8, 38.4]) cube([33.5, 12, 9]);
    on_deck() wire([[1, 20, 43], [1, 31, 43]], 4);
    wire([on_deck_at([1, 31, 43]), [1, 66, deck_z + 47], [1, 75, deck_z + 40], [1, 88, 34], [1, 93, 24], [0, 93, 12], [0, 94, exit_z], [0, back_y + 2, exit_z], [0, back_y + 28, 2.6]], 4); }
  color("#7f77dd") { w = [8 + kb_plug_l*sin(wired_ang), wired_l/2 - 31.2 - kb_plug_l*cos(wired_ang), wired_t/2];
    e = is_wired ? nf_at([-w[0], w[1], w[2]]) : nf_at([-0.7, -neuron_l/2 - kb_plug_l, 4.95]);
    s = is_wired ? nf_at(w) : nf_at([8.8 + kb_plug_l*cos(15.5), -5 - kb_plug_l*sin(15.5), 4.95]);
    for (q = [e, s]) let (m = q[0] < 0 ? -1 : 1) wire([q, [m*(kb_exit[0] - 6.5), kb_exit[1] - 7.8, exit_z + 0.3], [m*kb_exit[0], kb_exit[1], exit_z], [m*(kb_exit[0] + 14), kb_exit[1] + 16, 3]], 5.2); }
}
function on_deck_at(p) = let (y = p[1] + 39.8, z = p[2] - 42.5) [p[0], 11.6 + y*cos(deck_tilt) - z*sin(deck_tilt), deck_z + y*sin(deck_tilt) + z*cos(deck_tilt)];

// ---- test pieces ----
// just the rim that grips the Stream Deck, laid flat, grip up
// rings to try, told apart by the number of notches at the Stream Deck's top edge: gap 0.1, 0.2, 0.3, 0.0 or -0.1 mm.
// Tested in print: 0.1 (ring 1) fits well.
// The gripping edge prints on top, so the first layers' squish does not make it feel tight
ring_gap = [deck_clear, 0.1, 0.2, 0.3, 0, -0.1][test_ring];
module test_cradle() difference() { cradle_ring();
  if (test_ring > 0) for (i = [1:test_ring]) translate([(i - (test_ring + 1)/2)*7, 0, 0]) ring_notch(); }
module cradle_ring() translate([0, 0, 7 - plane_z]) intersection() {
  translate([0, -39.8, 42.5]) rotate([-deck_tilt, 0, 0]) translate([0, -11.6, -deck_z]) children_rim();
  translate([-100, -200, plane_z - 7]) cube([200, 400, 7]);
}
module ring_notch() translate([0, 41.9, -1]) cylinder(d = 2.4, h = 20, $fn = 20);
module children_rim() difference() { wedge(); cavity(); deck_body(ring_gap, true); }
// the front of the Dock and of the bottom, with the port window, the hub's supports, the tongues and the side clips
module hub_slice() translate([-80, -7, -1]) cube([160, 65, 32]);
module test_hub_front() intersection() { dock(); hub_slice(); }
module test_hub_base() intersection() { bottom(); hub_slice(); }
// the back edge of both: the cable openings and the back clips
module back_slice() translate([-80, 84, -1]) cube([160, 30, 20]);
module test_back() intersection() { dock(); back_slice(); }
module test_back_base() intersection() { bottom(); back_slice(); }
// the space for the MuteMe's plug and the grips for its cable, with a strip of the seat's floor to set the height
module test_plug() intersection() { dock(); translate([-12.5, seat_back - 9, -1]) cube([25, 80, 40]); }
module test_ports() intersection() { dock(); translate([-45, -16, 15]) cube([90, 60, 17]); }
module test_snap() {
  c = clips[0];
  module zone(h) translate([c[0], c[1], 0]) rotate(c[2]) translate([-12, -11, -1]) cube([30, 22, h + 1]);
  intersection() { dock(); zone(17); }
  translate([22, 0, 0]) intersection() { bottom(); zone(17); }
}
module print_dock() rotate(45) translate([0, 28, 0]) dock();

if (part == "dock") dock();
else if (part == "print_dock") print_dock();
else if (part == "arms") arms();
else if (part == "print_arms") print_arms();
else if (part == "bottom") bottom();
else if (part == "test_cradle") test_cradle();
else if (part == "test_ports") test_ports();
else if (part == "test_hub_front") test_hub_front();
else if (part == "test_hub_base") test_hub_base();
else if (part == "test_back") test_back();
else if (part == "test_back_base") test_back_base();
else if (part == "test_plug") test_plug();
else if (part == "test_snap") test_snap();
else if (part == "deck") deck();
else if (part == "hub") hub();
else if (part == "neuron") neuron();
else if (part == "hub_cable") hub_cable();
else if (part == "mute") mute();
else if (part == "cables") cables();
else if (part == "legs") legs();
else if (part == "halves") halves();
else if (part == "preview") { color("#8fb3d9") bridge(); deck(); mute(); hub(); neuron(); cables(); color("#6d93bd") bottom(); legs(); }
else if (part == "section") {
  color("#8fb3d9") difference() { dock(); translate([0, -200, -1]) cube([200, 500, 200]); }
  hub(); neuron(); cables(); mute(); color("#6d93bd") bottom();
  difference() { deck(); translate([0, -200, -1]) cube([200, 500, 200]); }
}
