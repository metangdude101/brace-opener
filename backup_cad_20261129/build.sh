#!/bin/sh
# Builds all printable STLs into cad/stl/. Run from the cad folder: sh build.sh
OS=${OPENSCAD:-$(command -v openscad || echo /Applications/OpenSCAD-2021.01.app/Contents/MacOS/OpenSCAD)}
mkdir -p stl
for p in module strip wood_heel_foot wood_toe_foot wood_spacer wood_toe_cap arm dshaft_temp hook_left hook_right pinion lever cross_bar test_d test_pivot test_tenon test_joint; do
  "$OS" -D "part=\"$p\"" -o "stl/$p.stl" parts.scad 2>&1 | grep -E "ERROR|WARNING|Simple|Facets" | sed "s/^/$p: /"
done
