// Candle adapter for a German Christmas spinner (pyramid): holds a thin
// Hanukkah candle (~5/16" at the base, tapering up) in the spinner's larger,
// flared candle cup.
//
//  - Plug: a cone, narrow at the bottom, that wedges into the spinner's cup.
//    Because the cup flares outward going up, a cone seats wherever its
//    diameter matches the cup, so one plug covers a range of cup sizes.
//  - Collar: rests on the cup's rim and catches drips.
//  - Bore: tapers narrower going down, with small crush ribs that bite into
//    the wax, so the candle's base wedges in snugly.
//
// Axes: Z is the candle axis. z = 0 is the bottom tip of the plug.
// Print collar DOWN (the exported STL is already flipped), no supports.
// The bore ends in a 90° cone so its top prints without a bridge.

$fn = 96;
in = 25.4;

/* ---------- spinner cup (GUESSED: measure yours) ---------- */
plug_d_bot = 10.0;     // plug diameter at its tip
plug_d_top = 14.0;     // plug diameter just under the collar
plug_h     = 14.0;     // plug length. The cup's top diameter should fall
                       // between plug_d_bot and plug_d_top.

/* ---------- collar ---------- */
collar_d   = 15.5;     // just past the plug top; set to 0 for no rim
collar_t   = 2.0;

/* ---------- candle bore ---------- */
candle_d   = 5/16 * in;   // 7.94, base of the Hanukkah candle
bore_d_top = 9.6;      // at the collar face
bore_d_bot = 8.6;      // at the bottom of the bore
bore_dep   = 10.0;     // how deep the candle sits
rib_n      = 4;
rib_h      = 0.30;     // how far each rib stands in from the bore wall.
                       // Raise it if the candle is loose; lower it if the
                       // candle won't go in.
rib_w      = 1.2;
entry_ch   = 0.8;      // chamfer at the mouth of the bore

top_z = plug_h + collar_t;

module body() {
    cylinder(d1 = plug_d_bot, d2 = plug_d_top, h = plug_h);
    translate([0, 0, plug_h]) cylinder(d = max(collar_d, plug_d_top), h = collar_t);
}

module bore() {
    z0 = top_z - bore_dep;
    difference() {
        union() {
            translate([0, 0, z0])
                cylinder(d1 = bore_d_bot, d2 = bore_d_top, h = bore_dep + 0.01);
            // 90° cone end: no bridge when printed collar-down
            translate([0, 0, z0 - bore_d_bot/2 + 0.01])
                cylinder(d1 = 0, d2 = bore_d_bot, h = bore_d_bot/2);
            // entry chamfer
            translate([0, 0, top_z - entry_ch])
                cylinder(d1 = bore_d_top, d2 = bore_d_top + 2*entry_ch, h = entry_ch + 0.01);
        }
        // crush ribs, stopping short of the entry chamfer
        for (i = [0 : rib_n - 1]) rotate([0, 0, i * 360 / rib_n + 45])
            hull() {
                translate([bore_d_bot/2 - rib_h, 0, z0])
                    cylinder(d = rib_w, h = 0.01, $fn = 12);
                translate([bore_d_top/2 - rib_h, 0, top_z - entry_ch - 0.5])
                    cylinder(d = rib_w, h = 0.01, $fn = 12);
                translate([bore_d_bot/2 + 1, 0, z0]) cube([0.01, rib_w, 0.01], center = true);
                translate([bore_d_top/2 + 1, 0, top_z - entry_ch - 0.5]) cube([0.01, rib_w, 0.01], center = true);
            }
    }
}

module adapter() { difference() { body(); bore(); } }

part = "print";   // "print" (collar down) or "upright"
if (part == "print") translate([0, 0, top_z]) rotate([180, 0, 0]) adapter();
else adapter();
