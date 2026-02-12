// Parametric Door Handle (Lever Style)
// All dimensions in mm

/* [Handle Lever] */
handle_length = 120;        // Length of the lever
handle_width = 18;          // Width of the lever bar
handle_height = 14;         // Height/thickness of the lever bar
handle_curve_radius = 200;  // Curvature radius (larger = straighter)
handle_tip_style = "round"; // "round", "flat", or "bulb"
handle_return_angle = 8;    // Slight upward return angle at tip (degrees)

/* [Grip Comfort] */
grip_top_radius = 3;        // Top edge rounding
grip_bottom_radius = 2;     // Bottom edge rounding
finger_grooves = false;     // Add subtle finger grooves
finger_groove_count = 4;    // Number of finger grooves
finger_groove_depth = 0.8;  // Depth of finger grooves

/* [Neck / Boss] */
boss_diameter = 30;         // Diameter of the boss connecting lever to rose
boss_height = 16;           // Projection of boss from rose
boss_fillet = 4;            // Fillet radius at boss-to-lever transition

/* [Rose Plate] */
rose_shape = "round";       // "round" or "rectangular"
rose_diameter = 52;         // Diameter (round) or width (rectangular)
rose_rect_height = 140;     // Height for rectangular rose
rose_thickness = 8;         // Thickness of the rose plate
rose_edge_radius = 2;       // Edge rounding on the rose
rose_recess = 1;            // Decorative recess ring depth

/* [Spindle Hole] */
spindle_shape = "square";   // "square" or "round"
spindle_size = 8;           // Spindle hole size (side or diameter)
spindle_depth = 30;         // Depth of spindle hole

/* [Mounting] */
mount_screw_diameter = 4.2; // Mounting screw hole diameter
mount_screw_count = 2;      // Number of mounting screws
mount_screw_spacing = 38;   // Spacing between screws (on vertical axis)
mount_countersink = true;   // Countersink the screw holes
mount_countersink_dia = 8;  // Countersink diameter
mount_countersink_depth = 3;// Countersink depth

/* [Quality] */
$fn = 80;

// ─── Derived ───
boss_r = boss_diameter / 2;
rose_r = rose_diameter / 2;

// ─── Modules ───

module rounded_bar(length, width, height, r_top, r_bottom) {
    // A bar with rounded edges using minkowski
    r = min(r_top, width/2 - 0.1, height/2 - 0.1);
    minkowski() {
        cube([length - 2*r, width - 2*r, height - 2*r]);
        sphere(r = r);
    }
}

module handle_lever() {
    // Lever extending from the boss
    translate([boss_r - 5, 0, boss_height + handle_height/2]) {
        difference() {
            union() {
                // Main lever bar with rounded profile
                handle_bar();
                
                // Tip treatment
                handle_tip();
            }
            
            // Optional finger grooves
            if (finger_grooves) {
                finger_groove_cuts();
            }
        }
    }
}

module handle_bar() {
    r = min(grip_top_radius, handle_width/2 - 0.1, handle_height/2 - 0.1);
    
    hull_steps = 8;
    for (i = [0 : hull_steps - 1]) {
        hull() {
            t1 = i / hull_steps;
            t2 = (i + 1) / hull_steps;
            
            lever_cross_section(t1);
            lever_cross_section(t2);
        }
    }
}

module lever_cross_section(t) {
    // Position along the lever with slight curve
    x = t * (handle_length - boss_r);
    // Slight droop for ergonomic curve
    z_offset = -pow(t, 1.5) * 8;
    // Slight return at the end
    z_return = t > 0.8 ? sin((t - 0.8) * 5 * handle_return_angle) * 3 : 0;
    
    r = min(grip_top_radius, handle_width/2 - 0.1, handle_height/2 - 0.1);
    
    translate([x, 0, z_offset + z_return])
        minkowski() {
            cube([0.01, handle_width - 2*r, handle_height - 2*r], center = true);
            sphere(r = r);
        }
}

module handle_tip() {
    t_end = 1.0;
    x_end = handle_length - boss_r;
    z_end = -pow(t_end, 1.5) * 8 + 
            (t_end > 0.8 ? sin((t_end - 0.8) * 5 * handle_return_angle) * 3 : 0);
    
    if (handle_tip_style == "bulb") {
        translate([x_end, 0, z_end])
            scale([1, 1.3, 1.15])
                sphere(d = handle_width);
    } else if (handle_tip_style == "round") {
        // Already handled by the rounded bar sections
    }
    // "flat" needs no extra geometry
}

module finger_groove_cuts() {
    groove_start = handle_length * 0.25;
    groove_spacing = (handle_length * 0.5) / finger_groove_count;
    
    for (i = [0 : finger_groove_count - 1]) {
        x_pos = groove_start + i * groove_spacing;
        t = x_pos / (handle_length - boss_r);
        z_offset = -pow(t, 1.5) * 8;
        
        translate([x_pos, 0, z_offset + handle_height/2 + finger_groove_depth])
            scale([1, 0.8, 1])
                rotate([0, 90, 0])
                    cylinder(h = groove_spacing * 0.5, r = finger_groove_depth * 2, center = true);
    }
}

module boss() {
    // Cylindrical boss that connects lever to rose
    difference() {
        union() {
            // Main boss cylinder
            cylinder(h = boss_height, r = boss_r);
            
            // Fillet at the base
            translate([0, 0, 0])
                fillet_ring(boss_r, boss_fillet);
            
            // Smooth transition to lever
            translate([0, 0, boss_height])
                hull() {
                    cylinder(h = 0.1, r = boss_r);
                    translate([boss_r, 0, handle_height/2])
                        cube([0.1, handle_width, handle_height], center = true);
                }
        }
    }
}

module fillet_ring(outer_r, fillet_r) {
    rotate_extrude()
        translate([outer_r, 0, 0])
            difference() {
                square([fillet_r, fillet_r]);
                translate([fillet_r, fillet_r])
                    circle(r = fillet_r);
            }
}

module rose_plate() {
    translate([0, 0, -rose_thickness]) {
        difference() {
            // Rose body
            if (rose_shape == "round") {
                round_rose();
            } else {
                rectangular_rose();
            }
            
            // Spindle hole
            translate([0, 0, -1])
                spindle_hole_shape(rose_thickness + 2);
            
            // Mounting screw holes
            mounting_holes();
            
            // Decorative recess
            if (rose_recess > 0 && rose_shape == "round") {
                translate([0, 0, rose_thickness - rose_recess])
                    difference() {
                        cylinder(h = rose_recess + 1, r = rose_r - 3);
                        cylinder(h = rose_recess + 1, r = boss_r + 2);
                    }
            }
        }
    }
}

module round_rose() {
    // Rounded-edge rose plate
    minkowski() {
        cylinder(h = rose_thickness - rose_edge_radius, 
                r = rose_r - rose_edge_radius);
        sphere(r = rose_edge_radius);
    }
}

module rectangular_rose() {
    w = rose_diameter;
    h = rose_rect_height;
    r = min(rose_edge_radius, w/2 - 1);
    
    minkowski() {
        translate([0, 0, r])
            cube([w - 2*r, h - 2*r, rose_thickness - 2*r], center = true);
        sphere(r = r);
    }
    // Shift up so bottom is at z=0
    translate([0, 0, rose_thickness/2]);
}

module spindle_hole_shape(height) {
    if (spindle_shape == "square") {
        translate([0, 0, height/2])
            cube([spindle_size, spindle_size, height], center = true);
    } else {
        cylinder(h = height, d = spindle_size);
    }
}

module mounting_holes() {
    for (i = [0 : mount_screw_count - 1]) {
        y_pos = (i - (mount_screw_count - 1) / 2) * mount_screw_spacing;
        translate([0, y_pos, -1]) {
            // Through hole
            cylinder(h = rose_thickness + 2, d = mount_screw_diameter);
            
            // Countersink
            if (mount_countersink) {
                cylinder(h = mount_countersink_depth + 1, 
                        d1 = mount_countersink_dia, 
                        d2 = mount_screw_diameter);
            }
        }
    }
}

// ─── Full Spindle Hole Through Assembly ───
module full_spindle_hole() {
    translate([0, 0, -rose_thickness - 1])
        spindle_hole_shape(rose_thickness + boss_height + handle_height + 5);
}

// ─── Assembly ───
module door_handle() {
    difference() {
        union() {
            rose_plate();
            boss();
            handle_lever();
        }
        
        // Spindle hole through entire assembly
        full_spindle_hole();
    }
}

// Render — oriented for 3D printing (rose flat on bed)
door_handle();
