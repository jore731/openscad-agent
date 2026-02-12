# OpenSCAD 3D-Printable Models

Parametric 3D models for 3D printing, written in [OpenSCAD](https://openscad.org/). All models use the Customizer for easy parameter adjustment — no code editing required.

## Models

| Model | Description |
|---|---|
| [Door Handle](models/door-handle/) | Lever-style door handle with rose plate, boss, and spindle hole |
| [Skadis Dishwasher Pod Storage](models/skadis-dishwasher-pod-storage/) | IKEA Skadis container with snap-fit lid for dishwasher pods |
| [Skadis Sponge Holder](models/skadis-sponge-holder/) | IKEA Skadis basket with ribbed drainage spacer for sponges |

## Quick Start

1. Install [OpenSCAD](https://openscad.org/) (or use `devbox shell` with the included config)
2. Open any `.scad` file from a model folder
3. **Window → Customizer** to adjust parameters
4. **F5** to preview, **F6** to render, then **File → Export → Export as STL**

See each model's README for detailed parameters and printing tips.

## AI Agent

This repo includes a Copilot agent (`openscad agent`) that can help you work with the models directly in VS Code. Use it to:

- **Create new models** — describe what you need (e.g. "a wall-mounted headphone hook") and the agent will generate a parametric `.scad` file with a README
- **Modify existing models** — ask the agent to add features, change parameters, or adjust designs
- **Render previews** — the agent can render and display model previews without leaving VS Code

To use it, switch to the **openscad agent** mode in GitHub Copilot Chat.
