// Clip direcionador do difusor de ar — Hyundai HB20 / HB20S (2012–2019)
// OEM similar: 974901S001SDH | envelope comercial ~30×30 mm
//
// Impressão: PETG ou ABS. Orientação: deitado (eixo Y = profundidade).
// Ajuste slat_gap conforme espessura da palheta do seu carro.

/* [Dimensões gerais] */
width = 32;           // largura X (mm)
depth = 22;           // profundidade Y frente→trás (mm)
height = 7.2;         // altura Z (mm)
wall_front = 2.0;
wall_back = 1.6;
wall_side = 1.8;

/* [Encaixe] */
slat_gap = 2.25;      // folga do canal (mm) — medir palheta
snap_ridge = 0.3;     // trava interna

/* [Variante] */
mirror_x = false;     // true = lado esquerdo do painel

/* [Acabamento] */
grip_rows = 4;
grip_cols = 6;
stud_r = 0.5;
corner_r = 2.0;
$fn = 40;

inner_w = width - 2 * wall_side;
inner_d = depth - wall_front - wall_back;
y_front = -depth / 2;
y_back = depth / 2;

module rounded_block(w, d, h, r) {
  minkowski() {
    cube([max(0.1, w - 2 * r), max(0.1, d - 2 * r), max(0.1, h - 2 * r)], center = true);
    sphere(r = r, $fn = 20);
  }
}

module grip_studs() {
  pitch_x = (width - 10) / max(1, grip_cols - 1);
  pitch_z = 2.8;
  z_base = -height / 2 + 1.6;
  y_face = y_front + wall_front / 2 + 0.02;
  for (row = [0:grip_rows - 1])
    for (col = [0:grip_cols - 1])
      translate([
        -width / 2 + 5 + col * pitch_x,
        y_face,
        z_base + row * pitch_z
      ])
        rotate([90, 0, 0])
          cylinder(r = stud_r, h = 0.4, $fn = 12);
}

module main_shell() {
  difference() {
    // envelope externo com cantos arredondados
    translate([0, 0, 0])
      rounded_block(width, depth, height, corner_r);

    // canal da palheta horizontal
    translate([0, y_front + wall_front + inner_d / 2, 0.3])
      cube([inner_w, inner_d + 0.2, slat_gap], center = true);

    // abertura inferior (clip em C — desliza na palheta)
    translate([0, y_back - wall_back - 1.8, -height / 2 + 0.2])
      cube([14, 4.5, 2.8], center = true);

    // vão traseiro superior (passagem da linkagem)
    translate([0, y_back - 4, height / 2 - 1])
      cube([14, 7, 3.5], center = true);

    // furo oval no topo (eixo da palheta vertical)
    translate([0, y_back - 2.5, height / 2 - 0.2])
      rotate([90, 0, 0])
        scale([1.5, 1, 1])
          cylinder(r = 1.0, h = 5, center = true, $fn = 28);

    // entalhes no topo (lateral)
    for (sx = [-1, 1])
      translate([sx * 8.5, y_back - 2.2, height / 2 - 0.4])
        cube([2.5, 4, 2], center = true);

    // entalhe central traseiro
    translate([0, y_back - 0.8, height / 2 + 0.2])
      cube([6, 2.5, 1.8], center = true);
  }
}

module snap_ridges() {
  for (z_off = [-0.15, 0.15])
    translate([0, y_back - wall_back - 1.5, z_off])
      rotate([90, 0, 0])
        scale([1, 1, 1])
          cylinder(r = snap_ridge, h = inner_w - 4, center = true, $fn = 20);
}

module top_hooks() {
  tab_z = height / 2 + 0.8;
  tab_y = y_back - 0.6;
  // ganchos nas extremidades (linkagem palheta vertical)
  for (sx = [-1, 1])
    translate([sx * (width / 2 - 2), tab_y, tab_z])
      difference() {
        cube([3.5, 2.2, 2.2], center = true);
        translate([0, -0.4, 0.4])
          cube([1.8, 2, 2], center = true);
      }
  // garfo central
  translate([0, tab_y - 0.5, tab_z + 0.1])
    difference() {
      cube([8, 3.5, 2.4], center = true);
      translate([0, 1, 0])
        cube([2.4, 2.2, 3], center = true);
    }
}

module bottom_hooks() {
  y = y_back - wall_back + 0.3;
  z = -height / 2 + 1.3;
  for (x = [-11, -6.5, 6.5, 11])
    translate([x, y, z])
      rotate([0, 30, 0])
        cube([2.2, 1.3, 1.1], center = true);
}

module bottom_clip_wing() {
  translate([0, y_back - wall_back - 0.2, -height / 2 + 0.9])
    difference() {
      hull() {
        translate([-5.5, 0, 0]) cube([11, 2, 1.4]);
        translate([-5.5, 1.5, 0.6]) cube([11, 1, 1]);
      }
      translate([-3.5, 0.2, -0.2])
        cube([7, 2.5, 2.2]);
    }
}

module clip_assembly() {
  difference() {
    union() {
      main_shell();
      snap_ridges();
      top_hooks();
      bottom_hooks();
      bottom_clip_wing();
      grip_studs();
    }
    translate([0, y_front - 2, -height / 2 - 1])
      rotate([35, 0, 0])
        cube([width + 4, 8, 6], center = true);
  }
}

if (mirror_x)
  mirror([1, 0, 0]) clip_assembly();
else
  clip_assembly();
