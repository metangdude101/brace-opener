#!/bin/sh
# Builds all printable STLs into cad/stl/. Run from the cad folder: sh build.sh
OS=${OPENSCAD:-$(command -v openscad || echo /Applications/OpenSCAD-2021.01.app/Contents/MacOS/OpenSCAD)}
mkdir -p stl
for p in module_left module_right strip arm_left_geared arm_right_geared finger_left finger_right finger_pin pinion lever pivot_shaft pinion_shaft; do
  "$OS" -D "part=\"$p\"" -o "stl/$p.stl" parts.scad 2>&1 | grep -E "ERROR|WARNING|Simple|Facets" | sed "s/^/$p: /"
done
