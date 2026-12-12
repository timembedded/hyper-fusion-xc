// Reusable MSX enclosure in mm. Select s1 or s2 to export one shell.
part = "assembly"; // [assembly,s1,s2]

module reference_half(n) {
    if (n == 1) import("hyper-fusion-case-s1.stl");
    else translate([-90,1,0]) import("hyper-fusion-case-s2.stl");
}

// Extend an intact rear wall cross section across the original opening.
// This preserves each shell's wall thickness and overlapping joint profile.
module restore_rear_wall(n, sample_y, start_y, end_y, bottom, top) {
    translate([0,end_y,0]) rotate([90,0,0])
        linear_extrude(end_y-start_y)
            intersection() {
                translate([-84.01,bottom]) square([3.51,top-bottom]);
                projection(cut=true)
                    rotate([-90,0,0]) translate([0,-sample_y,0])
                        reference_half(n);
            }
}

module base_half(n) {
    union() {
        reference_half(n);
        // CF slot in the recessed section of the rear wall.
        restore_rear_wall(n,21,-29.65,17.65,3.9,9.15);
        // The original jack spans the transition to the recessed outer wall.
        restore_rear_wall(n,-60,-58.65,-53,6.85,16.05);
        restore_rear_wall(n,-47,-53,-49.4,6.85,16.05);
    }
}

module in_print_orientation(n) {
    if (n == 1) children();
    else translate([0,0,16.95]) rotate([180,0,0]) children();
}

if (part == "assembly") {
    base_half(1);
    color("LightSteelBlue",0.45) base_half(2);
} else if (part == "s1") in_print_orientation(1) base_half(1);
else if (part == "s2") in_print_orientation(2) base_half(2);
