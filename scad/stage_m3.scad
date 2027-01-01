// Microduck Charging Dock v3 — Spring Stage with M3 Heat-Set Anchor & M3 Countersunk Hood Socket
include <m3_hardware.scad>

stage_stl = "../orig/stl/microdock_v3s_stage.stl";

difference() {
  union() {
    import(stage_stl, convexity=8);

    // Joint 4: Thicken hood-socket front wall by 0.45 mm outward (Y = 81.55..82.05) -> 3.30 mm total wall
    // Leaves 3.05 mm clearance to Front Body rectangular opening (zero interference with spring travel!)
    translate([116.0, 81.55, 0.0])
      cube([24.0, 0.50, 16.0]);
  }

  // Joint 3: M3 heat-set insert hole in Stage anchor block (6.0 mm thick, X = 149.0 -> 155.0)
  // Centered at Y = 154.50, Z = 9.50 (matches Front Body C04 at X_fb = 139.50, Z_fb = 11.00!)
  // Enters from X_stage = 149.0 (faces C04 -Y wall where M3 screw enters through wide-open 38.4mm window!)
  translate([149.0, 154.50, 9.50])
    rotate([0, 90, 0])
      m3_insert_hole(insert_depth=6.2, extra_clear_depth=0.0);

  // Joint 4: Flat-seat Ø3.4mm clearance hole for regular M3 screw (SHCS / Pan / Button head)
  // Wall thickness = 3.30mm + Hood tongue 9.80mm = 13.10mm -> fits both regular M3x10 & M3x12 cleanly!
  translate([HOOD_JOINT_STAGE_X, 81.45, HOOD_JOINT_STAGE_Z])
    rotate([-90, 0, 0])
      cylinder(d = M3_CLEAR_D, h = 3.8);
}
