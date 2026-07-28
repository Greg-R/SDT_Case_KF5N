// T41-3 Rear Panel

$fn = 60;

panel_width = 290.0;
panel_height = 130.0;
panel_thickness = 4.0;
flange_thickness = 3.0;
flange_width = 266.0;
flange_height = 6.0;
button_x = -127.0;
button_y = 50.0;

module switch_matrix_bosses() {
// Switch Matrix PCB mounting bosses.
translate([button_x - 9.5 - 2.5, button_y - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 1.6], center = false);
translate([button_x + 55.0 - 9.5 - 2.5, button_y - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 1.6], center = false);
translate([button_x - 9.5 - 2.5, -button_y + 10 - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 1.6], center = false);
translate([button_x + 55.0 - 9.5 - 2.5, -button_y + 10 - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 1.6], center = false);
}

module back_panel() {

difference() {
union() {
cube([panel_width, panel_height, panel_thickness], center = true);
switch_matrix_bosses();
}

// On-off switch
translate([134, -37.0, 0])    
    cylinder(h = panel_thickness + 1, d = 6.5, center = true);
//translate([134, -38.0, 1])    
//    cylinder(h = panel_thickness + 1, d = 11.0);

// Switch Matrix. 18 button holes and 4 mounting holes.
button_space = 18.0;  // x and y spacing same.
button_opening = 7.4;
for (m = [0:5]) {
for (n = [0:2]) {
translate([button_x + n * button_space, button_y - m * button_space, 0])    
cube([button_opening, button_opening, panel_thickness + 1], center = true);
}
} 

// Switch Matrix PCB mounting holes.
translate([button_x - 9.5, button_y, 0])    
    cylinder(h = panel_thickness + 10, d = 3.5, center = true);
translate([button_x + 55.0 - 9.5, button_y, 0])    
    cylinder(h = panel_thickness + 10, d = 3.5, center = true);
translate([button_x - 9.5, -button_y + 10, 0])    
    cylinder(h = panel_thickness + 10, d = 3.5, center = true);
translate([button_x + 55.0 - 9.5, -button_y + 10, 0])    
    cylinder(h = panel_thickness + 10, d = 3.5, center = true);

// Encoder mounting holes.

encoder_hole = 9.8;
encoder_pilot = 3.2;
translate([-15, 30, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_hole, center = true);
translate([-15, 30 + 9, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_pilot, center = true);

translate([-60, 30, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_hole, center = true);
translate([-60, 30 + 9, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_pilot, center = true);

translate([-15, -25, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_hole, center = true);
translate([-15, -25 + 9, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_pilot, center = true);   

translate([-60, -25, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_hole, center = true);
translate([-60, -25 + 9, 0])    
    cylinder(h = panel_thickness + 1, d = encoder_pilot, center = true);

// Upper corner holes
translate([-145 + 4, 60.0 - 4.0 + 5, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
translate([145 - 4, 60.0 - 4.0 + 5, 0])    
    cylinder(h = panel_thickness + 1, d = 3.5, center = true);
    
}  // /End difference
} // End module back_panel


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
cube([flange_thickness, panel_height -10, flange_height], center = true);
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

display_x = 72.0;
display_y = 14.0;

module display_openings() {
// Display screen opening
translate([display_x, display_y + 3, 0])    
cube([110, 67, panel_thickness + 1], center = true);
    
// Display inset
translate([display_x, display_y, panel_thickness/2])    
cube([121.4, 76.4, panel_thickness], center = true);

// Display mounting holes.  First is upper left.
translate([display_x - 63.75, display_y + 35.3, 0])    
    cylinder(h = panel_thickness + 10, d = 3.6, center = true);
translate([display_x + 63.75, display_y + 35.3, 0])    
    cylinder(h = panel_thickness + 10, d = 3.6, center = true);
translate([display_x - 63.75, display_y - 35.3, 0])    
    cylinder(h = panel_thickness + 10, d = 3.6, center = true);
translate([display_x + 63.75, display_y - 35.3, 0])    
    cylinder(h = panel_thickness + 10, d = 3.6, center = true);
}   
    
// Display Mounting bosses
module display_bosses() {
translate([display_x - 63.75 - 2.5, display_y + 35.3 - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 4.0], center = false);
translate([display_x + 63.75 - 2.5, display_y + 35.3 - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 4.0], center = false);
translate([display_x - 63.75 - 2.5, display_y - 35.3 - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 4.0], center = false);
translate([display_x + 63.75 - 2.5, display_y - 35.3 - 2.5, 0])    
    cube([5, 5, panel_thickness/2 + 4.0], center = false);
}


difference() {
union() {
  back_panel();
  flanges();
  display_bosses();
//    switch_matrix_bosses();
}

display_openings();

flange_holes();
mirror([1, 0, 0]) flange_holes();  // Top flange, above display.
translate([0, 0, 3.5]) mirror([0, 1, 0]) flange_holes();  // Bottom flange, below Switch Matrix.
translate([0, 0, 3.5]) mirror([1, 0, 0]) mirror([0, 1, 0]) flange_holes();  // Bottom flange, below display.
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