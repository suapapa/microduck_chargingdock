// Microduck Charging Dock v3 — Hood with M3 Heat-Set Insert in Rear Mounting Tongue
include <m3_hardware.scad>

hood_stl = "../orig/stl/microdock_v3s_hood.stl";

difference() {
  import(hood_stl, convexity=10);

  // Joint 4: M3 heat-set insert hole in rear tongue (enters from Z_hood = 26.34 going +Z)
  // Note: Z_hood = 26.34 faces Stage socket's countersunk front wall (Y_stage = 81.55..84.85)!
  translate([HOOD_JOINT_HOOD_X, HOOD_JOINT_HOOD_Y, 26.34])
    m3_insert_hole(insert_depth=6.5, extra_clear_depth=3.5);
}
