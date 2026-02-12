# IKEA Skadis Dishwasher Pod Storage

A parametric, two-piece container (box + snap-fit lid) that mounts on an IKEA Skadis pegboard to store dishwasher pods. Keeps pods clean, contained, and accessible near your dishwasher.

## Preview

Open `skadis_dishwasher_pod_storage.scad` in OpenSCAD and press **F5** to see a preview.

## Features

- **Container** — rounded box with Skadis pegs, sized to hold multiple pods in a configurable grid
- **Snap-fit lid** — covers the container to keep pods clean; includes snap ridges for retention
- **Grab tab** — front overhang on the lid for easy one-handed removal
- **Label recess** — shallow pocket on the lid top for a sticker or label
- **Emboss text** — optional embossed text (default: "PODS")
- **Peg-side cutaway** — lid is open on the peg side so it can be placed while the container is mounted

## Parameters

### Pod Size

| Parameter    | Default | Range | Description                 |
| ------------ | ------- | ----- | --------------------------- |
| `pod_length` | 45 mm   | 30–70 | Single pod length           |
| `pod_width`  | 35 mm   | 25–60 | Single pod width            |
| `pod_height` | 18 mm   | 10–30 | Single pod height/thickness |

### Storage Layout

| Parameter     | Default | Range | Description                     |
| ------------- | ------- | ----- | ------------------------------- |
| `pods_cols`   | 2       | 1–4   | Number of pods across (columns) |
| `pods_rows`   | 1       | 1–3   | Number of pods deep (rows)      |
| `pods_layers` | 3       | 1–6   | Number of pod layers (stacked)  |
| `clearance`   | 3 mm    | 1–8   | Clearance around pods per side  |

### Container Tuning

| Parameter  | Default | Range | Description                             |
| ---------- | ------- | ----- | --------------------------------------- |
| `wall`     | 2.4 mm  | 1.5–5 | Wall thickness                          |
| `bottom_t` | 2.4 mm  | 1.5–5 | Bottom thickness                        |
| `corner_r` | 4 mm    | 0–15  | Corner radius                           |
| `num_pegs` | 2       | 1–2   | Number of Skadis pegs                   |
| `peg_side` | 0       | 0–1   | Peg side: 0 = long side, 1 = short side |

### Lid Tuning

| Parameter       | Default | Range    | Description                            |
| --------------- | ------- | -------- | -------------------------------------- |
| `lid_t`         | 2.0 mm  | 1.2–4    | Lid thickness                          |
| `lid_lip`       | 8 mm    | 4–20     | How far the lid overlaps the container |
| `lid_clearance` | 0.3 mm  | 0.15–0.6 | Lid fit clearance per side             |
| `snap_h`        | 0.6 mm  | 0–1.5    | Snap ridge height (0 to disable)       |
| `grab_tab`      | 12 mm   | 0–25     | Grab tab length for easy removal       |

### Aesthetics

| Parameter      | Default  | Description                                   |
| -------------- | -------- | --------------------------------------------- |
| `label_recess` | 1        | Label recess on lid (0 = none, 1 = rectangle) |
| `label_depth`  | 0.8 mm   | Label recess depth                            |
| `emboss_text`  | `"PODS"` | Front emboss text (empty to disable)          |

### Layout

| Parameter     | Default | Description                                             |
| ------------- | ------- | ------------------------------------------------------- |
| `render_part` | 0       | 0 = both side-by-side, 1 = container only, 2 = lid only |
| `layout_gap`  | 15 mm   | Spacing between parts                                   |

## How to Use

1. Open `skadis_dishwasher_pod_storage.scad` in [OpenSCAD](https://openscad.org/)
2. Open the Customizer panel: **Window → Customizer**
3. Measure one of your dishwasher pods and set `pod_length`, `pod_width`, `pod_height`
4. Choose how many pods you want to store with `pods_cols`, `pods_rows`, `pods_layers`
5. Press **F5** to preview or **F6** to render

### Exporting for Printing

Export the container and lid as **separate STL files**:

1. Set `render_part = 1` → **F6** → Export STL (container)
2. Set `render_part = 2` → **F6** → Export STL (lid)

Or export both at once with `render_part = 0` if your slicer supports splitting objects.

## 3D Printing

### Print Orientation

- **Container**: Print upright (open top facing up) — no supports needed
- **Lid**: The model automatically flips the lid for printing (top plate on the bed)

### Recommended Settings

| Setting            | Value        |
| ------------------ | ------------ |
| Layer height       | 0.2 mm       |
| Infill             | 20–30%       |
| Perimeters / walls | 3            |
| Supports           | Not required |
| Material           | PLA or PETG  |

### Tips

- If the lid is too tight or loose, adjust `lid_clearance` in 0.05 mm increments
- If snap ridges are too stiff, reduce `snap_h`
- For heavier loads, use `num_pegs = 2` and `wall = 3` or higher
- Mount near your dishwasher for easy access to pods
