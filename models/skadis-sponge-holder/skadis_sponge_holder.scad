// =============================================================
// IKEA Skadis Sponge Holder — Two-Piece Parametric
// =============================================================
// 1. HOLDER  — basket with Skadis pegs, drainage holes
// 2. SPACER  — ribbed insert for airflow & drying
//
// Print both pieces. Drop the spacer into the holder,
// place sponge on top. Water drains through ribs & holes.
// =============================================================

$fn = 40;

// ----- Sponge Dimensions ----------------------------------------
/* [Sponge Size] */
// Sponge length (mm)
sponge_length = 120;  // [60:1:200]
// Sponge width (mm)
sponge_width  = 70;   // [40:1:120]
// Sponge height / thickness (mm)
sponge_height = 30;   // [15:1:80]

/* [Holder Tuning] */
// Wall thickness (mm)
wall = 2.4;           // [1.5:0.2:5]
// Clearance around sponge (mm per side)
clearance = 2;        // [0:0.5:8]
// Corner radius (mm)
corner_r = 5;         // [0:1:15]
// Bottom thickness (mm)
bottom_t = 2.4;       // [1.5:0.2:5]
// Number of Skadis pegs [1 or 2]
num_pegs = 2;         // [1:1:2]
// Peg side: 0 = long side (back), 1 = short side (right)
peg_side = 0;         // [0:1]

/* [Spacer Tuning] */
// Spacer rib height — how far sponge is lifted (mm)
spacer_rib_h = 6;     // [3:1:15]
// Spacer rib width (mm)
spacer_rib_w = 3;     // [2:0.5:6]
// Number of spacer ribs (lengthwise)
spacer_ribs_n = 5;    // [3:1:10]
// Spacer base thickness (mm)
spacer_base_t = 1.6;  // [1:0.2:4]
// Spacer drainage hole diameter (mm)
spacer_drain_d = 6;   // [3:1:12]
// Number of drain holes per row (widthwise)
spacer_drain_n = 3;   // [1:1:8]
// Spacer fit clearance (mm per side)
spacer_clearance = 0.4; // [0.2:0.1:1]

/* [Layout] */
// Part to render: 0=both side-by-side, 1=holder only, 2=spacer only
render_part = 0;      // [0:1:2]
// Spacing between parts when showing both (mm)
layout_gap = 15;      // [5:1:40]

// ----- Skadis Peg Constants (match your door holder) ------------
_peg_w       = 4.8;
_peg_neck_l  = 7.0;
_peg_cap_l   = 14.5;
_peg_step    = 5.0;
_peg_spacing = 40;

// ----- Derived Dimensions ---------------------------------------
// Inner basket dimensions
_inner_l = sponge_length + 2 * clearance;
_inner_w = sponge_width  + 2 * clearance;
_inner_h = sponge_height + clearance;

// Outer basket dimensions
_outer_l = _inner_l + 2 * wall;
_outer_w = _inner_w + 2 * wall;
_outer_h = _inner_h + bottom_t;

// Peg attachment: pegs on the back wall, centred vertically
_peg_centre_z = _outer_h / 2;

// ================================================================
//  UTILITY MODULES
// ================================================================

// Rounded rectangle (2D) — for linear_extrude
module rrect(size, r) {
    rc = min(r, min(size.x, size.y) / 2 - 0.01);
    if (rc > 0.01)
        offset(r = rc) offset(delta = -rc)
            square(size, center = true);
    else
        square(size, center = true);
}

// Stadium 2D (for Skadis pegs) — centred, long axis along Y
module stadium(w, l) {
    hull() {
        translate([0, -(l - w) / 2]) circle(d = w);
        translate([0,  (l - w) / 2]) circle(d = w);
    }
}

// ================================================================
//  SKADIS PEG
// ================================================================
// Origin at peg base on back wall outer surface.
// Protrudes in +Y direction.
module skadis_peg() {
    w = _peg_w;
    h = _peg_step;

    // Neck (passes through slot)
    rotate([-90, 0, 0])
        linear_extrude(h)
            stadium(w, _peg_neck_l);

    // Cap (catches behind board — shifted downward)
    shift = (_peg_cap_l - _peg_neck_l) / 2;
    translate([0, h, -shift])
        rotate([-90, 0, 0])
            linear_extrude(h)
                stadium(w, _peg_cap_l);
}

// ================================================================
//  HOLDER — basket with pegs
// ================================================================
module holder() {
    union() {
        // Main basket shell — full walls, no drainage
        holder_shell();
        // Skadis pegs on the back
        holder_pegs();
    }
}

// Basket shell — solid rounded box minus inner cavity, full walls
module holder_shell() {
    difference() {
        // Outer shell
        linear_extrude(_outer_h)
            rrect([_outer_l, _outer_w], corner_r);

        // Inner cavity (open top)
        translate([0, 0, bottom_t])
            linear_extrude(_outer_h)
                rrect([_inner_l, _inner_w], max(0, corner_r - wall));
    }
}

// Pegs — placed on long side (back) or short side (right)
module holder_pegs() {
    if (peg_side == 0) {
        // Long side (back wall, +Y)
        peg_y = _outer_w / 2;
        if (num_pegs == 1) {
            translate([0, peg_y, _peg_centre_z])
                skadis_peg();
        } else {
            for (i = [-1, 1])
                translate([i * _peg_spacing / 2, peg_y, _peg_centre_z])
                    skadis_peg();
        }
    } else {
        // Short side (right wall, +X)
        peg_x = _outer_l / 2;
        if (num_pegs == 1) {
            translate([peg_x, 0, _peg_centre_z])
                rotate([0, 0, -90])
                    skadis_peg();
        } else {
            for (i = [-1, 1])
                translate([peg_x, i * _peg_spacing / 2, _peg_centre_z])
                    rotate([0, 0, -90])
                        skadis_peg();
        }
    }
}

// ================================================================
//  SPACER — ribbed drying insert
// ================================================================
module spacer() {
    sp_l = _inner_l - 2 * spacer_clearance;
    sp_w = _inner_w - 2 * spacer_clearance;
    sp_r = max(0, corner_r - wall - spacer_clearance);

    difference() {
        union() {
            // Perimeter frame (full rib height)
            difference() {
                linear_extrude(spacer_base_t + spacer_rib_h)
                    rrect([sp_l, sp_w], sp_r);

                translate([0, 0, -1])
                    linear_extrude(spacer_base_t + spacer_rib_h + 2)
                        rrect([sp_l - 2 * spacer_rib_w,
                               sp_w - 2 * spacer_rib_w],
                               max(0, sp_r - spacer_rib_w));
            }

            // Cross ribs (run along the width / short axis)
            rib_gap = (sp_l - spacer_rib_w) / (spacer_ribs_n + 1);
            for (i = [1 : spacer_ribs_n])
                translate([-sp_l / 2 + i * rib_gap, 0, 0])
                    linear_extrude(spacer_base_t + spacer_rib_h)
                        square([spacer_rib_w, sp_w], center = true);

            // Two longitudinal ribs (run along the length)
            long_rib_offset = sp_w / 3;
            for (s = [-1, 1])
                translate([0, s * long_rib_offset, 0])
                    linear_extrude(spacer_base_t + spacer_rib_h)
                        square([sp_l, spacer_rib_w], center = true);

            // Thin base sheet (connects ribs for rigidity)
            linear_extrude(spacer_base_t)
                rrect([sp_l, sp_w], sp_r);
        }

        // Drainage holes through the base between ribs
        spacer_drain_holes(sp_l, sp_w);
    }
}

// Drainage holes punched through the spacer base
// Two rows per cell, offset by half a y_step for alternating pattern
module spacer_drain_holes(sp_l, sp_w) {
    rib_gap = (sp_l - spacer_rib_w) / (spacer_ribs_n + 1);

    // Distribute drain_n holes evenly across the width
    y_step = sp_w / (spacer_drain_n + 1);

    // X offset between the two rows within each cell
    x_off = rib_gap / 4;

    // Place holes in each cell between ribs
    for (ix = [0 : spacer_ribs_n]) {
        // X centre of each cell
        cx = -sp_l / 2 + (ix + 0.5) * rib_gap +
             (ix == 0 ? spacer_rib_w / 2 : 0);

        // Row A
        for (iy = [1 : spacer_drain_n])
            translate([cx - x_off, -sp_w / 2 + iy * y_step, -1])
                cylinder(d = spacer_drain_d,
                         h = spacer_base_t + spacer_rib_h + 2);

        // Row B — offset by half a y_step for alternating pattern
        for (iy = [0 : spacer_drain_n])
            translate([cx + x_off, -sp_w / 2 + (iy + 0.5) * y_step, -1])
                cylinder(d = spacer_drain_d,
                         h = spacer_base_t + spacer_rib_h + 2);
    }
}

// ================================================================
//  LAYOUT & RENDERING
// ================================================================
module render_all() {
    if (render_part == 0) {
        // Both side by side
        translate([-_outer_l / 2 - layout_gap / 2, 0, 0])
            holder();
        translate([_outer_l / 2 + layout_gap / 2, 0, 0])
            spacer();
    } else if (render_part == 1) {
        holder();
    } else {
        spacer();
    }
}

render_all();

// Console summary
echo(str(
    "Sponge: ", sponge_length, "×", sponge_width, "×", sponge_height, " mm",
    "  |  Basket outer: ", _outer_l, "×", _outer_w, "×", _outer_h, " mm",
    "  |  Pegs: ", num_pegs,
    "  |  Spacer rib height: ", spacer_rib_h, " mm"
));
echo("Print: 0.2 mm layers · 3 walls · 20-30% infill · no supports needed");
