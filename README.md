# DAFO brace opener

A bench device that opens the two flaps of a DAFO (dynamic ankle-foot orthosis) brace so a foot can go in.
Each flap is lifted by a hook on a pair of arms; the arms are geared (bevel gears, 3:1) to a lever with a detent.
Everything is 3D-printed (ABS / PLA) plus a wood beam, steel D-shafts and standard screws.

## Where to start
- **`DAFO_DESIGN.md`** - the full design log: decisions, dimensions, checks done, and what is still open.
- **`print_set/`** - the current parts to print, and **`print_set/README.txt`** - what each part is, how many, how to print and assemble, hardware list.
- **`drawings/`** - dimensioned drawings and 1:1 templates (print the **PDFs** at 100%, not the PNGs).

## Source
- `cad/` - OpenSCAD 2021.01 source (`params.scad` holds the dimensions; `parts.scad` selects a part; `build.sh` builds all STLs).
- `calc/` - Python scripts (gear generation `bevel.py`, drawings/templates, checks).
- `laser/` - laser-cut plywood box-beam alternative.
- `scans/` - brace cross-section data the hook geometry is derived from (specific to one brace).
- `bambu_projects/` - Bambu Studio print projects.
- `backup_*` - earlier versions, kept for reference.

Build one part:  `openscad -D 'part="module"' -o module.stl cad/parts.scad`
