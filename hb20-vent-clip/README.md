# Clip direcionador difusor — Hyundai HB20

Modelo 3D baseado em:
- Ref. OEM **974901S001SDH** / DF140
- Medida comercial **30×30 mm** (Autorizada Peças, Center Parts)
- Fotos e anatomia do clip (face 30×23 mm, espessura 7 mm, canal palheta ~2 mm)
- Palhetas automotivas PP: **1,8–2,2 mm** (faixa típica Hyundai/Kia)

## Arquivos STL

| Arquivo | Uso |
|---------|-----|
| `hb20_clip_difusor.stl` | 1 peça — lado direito |
| `hb20_clip_difusor_esquerdo.stl` | 1 peça — espelhada |
| `hb20_clip_kit_4x.stl` | 4 peças na mesma placa (Ender 220×220) |

## Ender 3 V3 SE — PLA

| Parâmetro | Valor |
|-----------|--------|
| Material | PLA |
| Bico | 0,4 mm |
| Camada | 0,2 mm |
| Preenchimento | 35 % |
| Perímetros | 3 |
| Suporte | Não (imprimir **deitado**, eixo Y para cima) |
| Temperatura bico | 200–210 °C |
| Mesa | 60 °C |
| Velocidade | 50 mm/s externo, 80 mm/s interno |
| Brim | 4–6 mm (opcional, melhora aderência) |

**Orientação:** deite a peça com a **face de pegada** (pinos) para **cima** ou para a mesa — ambos funcionam; para cima preserva melhor os pinos.

**Aviso PLA:** no verão o calor do painel pode amolecer o PLA. Se deformar, reimprima em PETG (mesmas configurações, 230 °C / 80 °C mesa).

## Ajuste fino

No OpenSCAD (`hb20_clip_difusor.scad`):
- `slat_gap` — padrão **2,05 mm** (apertado: 1,95 | folgado: 2,15)
- `snap_bead` — trava interna (padrão 0,28)

Regenerar: `./gerar_stl.sh`

## Instalação

1. Encaixe por baixo na **palheta horizontal central** do difusor.
2. Deslize até o **garfo superior** pegar na palheta vertical.
3. O carro usa **4 clips** (centrais + laterais).
