// DDE LM 46-60D Gas Tank Cap

/* [Main Dimensions (mm)] */
// Outer diameter of the cap body
outer_d = 51.0; // [30:0.5:90]
// Inner diameter of the bottom smooth skirt (before thread)
skirt_inner_d = 47.0; // [25:0.5:85]
// Height of the smooth skirt before the thread starts
lead_in_h = 4.0; // [0:0.5:15]
// Height of the threaded section (from skirt to gasket)
thread_zone_h = 19.0; // [5:0.5:40]
// Thickness of the top cap wall (reinforced)
top_thickness = 3.5; // [2.0:0.5:8.0]

/* [Thread Parameters (mm)] */
// Inner diameter of the cap thread (crest-to-crest)
thread_minor_d = 43.2; // [20:0.1:80]
// Outer diameter of the cap thread (root-to-root)
thread_major_d = 45.8; // [22:0.1:85]
// Thread pitch (distance between threads)
pitch = 3.0; // [1.5:0.1:6.0]
// Width of the flat thread crest
crest_w = 0.7; // [0.2:0.1:2.0]
// Width of the flat thread root
root_w = 1.0; // [0.2:0.1:2.5]

/* [3D Printing Tolerances] */
// Radial/diametric clearance for 3D printing shrinkage (0.35mm recommended)
clearance = 0.35; // [0.0:0.05:1.0]

/* [Grip Ribs & Breather Vent] */
// Number of vertical grip ribs on the outside
rib_count = 8; // [0:1:24]
// Width of each vertical rib
rib_w = 3.0; // [1.0:0.5:8.0]
// Height (protrusion) of each vertical rib
rib_h = 1.0; // [0.5:0.2:3.0]
// Include central breather vent hole and gasket chamber?
enable_breather = true;
// Diameter of the central breather hole
breather_d = 1.2; // [0.5:0.1:3.0]
// Diameter of the internal chamber above the gasket valve
breather_chamber_d = 16.0; // [6:1:35]
// Depth of the internal breather chamber
breather_chamber_h = 1.5; // [0.5:0.5:4.0]

/* [Hidden] */
$fn = 80;
total_h = lead_in_h + thread_zone_h + top_thickness;
r_minor = (thread_minor_d + clearance) / 2;
r_major = (thread_major_d + clearance) / 2;

module fuel_cap() {
    difference() {
        union() {
            // Main cylindrical body with rounded top edge
            hull() {
                cylinder(d = outer_d, h = total_h - 1.5);
                translate([0, 0, total_h - 1.5])
                    cylinder(d = outer_d - 3.0, h = 1.5);
            }
            
            // External vertical grip ribs
            if (rib_count > 0) {
                for (i = [0 : rib_count - 1]) {
                    rotate([0, 0, i * (360 / rib_count)])
                    translate([outer_d / 2 - 0.5, -rib_w / 2, 1.5])
                    hull() {
                        cube([rib_h + 0.5, rib_w, total_h - 3.5]);
                        translate([0, 0.4, -0.5])
                            cube([0.5, rib_w - 0.8, total_h - 2.5]);
                    }
                }
            }
        }
        
        // Bottom smooth lead-in skirt
        if (lead_in_h > 0) {
            translate([0, 0, -0.1])
                cylinder(d = skirt_inner_d, h = lead_in_h + 0.1);
                
            // Entry chamfer for easy threading
            translate([0, 0, -0.1])
                cylinder(d1 = skirt_inner_d + 1.2, d2 = skirt_inner_d, h = 1.0);
        }

        // Internal thread cavity
        translate([0, 0, lead_in_h - 0.1])
            cylinder(r = r_major, h = thread_zone_h + 0.1);
            
        // Breather vent system
        if (enable_breather) {
            // Chamber above gasket flap valve
            translate([0, 0, lead_in_h + thread_zone_h - 0.1])
                cylinder(d = breather_chamber_d, h = breather_chamber_h + 0.1);
                
            // Central through-hole
            translate([0, 0, lead_in_h + thread_zone_h])
                cylinder(d = breather_d, h = top_thickness + 1.0);
        }
    }
    
    // Trapezoidal internal thread
    intersection() {
        translate([0, 0, lead_in_h])
            cylinder(d = outer_d - 1, h = thread_zone_h);
            
        translate([0, 0, lead_in_h - pitch/2])
            trapezoidal_internal_thread(
                r_min = r_minor,
                r_maj = r_major,
                pitch = pitch,
                height = thread_zone_h + pitch,
                crest = crest_w,
                root = root_w
            );
    }
}

module trapezoidal_internal_thread(r_min, r_maj, pitch, height, crest, root) {
    turns = height / pitch;
    steps_per_turn = 60;
    total_steps = ceil(turns * steps_per_turn);
    angle_step = 360 / steps_per_turn;
    z_step = pitch / steps_per_turn;
    base_z = max(0.2, pitch - root);
    
    for (i = [0 : total_steps - 1]) {
        hull() {
            rotate([0, 0, i * angle_step])
            translate([0, 0, i * z_step])
            thread_slice(r_min, r_maj, base_z, crest);
            
            rotate([0, 0, (i + 1) * angle_step])
            translate([0, 0, (i + 1) * z_step])
            thread_slice(r_min, r_maj, base_z, crest);
        }
    }
}

module thread_slice(r_min, r_maj, base_z, crest) {
    rotate([90, 0, 0])
    linear_extrude(height = 0.01)
    polygon(points = [
        [r_maj + 0.5, -base_z / 2],
        [r_min, -crest / 2],
        [r_min, crest / 2],
        [r_maj + 0.5, base_z / 2]
    ]);
}

// Place cap flat on the build plate (top/cap face down, threads facing up)
translate([0, 0, total_h])
rotate([180, 0, 0])
fuel_cap();
