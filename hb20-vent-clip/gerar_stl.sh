#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
openscad -o hb20_clip_difusor.stl hb20_clip_difusor.scad
openscad -D 'mirror_x=true' -o hb20_clip_difusor_esquerdo.stl hb20_clip_difusor.scad
echo "Gerado:"
ls -lh *.stl
