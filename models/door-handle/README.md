# Parametric Door Handle (Lever Style)

A fully parametric, 3D-printable door handle with lever, boss, rose plate, and spindle hole — all configurable through OpenSCAD's Customizer.

## Preview

Open `door_handle.scad` in OpenSCAD and press **F5** to see a preview.

## Features

- Ergonomic lever with configurable curvature, tip style, and optional finger grooves
- Cylindrical boss with fillet transition to the lever
- Round or rectangular rose plate with decorative recess
- Square or round spindle hole
- Countersunk mounting screw holes
- Print-ready orientation (rose plate flat on the build plate)

## Parameters

### Handle Lever

| Parameter             | Default   | Description                                 |
| --------------------- | --------- | ------------------------------------------- |
| `handle_length`       | 120 mm    | Length of the lever                         |
| `handle_width`        | 18 mm     | Width of the lever bar                      |
| `handle_height`       | 14 mm     | Height/thickness of the lever bar           |
| `handle_curve_radius` | 200 mm    | Curvature radius (larger = straighter)      |
| `handle_tip_style`    | `"round"` | Tip style: `"round"`, `"flat"`, or `"bulb"` |
| `handle_return_angle` | 8°        | Slight upward return angle at tip           |

### Grip Comfort

| Parameter             | Default | Description               |
| --------------------- | ------- | ------------------------- |
| `grip_top_radius`     | 3 mm    | Top edge rounding         |
| `grip_bottom_radius`  | 2 mm    | Bottom edge rounding      |
| `finger_grooves`      | `false` | Add subtle finger grooves |
| `finger_groove_count` | 4       | Number of finger grooves  |
| `finger_groove_depth` | 0.8 mm  | Depth of finger grooves   |

### Neck / Boss

| Parameter       | Default | Description                                   |
| --------------- | ------- | --------------------------------------------- |
| `boss_diameter` | 30 mm   | Diameter of the boss connecting lever to rose |
| `boss_height`   | 16 mm   | Projection of boss from rose                  |
| `boss_fillet`   | 4 mm    | Fillet radius at boss-to-lever transition     |

### Rose Plate

| Parameter          | Default   | Description                             |
| ------------------ | --------- | --------------------------------------- |
| `rose_shape`       | `"round"` | `"round"` or `"rectangular"`            |
| `rose_diameter`    | 52 mm     | Diameter (round) or width (rectangular) |
| `rose_rect_height` | 140 mm    | Height for rectangular rose             |
| `rose_thickness`   | 8 mm      | Thickness of the rose plate             |
| `rose_edge_radius` | 2 mm      | Edge rounding on the rose               |
| `rose_recess`      | 1 mm      | Decorative recess ring depth            |

### Spindle Hole

| Parameter       | Default    | Description                          |
| --------------- | ---------- | ------------------------------------ |
| `spindle_shape` | `"square"` | `"square"` or `"round"`              |
| `spindle_size`  | 8 mm       | Spindle hole size (side or diameter) |
| `spindle_depth` | 30 mm      | Depth of spindle hole                |

### Mounting

| Parameter                 | Default | Description                            |
| ------------------------- | ------- | -------------------------------------- |
| `mount_screw_diameter`    | 4.2 mm  | Mounting screw hole diameter           |
| `mount_screw_count`       | 2       | Number of mounting screws              |
| `mount_screw_spacing`     | 38 mm   | Spacing between screws (vertical axis) |
| `mount_countersink`       | `true`  | Countersink the screw holes            |
| `mount_countersink_dia`   | 8 mm    | Countersink diameter                   |
| `mount_countersink_depth` | 3 mm    | Countersink depth                      |

## How to Use

1. Open `door_handle.scad` in [OpenSCAD](https://openscad.org/)
2. Open the Customizer panel: **Window → Customizer**
3. Adjust parameters to match your door hardware (spindle size, screw spacing, etc.)
4. Press **F5** to preview or **F6** to render
5. Export as STL: **File → Export → Export as STL**

## 3D Printing

### Print Orientation

Print with the **rose plate flat on the build plate** (default orientation). This ensures:
- The rose plate has a smooth, flat surface
- The lever prints with good layer adhesion
- Minimal support material needed

### Recommended Settings

| Setting            | Value                                |
| ------------------ | ------------------------------------ |
| Layer height       | 0.2 mm                               |
| Infill             | 40–60% (structural part)             |
| Perimeters / walls | 4                                    |
| Supports           | May be needed under the lever        |
| Material           | PETG or ABS recommended for strength |

### Tips

- Measure your existing spindle (square shaft) carefully — adjust `spindle_size` to match
- For a tighter spindle fit, reduce `spindle_size` by 0.1–0.2 mm
- Use higher infill (60%+) for daily-use handles
- PETG or ABS is recommended over PLA for mechanical durability
