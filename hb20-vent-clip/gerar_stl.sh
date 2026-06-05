#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# STL binário (menor, melhor para fatiador)
openscad --export-format=binstl -o hb20_clip_difusor.stl hb20_clip_difusor.scad
openscad --export-format=binstl -o hb20_clip_difusor_esquerdo.stl hb20_clip_difusor_esquerdo_render.scad
openscad --export-format=binstl -o hb20_clip_kit_4x.stl hb20_clip_placa_4x.scad

echo "Arquivos gerados:"
ls -lh *.stl
