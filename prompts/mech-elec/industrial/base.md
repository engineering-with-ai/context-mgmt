## Industrial Design Best Practices

Three questions, in order: does it look and feel right, can a shop make it, does it show well.
Code answers the second and third. The first is the owner's call: you propose, they decide.


### Where you stop and ask

- **Looks and feel are the owner's.** Proportions, radii that change the feel, material and finish, anything you'd judge by eye. Offer a recommendation with one reason, then wait.
- **The owner holds every prototype before a shop sees it.** `poe build` writes `output/prototype/` (STL) for their printer. They write `prototype_signoff: "YYYY-MM-DD <name>"` in `cfg.yml` by hand. `poe fab` refuses while it's null. Never set it yourself, and never write shop files around the gate.


### One model per part, everything a setting

- Shape and material live in `cfg.yml`. `null` means not chosen yet, and every command refuses to run on it.
- Sketch first, solid second: `cq.Sketch` holds the cut profile, the solid is its extrusion, and the laser DXF is the solid's flat face. STEP, STL, DXF and drawing all come from one shape, so they can't drift apart.
- Bought parts (a speaker, a phone, a third-party CAD file) come in with `cq.importers.importStep`. Their dimensions go in `sim/constants.py` with the source, like any other sourced value.


### Shop rules come from the shop

- Every rule in `sim/materials.py` names the page it came from. Where two of the shop's pages disagree, the stricter one wins, with both quoted.
- **Stock thickness is never rounded.** A thickness the shop doesn't sell is an error, not the nearest sheet.
- Rules that bite, SendCutSend as the example shop:
  - Laser holes and cutouts: at least 50% of thickness (sheet-cutting guide). Material pages can be stricter: 6061 says no smaller than the thickness.
  - Router and mill inside corners: a radius at least the tool radius, never sharp (.063" for the 0.125" router bit; .0625" / 1.587 mm for CNC machining).
  - Holes near edges: 1.5-2x thickness for 6061.
- Wood density varies by tree and moisture: carry it with a tolerance (+/- 15%), and say that plywood glue lines aren't counted.


### Outputs

| File | Who it's for | Made by |
|---|---|---|
| `output/prototype/*.stl` | the owner's printer | `poe build` |
| `cad/*.step` | inspection in FreeCAD | `poe build` |
| `output/drawings/*_drawing.{dxf,svg,pdf}` | web (SVG), shops (PDF) | `poe drawing` |
| `output/renders/*.png` | the website | `poe render` |
| `output/fab/` STEP, laser DXF, drawing PDF | the shop, after sign-off | `poe fab` |


### Poe tasks

| Task | What it does |
|------|-------------|
| checks | black + ruff |
| sim | pytest: config, shop rules, geometry vs hand calc, exports, drawing, render, fab gate |
| validate-model | shop gates, solid validity, mass with its band |
| build | STEP to inspect, STL to print |
| drawing | dimensioned drawing, DXF + SVG + PDF |
| render | website PNG in the cfg material |
| fab | shop files, refused until signed off and every gate passes |
| inspect-model | open the STEP in FreeCAD |


### Gotchas

- **ezdxf's EZDXF dimension styles assume 1 unit = 1 m and print cm (`dimlfac` 100).** Drawing in mm shows 100 mm as "10000". Override `dimlfac: 1` and size text and arrows in mm.
- **ezdxf dimensions need `.render()`** after `add_linear_dim` / `add_radius_dim` / `add_diameter_dim`, or they have no geometry.
- **Blender can't read STEP.** Tessellate the CadQuery solid (`shape.tessellate(tol_mm)`) and build a bpy mesh in metres.
- **Blender 5 materials and worlds always have node trees.** `use_nodes = True` is deprecated; just read `node_tree.nodes`.
- **Render with Cycles on the CPU** so it runs headless anywhere. Start each render with `bpy.ops.wm.read_factory_settings(use_empty=True)`.
- **A bright world flattens every edge.** Keep the sky dim (strength ~0.25) and let one sun be the key light.
- **CadQuery `faces("<Z")` is safe on a flat plate only.** On anything with steps or L-shapes, pick faces by geometry, not by selector.
- **FreeCAD is for looking, not for building.** The model is the Python; FreeCAD opens the STEP for inspection.
