// Gagguino Lite - magnetic base plate for the Arduino Uno R3 shield stack.
//
// The plate sits only under the Uno: same outline as the board, nothing rises past
// the PCB, so the shield stack, USB plug and MAX6675 stay unobstructed.
//
// Coordinates (mm) are taken from Arduino's official UNO-TH_Rev3e.brd: origin at the
// lower-left board corner, USB/barrel jacks on the left, viewed from the component side.
// The machine-side face of the plate is z = 0; the Uno rests on z = plate_t.
//
// Print machine-side face down, 0.2 mm layers, PETG or ASA (PLA softens on a warm panel).
// Magnets: pause before the first layer above magnet_cap_z (see the echo in the console),
// drop the magnets in, resume. The next layers seal them in.

/* [Plate] */
floor_t      = 0.6;   // solid skin facing the machine, under pockets and magnets
top_skin     = 0.4;   // plastic sealed over the magnets
edge_chamfer = 0.6;   // shadow-line chamfer on the machine-side edge
layer_h      = 0.2;   // chamfer is stepped in whole layers so it prints exactly

/* [Magnets] */
magnet_d       = 10;   // 10 x 2 mm N52 discs
magnet_h       = 2;
magnet_clear_d = 0.1;  // pocket oversize; snug so a steel nozzle can't lift the magnets
magnet_clear_h = 0.2;

/* [Solder-joint relief] */
pocket_margin = 0.8;   // clearance around each through-hole pad
min_wall      = 0.8;   // thinnest wall allowed between a pocket and the plate edge

/* [Screws] */
screw_pilot_d = 2.2;   // M2.5 x 4 mm screws cut their own thread; longer ones poke through
screw_wall    = 1.2;   // solid ring kept around each pilot hole

plate_t      = floor_t + magnet_h + magnet_clear_h + top_skin;
magnet_cap_z = floor_t + magnet_h + magnet_clear_h;

// Magnet centres. Checked against the relief pockets and plate edge for 10 mm magnets
// with >= 1 mm of solid wall around each; re-check if you change magnet_d.
magnet_pos = [[8, 24], [22, 8], [30, 42], [43, 28.5], [58, 40]];

// Uno mounting holes used. The fourth hole (15.24, 50.8) is skipped: the header and
// ICSP bodies leave only ~2 mm around it, too tight for a screw head.
// The hole at (13.97, 2.54) has 2.4 mm around it: use a 4.5 mm-head socket cap screw there.
screw_pos = [[13.97, 2.54], [66.04, 7.62], [66.04, 35.56]];

// ---- Board data (generated from UNO-TH_Rev3e.brd) ----

uno_outline = [
    [66.04, 1], [66.04, 2.54], [68.58, 5.08], [68.58, 37.846], [66.04, 40.386], [66.04, 51.816],
    [64.516, 53.34], [1, 53.34], [0, 52.34], [0, 1], [1, 0], [65.04, 0]
];

// [part, pad radius, distance from nearest pad centre to board edge, [pad centres]]
th_groups = [
    ["ZU4 ATmega DIP", 0.725, 5.715, [[62.865, 20.193], [60.325, 20.193], [57.785, 20.193], [55.245, 20.193], [52.705, 20.193], [50.165, 20.193], [47.625, 20.193], [45.085, 20.193], [42.545, 20.193], [40.005, 20.193], [37.465, 20.193], [34.925, 20.193], [32.385, 20.193], [29.845, 20.193], [29.845, 12.573], [32.385, 12.573], [34.925, 12.573], [37.465, 12.573], [40.005, 12.573], [42.545, 12.573], [45.085, 12.573], [47.625, 12.573], [50.165, 12.573], [52.705, 12.573], [55.245, 12.573], [57.785, 12.573], [60.325, 12.573], [62.865, 12.573]]],
    ["ICSP", 0.775, 2.413, [[63.627, 30.48], [66.167, 30.48], [63.627, 27.94], [66.167, 27.94], [63.627, 25.4], [66.167, 25.4]]],
    ["IOL header", 0.725, 2.514, [[63.5, 50.8], [60.96, 50.8], [58.42, 50.8], [55.88, 50.8], [53.34, 50.8], [50.8, 50.8], [48.26, 50.8], [45.72, 50.8]]],
    ["IOH header", 0.725, 2.540, [[41.656, 50.8], [39.116, 50.8], [36.576, 50.8], [34.036, 50.8], [31.496, 50.8], [28.956, 50.8], [26.416, 50.8], [23.876, 50.8], [21.336, 50.8], [18.796, 50.8]]],
    ["AD header", 0.725, 2.540, [[50.8, 2.54], [53.34, 2.54], [55.88, 2.54], [58.42, 2.54], [60.96, 2.54], [63.5, 2.54]]],
    ["X1 barrel jack", 2.000, 3.302, [[8.687, 3.302], [11.684, 8.306], [5.69, 8.306], [9.449, 3.302], [7.925, 3.302], [5.69, 7.544], [5.69, 9.068], [11.684, 7.544], [11.684, 9.068]]],
    ["X2 USB-B", 1.400, 3.810, [[8.52, 36.85], [8.52, 39.35], [6.52, 39.35], [6.52, 36.85], [3.81, 44.1], [3.81, 32.1]]],
    ["ICSP1", 0.775, 5.842, [[20.828, 47.498], [20.828, 44.958], [18.288, 47.498], [18.288, 44.958], [15.748, 47.498], [15.748, 44.958]]],
    ["JP2", 0.838, 10.922, [[20.828, 39.878], [18.288, 39.878], [20.828, 42.418], [18.288, 42.418]]],
    ["POWER header", 0.725, 2.540, [[27.94, 2.54], [30.48, 2.54], [33.02, 2.54], [35.56, 2.54], [38.1, 2.54], [40.64, 2.54], [43.18, 2.54], [45.72, 2.54]]],
    ["Y1 crystal", 0.838, 16.383, [[21.463, 26.162], [16.383, 26.162]]],
    ["GROUND jumper (bottom)", 0.600, 10.668, [[12.192, 40.64], [10.668, 40.64]]]
];

// ---- Model ----

module outline2d() offset(r = 1) offset(delta = -1) polygon(uno_outline);

module body() {
    n = round(edge_chamfer / layer_h);
    if (n > 0)
        for (i = [0 : n - 1])
            translate([0, 0, i * layer_h])
                linear_extrude(layer_h)
                    offset(delta = -(edge_chamfer - i * layer_h)) outline2d();
    translate([0, 0, n * layer_h]) linear_extrude(plate_t - n * layer_h) outline2d();
}

module relief_pockets()
    translate([0, 0, floor_t])
        linear_extrude(plate_t)
            difference() {
                union()
                    for (g = th_groups)
                        hull() for (p = g[3]) translate(p) circle(r = min(g[1] + pocket_margin, g[2] - min_wall), $fn = 32);
                for (s = screw_pos) translate(s) circle(r = screw_pilot_d / 2 + screw_wall, $fn = 32);
            }

module magnet_pockets()
    for (m = magnet_pos)
        translate([m[0], m[1], floor_t])
            cylinder(d = magnet_d + magnet_clear_d, h = magnet_h + magnet_clear_h, $fn = 64);

module screw_pilots()
    for (s = screw_pos)
        translate([s[0], s[1], floor_t]) cylinder(d = screw_pilot_d, h = plate_t, $fn = 24);

difference() {
    body();
    relief_pockets();
    magnet_pockets();
    screw_pilots();
}

echo(str("Plate ", plate_t, " mm thick. Insert magnets: pause before the first layer above z = ", magnet_cap_z, " mm."));
