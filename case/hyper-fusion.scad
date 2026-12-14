use <msx-base-cartridge.scad>
// HyperFusion XC | millimeters. F5 shows the PCB as a transparent reference.
// Select s1 or s2 for export. The assembly uses the s1 STL coordinate system.
part = "assembly"; // [assembly,s1,s2]
show_pcb = true;
pcb_bottom = 7.55; // Flat bearing shoulders at H1 and H2 in shell s1
pcb_thickness = 1.6;
clearance = 0.4; // trial clearance per side
usb_width = 8.94;
j3_position = [179.76575,72.5]; // PCB footprint centre in KiCad coordinates
usb_height = 3.16;
usb_axis_height = 0.65; // From the mounting copper towards the component side
card_width = 25;
card_height = 3;
jack_diameter = 6; // AX1 and AX2 barrel diameter before clearance
jack_axis_height = 2.9; // trial centreline height above F.Cu

// H1 in KiCad and its corresponding support in s1.
function xy(x,y) = [-36.68+y-113.60866, -35.82+x-120.7973];
outline = [[93,69.5],[195,69.5],[195,121.7],[181.5,121.7],
           [181.5,135],[116.5,135],[116.5,121.7],[104.4973,121.7],
           [104.4973,112.5],[93,112.5]];

// Keep the lid locating pins inside the 4.6 mm PCB holes.
mounts = [[120.7973,113.60866],[177.05,118.79788]];
module board_profile(edge_gap=0,hole_radius=2.3) {
    difference() {
        offset(delta=edge_gap) polygon([for (p=outline) xy(p[0],p[1])]);
        for (p=mounts) translate(xy(p[0],p[1])) circle(r=hole_radius,$fn=96);
    }
}

module pcb() {
    translate([0,0,pcb_bottom]) linear_extrude(pcb_thickness) difference() {
        board_profile();
        // U-shaped connector seats. KiCad defines the 0.15 mm inner corner radii.
        for (seat = [[j3_position[0],j3_position[1],0],[192.7673,76.2,-90]]) {
            translate(xy(seat[0],seat[1])) rotate(seat[2])
                translate([-7,-4.57]) square([10.15,9.14]);
        }
    }
}

module board_pocket() {
    // Preserve the seating plane, with clearance along the outline and above F.Cu.
    translate([0,0,pcb_bottom]) linear_extrude(pcb_thickness+0.2)
        board_profile(edge_gap=0.25,hole_radius=2.1);
}

// Cut from outside the wall to just beyond the footprint.
module opening(x,y,z,b,h,side_wall=false) {
    p=xy(x,y);
    translate([p[0],p[1],z]) rotate([0,0,side_wall ? -90 : 0])
        translate([-16,-b/2-clearance,-clearance])
            cube([18,b+2*clearance,h+2*clearance]);
}

// Centre of the EVQ-P7A01P actuator face (0.30 to 1.20 mm above F.Cu).
switch_axis_height = 0.75;

module shell_half(n) {
    difference() {
        base_half(n);
        board_pocket();
        for (x = [102.6,115.75]) { // AX1 and AX2, ST-222
            p = xy(x,73.5);
            translate([p[0]-16,p[1],pcb_bottom+pcb_thickness+jack_axis_height])
                rotate([0,90,0]) cylinder(h=18,d=jack_diameter+2*clearance,$fn=80);
        }
        opening(161.665,77.17,pcb_bottom+pcb_thickness,16.2,6.4); // X2
        for (switch_xy = [[129.075,71.325],[135.75,71.35]]) { // S1 and S3
            p = xy(switch_xy[0],switch_xy[1]);
            translate([p[0]-16,p[1],pcb_bottom+pcb_thickness+switch_axis_height])
                rotate([0,90,0]) cylinder(h=18,d=1,$fn=48);
        }
        opening(136.6,74.95,pcb_bottom-card_height,card_width,card_height); // J2
        opening(j3_position[0],j3_position[1],pcb_bottom-usb_axis_height-usb_height/2,usb_width,usb_height); // J3 B.Cu
        opening(192.7673,76.2,pcb_bottom+pcb_thickness+usb_axis_height-usb_height/2,usb_width,usb_height,true); // J4 F.Cu
    }
}

if (part=="s1") shell_half(1);
if (part=="s2") in_print_orientation(2) shell_half(2);
if (part=="assembly") {
    shell_half(1);
    color("LightSteelBlue",0.45) shell_half(2);
    if (show_pcb) %color("green") pcb();
}

