Laser-cut box-beam (alternative to the glued 1x3 beam).  Same outside size: 267.2 long x 65 wide x 38.7 tall, so it drops
into the same printed parts (wood_heel_foot, wood_spacer, wood_toe_foot, wood_toe_cap).
Material: 1/4" basswood plywood, two 12 x 12" sheets (sheet 2 is mostly free).  The 1/8" ply is not used.

Files:  box_sheet1.svg / .dxf  - TOP, BOTTOM, SIDE A, SIDE B, SPINE
        box_sheet2.svg / .dxf  - END A, END B, RIB 1..5
        Red = cut.  Blue text = part labels (engrave lightly or delete).  Units mm, 1:1.
        box_preview_a.png (assembled), _e (exploded), _c (cutaway), box_sheets.png (layout), box_preview.scad (3D, OpenSCAD).

BEFORE CUTTING:  measure the plywood thickness (basswood "1/4" is often 6.0-6.4 mm) and your laser's kerf, set T and KERF at
the top of calc/laser_box.py (now T = 6.35, KERF = 0.10) and re-run:  ~/venv-dafo/bin/python calc/laser_box.py
A quick test: cut one RIB and check its tabs in the TOP's slots before cutting everything.

Construction: finger joints on all 12 edges; inside, a lengthwise SPINE and 5 RIBS half-lap into an egg-crate whose tabs go
through slots in the top, bottom and sides (flush outside), so the top is supported every ~45 mm (body-weight load).
Assembly: slot the ribs onto the spine (rib slots down over the spine's slots), drop into the BOTTOM, add the SIDES and ENDS,
then the TOP.  Wood glue on all joints; clamp until dry.  Then sand the top edges round.
Wood screws through the printed cradles into the 6 mm sides only grip a little; the cradles locate the box anyway.
Checked in 3D: no two parts overlap, the outside is exactly 65 x 267.2 x 38.7 and the shell has no gaps.
