# Clip direcionador do difusor — Hyundai HB20

Modelo 3D paramétrico do **clip direcionador de ar** do painel HB20 / HB20S (2012–2019), compatível com peça de reposição ~30×30 mm (ref. **974901S001SDH**).

## Arquivos

| Arquivo | Descrição |
|---------|-----------|
| `hb20_clip_difusor.scad` | Fonte OpenSCAD (editável no Customizer) |
| `hb20_clip_difusor.stl` | Versão padrão (lado direito / espelho no fatiador) |
| `hb20_clip_difusor_esquerdo.stl` | Versão espelhada (`mirror_x=true`) |
| `gerar_stl.sh` | Regenera os dois STL |

## Impressão 3D

1. **Material:** PETG ou ABS (evite PLA comum — calor do painel deforma).
2. **Orientação:** deite a peça de lado (eixo **Y** = profundidade), face de pegada para cima se possível.
3. **Camadas:** 0,2 mm; preenchimento 30–40 %; 3 perímetros.
4. **Suportes:** geralmente **não** são necessários; ative só se o garfo superior falhar.
5. **Quantidade:** o carro usa **4 clips** (2 centrais + 2 laterais). Imprima 2× cada variante ou espelhe no fatiador.

### Ajuste de encaixe

Abra `hb20_clip_difusor.scad` no OpenSCAD e altere:

- `slat_gap` — espessura do canal (padrão **2,25 mm**). Se ficar folgado, diminua 0,1 mm; se não encaixar, aumente.
- `snap_ridge` — trava interna (padrão **0,3 mm**).

Regenere: `./gerar_stl.sh`

## Instalação no carro

1. Deslize o clip pela **palheta horizontal central** do difusor.
2. O **garfo superior** deve abraçar a palheta vertical de trás.
3. Empurre até o clique das abas inferiores.

## Editar o modelo

```bash
sudo apt install openscad   # se necessário
openscad hb20_clip_difusor.scad
./gerar_stl.sh
```

## Licença

Modelo criado para uso pessoal / reposição. Não é peça oficial Hyundai.
