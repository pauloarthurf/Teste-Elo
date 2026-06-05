// Placa 220×220 — 4 clips (2 direita + 2 esquerda)
include <hb20_clip_lib.scad>

spacing_x = 38;
spacing_z = 30;

for (mx = [0, 1])
  for (mz = [0, 1])
    translate([mx * spacing_x, 0, mz * spacing_z])
      if (mx == 0)
        clip_body();
      else
        mirror([1, 0, 0]) clip_body();
