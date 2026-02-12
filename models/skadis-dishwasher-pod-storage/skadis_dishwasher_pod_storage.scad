// =============================================================
// IKEA Skadis Dishwasher Pod Storage — Parametric with Lid
// =============================================================
// 1. CONTAINER — box with Skadis pegs, sized for dishwasher pods
// 2. LID       — snap-fit lid to keep pods clean and contained
//
// Print both pieces. Fill container with pods, snap lid on.
// Mount on Skadis pegboard near your dishwasher or kitchen.
// =============================================================

$fn = 40;

// ----- Pod Dimensions -------------------------------------------
/* [Pod Size] */
// Single pod length (mm)
pod_length = 45;       // [30:1:70]
// Single pod width (mm)
pod_width  = 35;       // [25:1:60]
// Single pod height / thickness (mm)
pod_height = 18;       // [10:1:30]

/* [Storage Layout] */
// Number of pods across (columns)
pods_cols = 2;         // [1:1:4]
// Number of pods deep (rows)
pods_rows = 1;         // [1:1:3]
// Number of pod layers (stacked)
pods_layers = 3;       // [1:1:6]
// Clearance around pods (mm per side)
clearance = 3;         // [1:0.5:8]

/* [Container Tuning] */
// Wall thickness (mm)
wall = 2.4;            // [1.5:0.2:5]
// Bottom thickness (mm)
bottom_t = 2.4;        // [1.5:0.2:5]
// Corner radius (mm)
corner_r = 4;          // [0:1:15]
// Number of Skadis pegs [1 or 2]
num_pegs = 2;          // [1:1:2]
// Peg side: 0 = long side (back), 1 = short side (right)
peg_side = 0;          // [0:1]

/* [Lid Tuning] */
// Lid thickness (mm)
lid_t = 2.0;           // [1.2:0.2:4]
// Lid lip depth — how far lid overlaps container (mm)
lid_lip = 8;           // [4:1:20]
// Lid fit clearance (mm per side)
lid_clearance = 0.3;   // [0.15:0.05:0.6]
// Snap ridge height (mm) — set 0 to disable
snap_h = 0.6;          // [0:0.1:1.5]
// Snap ridge position from lid lip bottom (mm)
snap_pos = 3;          // [1:0.5:10]
// Lid grab tab length (mm) — front overhang for easy removal
grab_tab = 12;         // [0:1:25]
// Grab tab thickness (mm)
grab_tab_t = 3;        // [2:0.5:6]

/* [Aesthetics] */
// Label recess on lid: 0=none, 1=rectangle
label_recess = 1;      // [0:1]
// Label recess depth (mm)
label_depth = 0.8;     // [0.4:0.2:1.6]
// Front emboss text (set empty to disable)
emboss_text = "PODS";

/* [Layout] */
// Part to render: 0=both side-by-side, 1=container only, 2=lid only
render_part = 0;       // [0:1:2]
// Spacing between parts when showing both (mm)
layout_gap = 15;       // [5:1:40]

// ----- Skadis Peg Constants ------------------------------------
_peg_w       = 4.8;
_peg_neck_l  = 7.0;
_peg_cap_l   = 14.5;
_peg_step    = 5.0;
_peg_spacing = 40;

// ----- Derived Dimensions ---------------------------------------
// Inner container dimensions
_inner_l = pods_cols * pod_length + (pods_cols + 1) * clearance;
_inner_w = pods_rows * pod_width  + (pods_rows + 1) * clearance;
_inner_h = pods_layers * pod_height + clearance;

// Outer container dimensions
_outer_l = _inner_l + 2 * wall;
_outer_w = _inner_w + 2 * wall;
_outer_h = _inner_h + bottom_t;

// Peg attachment: pegs centred vertically on back wall
_peg_centre_z = _outer_h / 2;

// Lid outer dimensions
_lid_outer_l = _outer_l + 2 * lid_t;
_lid_outer_w = _outer_w + 2 * lid_t;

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

    // Cap (catches behind board) — cap points downward
    shift = (_peg_cap_l - _peg_neck_l) / 2;
    translate([0, h, -shift])
        rotate([-90, 0, 0])
            linear_extrude(h)
                stadium(w, _peg_cap_l);
}

// ================================================================
//  CONTAINER — box with pegs
// ================================================================
module container() {
    union() {
        container_shell();
        container_pegs();
    }
}

// Box shell — rounded box minus inner cavity
module container_shell() {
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

// Pegs — on long side (back) or short side (right)
module container_pegs() {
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
//  LID — snap-fit cover
// ================================================================
module lid() {
    _lip_l = _outer_l + 2 * lid_clearance;
    _lip_w = _outer_w + 2 * lid_clearance;
    _lip_inner_r = max(0, corner_r + lid_clearance);
    _lid_corner_r = corner_r + lid_clearance + lid_t;

    difference() {
        union() {
            // Top plate
            translate([0, 0, lid_lip])
                linear_extrude(lid_t)
                    rrect([_lid_outer_l, _lid_outer_w], _lid_corner_r);

            // Inner lip (slides inside container walls)
            // Actually wraps OVER the container walls
            lid_skirt();

            // Grab tab on the front
            if (grab_tab > 0)
                lid_grab_tab();
        }

        // Label recess on top surface
        if (label_recess == 1)
            lid_label_recess();

        // Cut away the peg side so lid fits while mounted on Skadis
        lid_peg_side_cutaway();
    }
}

// Lid skirt — wraps around the outside of container walls
module lid_skirt() {
    _lip_outer_l = _outer_l + 2 * lid_clearance + 2 * lid_t;
    _lip_outer_w = _outer_w + 2 * lid_clearance + 2 * lid_t;
    _lip_inner_l = _outer_l + 2 * lid_clearance;
    _lip_inner_w = _outer_w + 2 * lid_clearance;
    _lip_outer_r = corner_r + lid_clearance + lid_t;
    _lip_inner_r = max(0, corner_r + lid_clearance);

    difference() {
        // Outer skirt
        linear_extrude(lid_lip + lid_t)
            rrect([_lip_outer_l, _lip_outer_w], _lip_outer_r);

        // Inner cutout (cavity that fits over container)
        translate([0, 0, -0.01])
            linear_extrude(lid_lip + 0.02)
                rrect([_lip_inner_l, _lip_inner_w], _lip_inner_r);

        // Remove top plate area (it's added separately for clarity)
        // Already handled by the union in lid()
    }

    // Snap ridges on the inside of the skirt
    if (snap_h > 0)
        lid_snap_ridges();
}

// Snap ridges — small bumps inside skirt for retention
// Only on the 3 non-peg sides (peg side is open)
module lid_snap_ridges() {
    _lip_inner_l = _outer_l + 2 * lid_clearance;
    _lip_inner_w = _outer_w + 2 * lid_clearance;
    _snap_z = snap_pos;

    if (peg_side == 0) {
        // Pegs on long side (+Y) — ridges on front (-Y) and two short sides
        // Front long side only
        translate([0, -(_lip_inner_w / 2 + lid_clearance), _snap_z])
            rotate([0, 90, 0])
                cylinder(d = snap_h * 2, h = _lip_inner_l * 0.6,
                         center = true, $fn = 20);
        // Both short sides
        for (s = [-1, 1])
            translate([s * (_lip_inner_l / 2 + lid_clearance), 0, _snap_z])
                rotate([90, 0, 0])
                    cylinder(d = snap_h * 2, h = _lip_inner_w * 0.6,
                             center = true, $fn = 20);
    } else {
        // Pegs on short side (+X) — ridges on left (-X) and two long sides
        // Left short side only
        translate([-(_lip_inner_l / 2 + lid_clearance), 0, _snap_z])
            rotate([90, 0, 0])
                cylinder(d = snap_h * 2, h = _lip_inner_w * 0.6,
                         center = true, $fn = 20);
        // Both long sides
        for (s = [-1, 1])
            translate([0, s * (_lip_inner_w / 2 + lid_clearance), _snap_z])
                rotate([0, 90, 0])
                    cylinder(d = snap_h * 2, h = _lip_inner_l * 0.6,
                             center = true, $fn = 20);
    }
}

// Cut block to remove the peg side of the lid
// so it can be placed while container is mounted on Skadis
module lid_peg_side_cutaway() {
    _cut_size = max(_lid_outer_l, _lid_outer_w) + 10;

    if (peg_side == 0) {
        // Remove back (+Y) side: cut from the container back wall outward
        translate([0, _outer_w / 2 + _cut_size / 2, -1])
            cube([_cut_size, _cut_size, lid_lip + lid_t + 2], center = true);
    } else {
        // Remove right (+X) side: cut from the container right wall outward
        translate([_outer_l / 2 + _cut_size / 2, 0, -1])
            cube([_cut_size, _cut_size, lid_lip + lid_t + 2], center = true);
    }
}

// Grab tab — front overhang for easy lid removal
module lid_grab_tab() {
    _tab_w = min(grab_tab * 2, _lid_outer_l * 0.6);
    _lid_corner_r = corner_r + lid_clearance + lid_t;

    translate([0, -(_lid_outer_w / 2) - grab_tab / 2 + 0.01,
               lid_lip + lid_t - grab_tab_t])
        hull() {
            // Attach to lid front edge
            translate([0, grab_tab / 2, grab_tab_t / 2])
                cube([_tab_w, 0.01, grab_tab_t], center = true);
            // Rounded tip
            translate([0, -grab_tab / 2 + grab_tab_t / 2, grab_tab_t / 2])
                rotate([0, 90, 0])
                    cylinder(d = grab_tab_t, h = _tab_w,
                             center = true, $fn = 20);
        }
}

// Label recess — shallow pocket on lid top for a sticker/label
module lid_label_recess() {
    _label_l = _lid_outer_l * 0.6;
    _label_w = _lid_outer_w * 0.5;
    _label_r = 2;

    translate([0, 0, lid_lip + lid_t - label_depth + 0.01])
        linear_extrude(label_depth + 1)
            rrect([_label_l, _label_w], _label_r);
}

// ================================================================
//  LAYOUT & RENDERING
// ================================================================
module render_all() {
    if (render_part == 0) {
        // Both side by side — lid printed upside down
        translate([-_outer_l / 2 - layout_gap / 2, 0, 0])
            container();
        translate([_outer_l / 2 + layout_gap / 2, 0, 0])
            // Flip lid upside down for printing (top plate on bed)
            translate([0, 0, lid_lip + lid_t])
                rotate([180, 0, 0])
                    lid();
    } else if (render_part == 1) {
        container();
    } else {
        // Lid flipped for printing
        translate([0, 0, lid_lip + lid_t])
            rotate([180, 0, 0])
                lid();
    }
}

render_all();

// Console summary
echo(str(
    "Pod: ", pod_length, "x", pod_width, "x", pod_height, " mm",
    "  |  Layout: ", pods_cols, "x", pods_rows, "x", pods_layers,
    " = ", pods_cols * pods_rows * pods_layers, " pods",
    "  |  Container: ", _outer_l, "x", _outer_w, "x", _outer_h, " mm",
    "  |  Pegs: ", num_pegs
));
echo("Print: 0.2 mm layers, 3 walls, 20-30% infill, no supports needed");
