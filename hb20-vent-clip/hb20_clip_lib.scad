// Clip direcionador difusor HB20 — biblioteca de geometria
// Ref. OEM: 974901S001SDH | Mercado: 30×30 mm (DF140)

/* [Face visível no difusor] */
face_w = 30.0;
face_h = 23.0;
body_y = 7.0;

/* [Paredes e canal] */
wall_front = 2.1;
wall_back = 1.5;
wall_side = 1.7;
slat_gap = 2.05;
snap_bead = 0.28;

/* [Detalhes] */
grip_rows = 4;
grip_cols = 5;
stud_r = 0.48;
corner_r = 1.8;
$fn = 48;

x0 = -face_w / 2;
z0 = -face_h / 2;
y_front = -body_y / 2;
y_back = body_y / 2;
inner_x = face_w - 2 * wall_side;
inner_y = body_y - wall_front - wall_back;

module rounded_prism(wx, wy, wz, r) {
  minkowski() {
    cube([max(0.1, wx - 2 * r), max(0.1, wy - 2 * r), max(0.1, wz - 2 * r)], center = true);
    sphere(r = r, $fn = 22);
  }
}

module front_face_solid() {
  translate([0, y_front + wall_front / 2, 0])
    scale([1, 0.35, 1])
      rounded_prism(face_w, wall_front + 0.2, face_h, corner_r);
}

module outer_envelope() {
  rounded_prism(face_w, body_y, face_h, corner_r);
}

module grip_knurl() {
  usable_w = face_w - 8;
  usable_h = face_h * 0.55;
  pitch_x = usable_w / max(1, grip_cols - 1);
  pitch_z = usable_h / max(1, grip_rows - 1);
  z_start = z0 + 2.2;
  y_out = y_front + 0.02;
  for (row = [0:grip_rows - 1])
    for (col = [0:grip_cols - 1])
      translate([x0 + 4 + col * pitch_x, y_out, z_start + row * pitch_z])
        rotate([90, 0, 0])
          cylinder(r = stud_r, h = 0.42, $fn = 14);
}

module shell_cavity() {
  translate([0, y_front + wall_front + inner_y / 2, z0 + face_h * 0.42])
    cube([inner_x, inner_y + 0.12, 4.2], center = true);

  translate([0, y_back - 1.2, z0 + 2.8])
    cube([12.5, 3.8, 5.5], center = true);

  translate([0, y_back - 2.8, z0 + face_h - 5])
    cube([13, 5.5, 7], center = true);

  translate([0, y_back - 1.6, z0 + face_h - 2.2])
    rotate([90, 0, 0])
      scale([1.55, 1, 1])
        cylinder(r = 0.95, h = 5, center = true, $fn = 32);

  for (sx = [-1, 1])
    translate([sx * 7.8, y_back - 1.4, z0 + face_h - 2.5])
      cube([2.2, 3.8, 2.0], center = true);

  translate([0, y_back - 0.5, z0 + face_h - 1.2])
    cube([5.5, 2.2, 1.6], center = true);

  translate([0, y_back - 0.2, z0 + face_h - 3.8])
    cube([4.5, 1.8, 2.5], center = true);
}

module internal_snap() {
  y_snap = y_back - wall_back - 1.1;
  for (z = [-0.2, 0.2])
    translate([0, y_snap, z])
      rotate([90, 0, 0])
        cylinder(r = snap_bead, h = inner_x - 5, center = true, $fn = 24);
}

module top_end_hooks() {
  z = z0 + face_h - 0.5;
  y = y_back - 0.4;
  for (sx = [-1, 1])
    translate([sx * (face_w / 2 - 1.6), y, z])
      difference() {
        cube([3.2, 2.0, 2.6], center = true);
        translate([0, -0.35, 0.5])
          cube([1.6, 1.8, 2.2], center = true);
      }
}

module top_center_fork() {
  z = z0 + face_h - 0.3;
  y = y_back - 0.9;
  difference() {
    translate([0, y, z])
      cube([7.5, 3.2, 2.8], center = true);
    translate([0, y + 0.9, z])
      cube([2.3, 2.4, 3.5], center = true);
  }
}

module bottom_side_tabs() {
  y = y_back - wall_back + 0.15;
  z = z0 + 2.0;
  for (x = [-10.5, -6.2, 6.2, 10.5])
    translate([x, y, z])
      rotate([0, 28, 0])
        cube([2.0, 1.2, 1.0], center = true);
}

module bottom_c_clip() {
  translate([0, y_back - wall_back - 0.15, z0 + 2.2])
    difference() {
      hull() {
        translate([-5.0, 0, 0]) cube([10, 1.9, 1.3]);
        translate([-5.0, 1.4, 0.55]) cube([10, 0.9, 0.9]);
      }
      translate([-3.2, 0.15, -0.15])
        cube([6.4, 2.3, 2.0]);
    }
}

module clip_body() {
  difference() {
    union() {
      intersection() {
        outer_envelope();
        union() {
          outer_envelope();
          front_face_solid();
        }
      }
      bottom_c_clip();
      bottom_side_tabs();
      top_end_hooks();
      top_center_fork();
      internal_snap();
      grip_knurl();
    }
    shell_cavity();
    translate([0, y_front - 1.5, z0 + 1.5])
      rotate([32, 0, 0])
        cube([face_w + 4, 7, 8], center = true);
  }
}
