// Microduck Charging Dock v3 — Front Body with M3 Heat-Set Bosses & C04 Countersunk Mount
include <m3_hardware.scad>

front_stl = "../orig/stl/microdock_v3s_front_body.stl";

difference() {
  union() {
    // Base front_body with old 5 dome friction/glue blocks cleanly removed
    difference() {
      import(front_stl, convexity=10);

      // Remove old 5 glue blocks (Z = 3.01 .. 10.0) without touching outer perimeter lip
      translate([209.5, 128.5, 3.01]) cube([11.0,  4.8, 7.5]); // Top
      translate([114.5,  44.0, 3.01]) cube([11.0,  4.5, 7.5]); // Left
      translate([114.5, 207.5, 3.01]) cube([11.0,  4.5, 7.5]); // Right
      translate([ 30.5,  82.8, 3.01]) cube([11.0,  4.8, 7.5]); // Bot-L
      translate([ 30.5, 168.4, 3.01]) cube([11.0,  4.8, 7.5]); // Bot-R
    }

    // 1. Joint 1 (Base <-> Front Body): 3x 9.0mm thick heat-set boss ribs on bottom tenon
    //    Spans X_fb = BASE_TENON_MIN_X..19.0 (9.0..19.0 = 10.0mm), Z_fb = 0.0..9.0, width 10.0mm in Y
    //    Leaves 3.0mm solid wall all around each Ø4.0 M3 heat-set insert centered at X_fb = 14.0!
    for (dy = BASE_BOSS_Y_REL) {
      yc = 128.0 + dy;
      translate([BASE_TENON_MIN_X, yc - 5.0, 0.0])
        cube([19.0 - BASE_TENON_MIN_X, 10.0, 9.0]);
      // Stops cleanly at X_fb = 19.0 to preserve full 0.5mm clearance below dome_flat rim (X_fb = 19.5)
    }

    // 2. Joint 2 (Front Body <-> Flat Dome): 5x sturdy Ø9.0 mm M3 heat-set insert bosses
    //    Rise from Z_fb = 3.0 to FB_DOME_BOSS_TOP (19.5 mm), with reinforced base collar
    for (pt = DOME_SCREWS_FB) {
      translate([pt[0], pt[1], 2.9]) {
        cylinder(d = M3_BOSS_OD, h = FB_DOME_BOSS_TOP - 2.9);
        // 1.5 mm base fillet collar for extra root strength
        cylinder(d1 = M3_BOSS_OD + 2.4, d2 = M3_BOSS_OD, h = 2.0);
      }
    }

    // 3. Joint 3 (Front Body C04 <-> Spring Stage): Reinforce C04 -Y wall into wide-open 39mm center space
    //    Original -Y wall: X=[134.5,145.5], Y=[146.3,148.8] (2.5mm), Z=[3.0,15.0]
    //    Reinforced to Y=[145.4,148.8] (3.4mm thick), Z=[3.0,15.5].
    //    Original +Y wall stays UNTOUCHED at Y=157.7 so right hanging blade keeps full clearance at max UP+LEFT!
    translate([134.5, 145.4, 3.0])
      cube([11.0, 3.4, 12.5]);

    // 4. Fill deep 60.3 x 60.3 x 1.6 mm printed-tag pocket (X=174.85..235.15, Y=97.85..158.15, Z=0..1.601)
    //    flush with the Z=0 front face so sticker tag attaches flat and front_body prints support-free!
    translate([174.75, 97.75, 0.0])
      cube([60.50, 60.50, 1.80]);
  }

  // --- Cutouts ---

  // 1. Joint 1: 3x vertical M3 heat-set insert holes entering back of tenon bosses (Z_fb = 9.0 -> -Z)
  //    6.5 mm Ø4.0 insert hole (Z_fb = 2.5..9.0 -> leaves 2.5 mm solid front skin!).
  //    Prints 100% vertically with zero overhangs and aligns with Base rear guide-wall screws at Z_base=14.0!
  for (dy = BASE_BOSS_Y_REL) {
    yc = 128.0 + dy;
    translate([BASE_SCREW_Z, yc, 9.0])
      rotate([180, 0, 0])
        m3_insert_hole(insert_depth=6.5, extra_clear_depth=0.0);
  }

  // 1b. Trim bottom 6.0 mm of left tenon (X_fb < BASE_TENON_MIN_X = 9.0)
  //     Reduces total length from 250.0 mm to 244.0 mm so Prusa MK3S (250x210 mm bed) slices cleanly
  //     with skirt & build-plate supports, while leaving the entire egg shell & Flat Dome interface (X >= 19.5) intact!
  translate([-1.0, 0.0, -1.0])
    cube([BASE_TENON_MIN_X + 1.0, 260.0, 25.0]);

  // 2. Joint 2: 5x M3 heat-set insert holes entering from top of dome bosses (Z_fb = 19.5 -> -Z)
  //    6.5 mm Ø4.0 insert zone + 1.5 mm Ø3.4 screw-tip clearance (supports M3x12 & M3x14!)
  for (pt = DOME_SCREWS_FB) {
    translate([pt[0], pt[1], FB_DOME_BOSS_TOP])
      rotate([180, 0, 0])
        m3_insert_hole(insert_depth=6.5, extra_clear_depth=1.5);
  }

  // 3. Joint 3 (C04): Flat-seat Ø3.4mm clearance hole for regular M3 screw (SHCS / Pan / Button head)
  //    Enters from wide-open -Y side (Y_fb = 145.4 -> +Y, 38.4mm open space; 3.4mm solid wall).
  //    Both M3x10 (tip at 155.4) and M3x12 (tip at 157.4) stay safely inside +Y wall (157.70mm)!
  translate([STAGE_ANCHOR_FB_X, 145.3, STAGE_ANCHOR_FB_Z])
    rotate([-90, 0, 0])
      cylinder(d = M3_CLEAR_D, h = 3.8);
  translate([STAGE_ANCHOR_FB_X, 154.9, STAGE_ANCHOR_FB_Z])
    rotate([-90, 0, 0])
      cylinder(d = 3.8, h = 2.9);

  // 4. Shallow 60.4 x 60.4 mm AprilTag sticker guide groove on front face (Z = 0..0.25 mm, width 1.0 mm)
  //    Centered at original tag position (X=205.0, Y=128.0); leaves a crisp 1-layer (0.20 mm) alignment border
  //    matching microdock_v3s_tag.pdf (60x60 mm) with ZERO bridging warnings and ZERO supports needed!
  translate([205.0, 128.0, -0.01])
    linear_extrude(height = 0.26)
      difference() {
        square([60.4, 60.4], center=true);
        square([58.4, 58.4], center=true);
      }
}
