// Shared M3 Countersunk Screw (DIN 7991) + M3 Heat-Set Insert dimensions & joint coordinates
// Designed so ALL 4 joints (10 fasteners total) use a single screw size: M3 x 12 mm countersunk
// and a single heat-set insert size: M3 brass insert (OD 4.6-5.0 mm, L 4.0-5.0 mm; L5.7 fits Base/Dome/Hood).

$fn = 48;

// --- Standard M3 Countersunk Screw (DIN 7991 / ISO 10642) ---
M3_CLEAR_D    = 3.4;   // Through-hole clearance diameter
M3_CSK_D      = 6.6;   // 90 deg countersink outer diameter (DIN 7991 head max 6.0mm + 0.6mm clearance)
M3_CSK_DEPTH  = (M3_CSK_D - M3_CLEAR_D) / 2; // 1.6 mm exact 45-degree cone height
M3_CSK_SINK   = 0.2;   // Sub-flush recess so head never protrudes

// --- Standard M3 Heat-Set Insert (OD 4.6-5.0 mm, L 4.0-5.7 mm) ---
M3_INS_D      = 4.0;   // Heat-set pilot hole diameter
M3_INS_LEAD_D = 4.6;   // Lead-in chamfer diameter for easy alignment
M3_INS_LEAD_H = 0.6;   // Lead-in chamfer depth
M3_BOSS_OD    = 9.0;   // Boss outer diameter (>= 2.5 mm radial wall around Ø4.0 hole)

// --- Joint 1: Base <-> Front Body (3x Regular M3x10~12 horizontal through rear guide wall) ---
// Coordinates in Front Body frame: X_fb = 14.0, Y_fb = [-28, 0, +28] + 128.0 = [100, 128, 156]
// Mapping to Base frame: X_base = 60.50 - Z_fb, Y_base = Y_fb + 2.00, Z_base = X_fb
// Tenon bottom trimmed 6.0 mm (X_fb = 3.0 -> 9.0) so Front Body is 244.0 mm long and fits Prusa MK3S 250 mm bed
// with skirt & build-plate supports, while keeping 10.0 mm tenon depth (3.0 mm wall all around M3 inserts).
BASE_BOSS_Y_REL  = [-28.0, 0.0, 28.0];
BASE_TENON_MIN_X = 9.0;   // Shortened tenon bottom (X_fb = 9.0..19.0 = 10.0 mm) & raised Base slot floor (Z_base = 9.0)
BASE_SCREW_Z     = 14.0;  // Center of 9.0..19.0 tenon (3.3 mm wall above hole; 2.5 mm head clearance below Flat Dome Z=19.5)
BASE_REAR_WALL_X = 45.70; // 5.50mm solid rear wall (45.70..51.20) -> fits both regular M3x10 & M3x12!

// --- Joint 2: Front Body <-> Flat Dome (5x M3x12 CSK) ---
// Dome depth = 24.0 mm (plate 3.0 mm -> 21.0 mm cavity, clears Stage/Front_Body at Z_fb=20.5 by 3.5 mm!)
// Seating plane: Dome rim Z_df = 24.0 contacts Front Body shelf Z_fb = 3.0 -> Z_fb = 27.0 - Z_df
DOME_PLATE_T     = 3.0;
DOME_TOTAL_H     = 24.0;
FB_DOME_BOSS_TOP = 19.5;  // Front Body bosses rise Z_fb = 3.0 .. 19.5 (16.5 mm tall)
DOME_STANDOFF_H  = (DOME_TOTAL_H + 3.0) - FB_DOME_BOSS_TOP - 0.2; // 7.3 mm (0.2 mm clamping gap)
// 5 symmetric boss positions in Front Body (X_fb, Y_fb)
DOME_SCREWS_FB = [
  [215.0, 128.0],  // Top
  [120.0,  54.5],  // Mid-Left
  [120.0, 201.5],  // Mid-Right
  [ 36.0,  86.0],  // Bot-Left
  [ 36.0, 170.0]   // Bot-Right
];

// --- Joint 3: Front Body (C04) <-> Spring Stage (1x M3x12 CSK) ---
STAGE_ANCHOR_FB_X = 139.50;
STAGE_ANCHOR_FB_Z = 11.00;

// --- Joint 4: Spring Stage <-> Hood (1x M3x12 CSK) ---
HOOD_JOINT_STAGE_X = 128.00;
HOOD_JOINT_STAGE_Z = 8.50;
HOOD_JOINT_HOOD_X  = 75.654;
HOOD_JOINT_HOOD_Y  = 128.00;

// Cutout: Flush M3 90-degree countersunk hole starting at Z=0 going in +Z
module m3_csk_hole(total_len, sink=M3_CSK_SINK) {
  translate([0, 0, -0.05])
    cylinder(d = M3_CSK_D, h = sink + 0.05);
  translate([0, 0, sink])
    cylinder(d1 = M3_CSK_D, d2 = M3_CLEAR_D, h = M3_CSK_DEPTH);
  translate([0, 0, sink + M3_CSK_DEPTH - 0.01])
    cylinder(d = M3_CLEAR_D, h = total_len - (sink + M3_CSK_DEPTH) + 0.1);
}

// Cutout: M3 heat-set insert pilot hole starting at Z=0 going in +Z
// Optional extra_clear_depth extends a Ø3.4mm screw-tip clearance deeper than insert_depth
module m3_insert_hole(insert_depth=7.0, extra_clear_depth=0.0) {
  translate([0, 0, -0.05])
    cylinder(d1 = M3_INS_LEAD_D, d2 = M3_INS_D, h = M3_INS_LEAD_H + 0.05);
  translate([0, 0, M3_INS_LEAD_H - 0.01])
    cylinder(d = M3_INS_D, h = insert_depth - M3_INS_LEAD_H + 0.02);
  if (extra_clear_depth > 0) {
    translate([0, 0, insert_depth - 0.01])
      cylinder(d = M3_CLEAR_D, h = extra_clear_depth + 0.02);
  }
}
