// Microduck Charging Dock v3 — Base with 3x Rear Horizontal M3 Mounts & 20mm Double-Sided Tape Channels
// - Screws enter horizontally from the rear of the guide wall (Z = 14.0 mm) using regular M3x10~12 screws
//   -> Front Body can be unbolted and lifted out WITHOUT peeling Base off the floor!
// - Slot floor raised to Z = 9.0 mm (BASE_TENON_MIN_X) so the shortened 10.0 mm tenon seats at exact original height.
// - Flat bottom (Z = 0) stays 100% solid & smooth with two 21 x 160 x 0.6 mm channels for 20x1 mm tape.
include <m3_hardware.scad>

base_stl = "../orig/stl/microdock_v3s_base.stl";

difference() {
  union() {
    import(base_stl, convexity=6);

    // Local rear guide-wall reinforcement pads behind the 3 tenon boss pockets
    // Spans X_base = 45.70 .. 54.50 -> leaves 5.50 mm solid wall behind X_base = 51.20 pocket
    for (dy = BASE_BOSS_Y_REL) {
      yc = 130.0 + dy;
      translate([BASE_REAR_WALL_X, yc - 8.5, 3.0])
        cube([54.50 - BASE_REAR_WALL_X, 17.0, 16.0]);
    }

    // Raise slot floor from Z = 3.0 to BASE_TENON_MIN_X (9.0 mm) to match shortened front_body tenon
    // Keeps assembled Front Body / Flat Dome / Stage height 100% identical to original & stiffens Base socket!
    translate([54.20, 74.0, 2.9])
      cube([6.60, 112.0, BASE_TENON_MIN_X - 2.9]);
  }

  // 1. Widen slot Y ends slightly (+0.3mm each end) above raised floor so front_body tenon slides in smoothly
  translate([54.30, 74.3, BASE_TENON_MIN_X])
    cube([6.40, 111.4, 19.5 - BASE_TENON_MIN_X]);

  // 2. 3 matching pockets in base rear socket wall for front_body's 9.0mm thick heat-set bosses
  //    Front_body boss spans Z_fb = 0..9.0 -> X_base = 51.50..60.50 (pocket X = 51.20..54.60, Y width = 10.6 mm)
  for (dy = BASE_BOSS_Y_REL) {
    yc = 130.0 + dy;
    translate([51.20, yc - 5.3, BASE_TENON_MIN_X])
      cube([3.50, 10.6, 19.5 - BASE_TENON_MIN_X]);
  }

  // 3. 3x horizontal flat-seat Ø3.4mm clearance holes entering rear guide wall (X_base = 45.70 -> +X)
  //    Centered at Z = BASE_SCREW_Z (14.0 mm) -> 3.3 mm solid wall above hole & 2.5 mm head clearance below Flat Dome!
  //    Fits regular M3x10 (4.2mm engagement) & M3x12 (6.2mm engagement, 2.8mm front skin left on Front Body!)
  for (dy = BASE_BOSS_Y_REL) {
    yc = 130.0 + dy;
    translate([BASE_REAR_WALL_X - 0.1, yc, BASE_SCREW_Z])
      rotate([0, 90, 0])
        cylinder(d = M3_CLEAR_D, h = 6.0);
  }

  // 4. 2x recessed channels on flat bottom (Z = 0) for 20 mm wide x 1.0 mm thick double-sided tape
  //    Width = 21.0 mm (+1.0 mm alignment clearance), Length = 160.0 mm (Y = 50..210, clears R=25 corners),
  //    Depth = 0.6 mm (leaves 0.4 mm tape proud for firm floor grip & 2.4 mm solid ceiling).
  for (x0 = [68.0, 160.0]) {
    translate([x0, 50.0, -0.05])
      cube([21.0, 160.0, 0.65]);
  }
}
