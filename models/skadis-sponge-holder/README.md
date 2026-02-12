# IKEA Skadis Sponge Holder

A parametric, two-piece sponge holder (basket + ribbed spacer) that mounts on an IKEA Skadis pegboard. The spacer lifts the sponge off the bottom for airflow and drainage, helping it dry faster.

## Preview

Open `skadis_sponge_holder.scad` in OpenSCAD and press **F5** to see a preview.

## Features

- **Holder basket** — solid-walled rounded box with Skadis pegs, sized to your sponge
- **Ribbed spacer insert** — drop-in grid of ribs that lifts the sponge for airflow and drainage
- **Drainage holes** — alternating pattern of holes through the spacer base
- **Perimeter frame** — spacer has a raised frame to keep the sponge centered
- **Cross + longitudinal ribs** — configurable rib count for optimal support

## Parameters

### Sponge Size

| Parameter       | Default | Range  | Description             |
| --------------- | ------- | ------ | ----------------------- |
| `sponge_length` | 120 mm  | 60–200 | Sponge length           |
| `sponge_width`  | 70 mm   | 40–120 | Sponge width            |
| `sponge_height` | 30 mm   | 15–80  | Sponge height/thickness |

### Holder Tuning

| Parameter   | Default | Range | Description                                    |
| ----------- | ------- | ----- | ---------------------------------------------- |
| `wall`      | 2.4 mm  | 1.5–5 | Wall thickness                                 |
| `clearance` | 2 mm    | 0–8   | Clearance around sponge per side               |
| `corner_r`  | 5 mm    | 0–15  | Corner radius                                  |
| `bottom_t`  | 2.4 mm  | 1.5–5 | Bottom thickness                               |
| `num_pegs`  | 2       | 1–2   | Number of Skadis pegs                          |
| `peg_side`  | 0       | 0–1   | Peg side: 0 = long side (back), 1 = short side |

### Spacer Tuning

| Parameter          | Default | Range | Description                           |
| ------------------ | ------- | ----- | ------------------------------------- |
| `spacer_rib_h`     | 6 mm    | 3–15  | Rib height (how far sponge is lifted) |
| `spacer_rib_w`     | 3 mm    | 2–6   | Rib width                             |
| `spacer_ribs_n`    | 5       | 3–10  | Number of cross ribs (lengthwise)     |
| `spacer_base_t`    | 1.6 mm  | 1–4   | Spacer base thickness                 |
| `spacer_drain_d`   | 6 mm    | 3–12  | Drainage hole diameter                |
| `spacer_drain_n`   | 3       | 1–8   | Number of drain holes per row         |
| `spacer_clearance` | 0.4 mm  | 0.2–1 | Spacer fit clearance per side         |

### Layout

| Parameter     | Default | Description                                             |
| ------------- | ------- | ------------------------------------------------------- |
| `render_part` | 0       | 0 = both side-by-side, 1 = holder only, 2 = spacer only |
| `layout_gap`  | 15 mm   | Spacing between parts                                   |

## How to Use

1. Open `skadis_sponge_holder.scad` in [OpenSCAD](https://openscad.org/)
2. Open the Customizer panel: **Window → Customizer**
3. Measure your sponge and set `sponge_length`, `sponge_width`, `sponge_height`
4. Adjust holder and spacer parameters as needed
5. Press **F5** to preview or **F6** to render

### Exporting for Printing

Export the holder and spacer as **separate STL files**:

1. Set `render_part = 1` → **F6** → Export STL (holder)
2. Set `render_part = 2` → **F6** → Export STL (spacer)

Or export both at once with `render_part = 0`.

## 3D Printing

### Print Orientation

- **Holder**: Print upright (open top facing up) — no supports needed
- **Spacer**: Print with ribs facing up — no supports needed

### Recommended Settings

| Setting            | Value                               |
| ------------------ | ----------------------------------- |
| Layer height       | 0.2 mm                              |
| Infill             | 20–30%                              |
| Perimeters / walls | 3                                   |
| Supports           | Not required                        |
| Material           | PETG recommended (water resistance) |

### Tips

- **PETG** is strongly recommended over PLA for wet environments (kitchen sink)
- If the spacer is too tight in the holder, increase `spacer_clearance` by 0.1 mm
- For heavy/large sponges, increase `spacer_ribs_n` for more support
- Use `num_pegs = 2` for stability — the sponge adds weight when wet
- The spacer drops in and out for easy cleaning
