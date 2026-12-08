// T41-3 Rear Panel

$fn = 60;

panel_width = 290.0;
panel_height = 130.0;
panel_thickness = 4.0;
flange_thickness = 3.0;
flange_width = 266.0;
flange_height = 6.0;

module back_panel() {

difference() {
cube([panel_width, panel_height, panel_thickness], center = true);

// Coaxial power
translate([-130, -30, 0])    
    cylinder(h = panel_thickness + 1, d = 8.5, center = true);
translate([-130, -30, 1])    
    cylinder(h = panel_thickness + 1, d = 11.0);
 
// Speaker    
translate([-105, -30, 0])    
    cylinder(h = panel_thickness + 1, d = 8.5, center = true); 

// Key
translate([-90, -30, 0])    
    cylinder(h = panel_thickness + 1, d = 8.5, center = true);
    
// Panel thickness has to be reduced for speaker and key connectors.
translate([-97.5, -30, 2])    
cube([35, 20, 4], center = true);
    
    
// Microphone connector
translate([-66, -30, 0])    
    cylinder(h = panel_thickness + 1, d = 16.4, center = true);
    translate([-66, -30, 0])    
    cylinder(h = panel_thickness + 1, d = 22.4);
    
// USB, two screw holes and one square opening.
translate([-48.0, -30, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
translate([-34.0, -30, 0])    
cube([15, 15, panel_thickness + 1], center = true);
translate([-20.0, -30, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);

// Coax Connector
translate([130, 30, 0])    
    cylinder(h = panel_thickness + 1, d = 9.0, center = true);
// Coax Connector mounting holes.  First is upper left.
translate([130 - 6.25, 30 + 6.25, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
translate([130 + 6.25, 30 + 6.25, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
translate([130 - 6.25, 30 - 6.25, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
translate([130 + 6.25, 30 - 6.25, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
// Need reduction in thickness so standard bolt lengths work.
translate([130 - 6.25, 30 + 6.25, 3])    
    cylinder(h = panel_thickness, d = 7.4, center = true);
translate([130 + 6.25, 30 + 6.25, 3])    
    cylinder(h = panel_thickness, d = 7.4, center = true);
translate([130 - 6.25, 30 - 6.25, 3])    
    cylinder(h = panel_thickness, d = 7.4, center = true);
translate([130 + 6.25, 30 - 6.25, 3])    
    cylinder(h = panel_thickness, d = 7.4, center = true);

// Upper corner holes
translate([-145 + 4, 60.0 - 4.0 + 5, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
translate([145 - 4, 60.0 - 4.0 + 5, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
    
}  // /End back_panel
} // End module back_panel

mount_height = 2.0;
power_dist_vert_spacing = 41.0;
power_dist_horiz_spacing = 54.6;
module power_dist_mount() {

    translate([-120, -10, 0])    
    cylinder(h = panel_thickness/2 + mount_height, d = 8.0);
    translate([-120, -10.0 + power_dist_vert_spacing, 0])    
    cylinder(h = panel_thickness/2 + mount_height, d = 8.0);
    translate([-120 + power_dist_horiz_spacing, -10.0, 0])    
    cylinder(h = panel_thickness/2 + mount_height, d = 8.0);
    translate([-120 + power_dist_horiz_spacing, -10.0 + power_dist_vert_spacing, 0])    
    cylinder(h = panel_thickness/2 + mount_height, d = 8.0);    
}

module power_dist_mount_holes() {
 
    translate([-120, -10.0, 0])    
    cylinder(h = 10, d = 4.0, center = true);
    translate([-120, -10.0 + power_dist_vert_spacing, 0])    
    cylinder(h = 10, d = 4.0, center = true);
     translate([-120 + power_dist_horiz_spacing, -10.0, 0])     
        cylinder(h = 10, d = 4.0, center = true);
      translate([-120 + power_dist_horiz_spacing, -10.0 + power_dist_vert_spacing, 0])      
        cylinder(h = 10, d = 4.0, center = true);
}

// Now make a module for the flanges.

module flanges() {
    // Upper flange
  translate([-flange_width/2, panel_height/2 - flange_thickness, panel_thickness/2])    
cube([flange_width, flange_thickness, flange_height]);
    // Lower flange
  translate([-flange_width/2, -panel_height/2 + 10, panel_thickness/2])    
cube([flange_width, flange_thickness, flange_height + 6]);
    // Strengthening rib
      translate([0, 5, panel_thickness/2 + flange_height/2])    
cube([flange_thickness, panel_height - 10, flange_height], center = true);
}

module flange_holes() {
    // Leftmost lower flange hole
    translate([-125, 60 - flange_thickness/2, 5])
    rotate([90, 0, 0])
    cylinder(h = 20.0, d = 3.5, center = true);
    // Next lower flange hole
    translate([-75, 60 - flange_thickness/2, 5])
    rotate([90, 0, 0])
    cylinder(h = 20.0, d = 3.5, center = true);
    // Next lower flange hole
    translate([-25, 60 - flange_thickness/2, 5])
    rotate([90, 0, 0])
    cylinder(h = 20.0, d = 3.5, center = true);
}

module power_amp_openings() {
// Power Amplifier opening
translate([panel_width/4, 0, 0])    
cube([72, 95, panel_thickness + 1], center = true);

// Power Amplifier mounting holes.  First is upper left.
translate([42.5, 54, 0])    
    cylinder(h = panel_thickness + 1, d = 4.0, center = true);
translate([42.5, -54, 0])    
    cylinder(h = panel_thickness + 1, d = 4.0, center = true);
translate([102.25, 54, 0])    
    cylinder(h = panel_thickness + 1, d = 4.0, center = true);
translate([102.25, -54, 0])    
    cylinder(h = panel_thickness + 1, d = 4.0, center = true);
// Flange cut-outs to clear bolt heads
translate([42.5, 54, 2])    
    cylinder(h = flange_height + 1, d = 7.0, center = false);
translate([42.5, -54, 2])    
    cylinder(h = flange_height + 1, d = 7.0, center = false);
translate([102.25, 54, 2])    
    cylinder(h = flange_height + 1, d = 7.0, center = false);
translate([102.25, -54, 2])    
    cylinder(h = flange_height + 1, d = 7.0, center = false);
}


difference() {
union() {
  back_panel();
  flanges();
  power_dist_mount();
}

translate([0, 5, 0]) power_amp_openings();
power_dist_mount_holes();

flange_holes();
mirror([1, 0, 0]) flange_holes();  // Top flange.
translate([0, 0, 3.5]) mirror([0, 1, 0]) flange_holes();  // Bottom flange.
translate([0, 0, 3.5]) mirror([1, 0, 0]) mirror([0, 1, 0]) flange_holes();  // Bottom flange.
}

// Flange support.

module flange_support() {
translate([130, 56, 2])
rotate([90, 0, 90])
linear_extrude(3)
polygon([[0, 0], [6, 0], [6, 6]]);
}


module all_flange_supports() {
flange_support();
translate([-263, 0, 0]) flange_support();
translate([-213, 0, 0]) flange_support();
translate([-163, 0, 0]) flange_support();
translate([-100, 0, 0]) flange_support();
translate([-50, 0, 0]) flange_support();
}

all_flange_supports();

translate([0, 10, 0])
mirror([0, 1, 0]) all_flange_supports();