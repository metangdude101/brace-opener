DAFO opener v3 (2026-11-25): D-shaft push fits (no grub screws), push-fit pivot rods (no collars), thicker lever, push-fit cross-bar, RADIAL detent (ball-point screw on the heel side).
v2 (3:1 gears, equal 15 deg swing, click-detent lever, fixed hooks, pull-out release) is the base; the v1 set is in backup_v1_20261122/.
Fit tests done in ABS (2026-11-25): pivot hole sample 4 (+0.15) fits the 5.96 mm rod -> FIT_PIV 0.15; tenon between samples 1 and 2 -> CB_FIT 0.03; D hole assumed like the round one -> FIT_D 0.15 (NOT yet tested with the D-shaft: test_d.stl again if it is wrong).

file                    qty   notes
test_d.stl               1    5 D holes (sample 1..5 = dots), standing like the hubs.  6 mm D-shaft (5.5 mm flat) should push in by hand with firm pressure and not turn.
test_pivot.stl           1    5 horizontal 6 mm holes, like the pillow blocks.  The 6 mm rod should need a light tap and not fall out.
test_tenon.stl           1    5 mortises + one tenon stub.  The stub should push in firmly by hand.
module.stl               2    pivot module (foot, pillow blocks, tower, stop peg, detent holder wall + block), 93 x 99 x 61 mm; print foot down.  Drawn as the RIGHT one: mirror it in the slicer for the left
strip.stl                1    centre strip (87 x 66 mm). PRINT IT UPSIDE DOWN (lips on the bed). See BASE_INTERFACE.txt for the heel/toe plate interface
arm.stl                  2    STANDARD arm: plate, stop ear, gear sector, end block with a pocket for the hook's tongue.  Drawn as the RIGHT arm: mirror it in the slicer for the left
                              (the left is an exact mirror, checked).  Lay it on its big face (Y vertical) with the rear face (screw-head counterbores) on the bed.
hook_left.stl            1    CUSTOM hook (capsule + web + vertical 3 mm stem + short 20 mm bar + tongue).  Left (big-toe side).  Already oriented ON ITS SIDE (supports expected under the capsule/web and maybe the tongue tower): the stem's inboard face on the bed, so the capsule, web, stem, bar and tongue grow from the stem plate.  Reprint these when the brace changes.
hook_right.stl           1    CUSTOM hook, right side, same orientation (mirror image in construction, not by slicer mirroring: print this file as is).
test_joint.stl           1    4 pockets (5.1 / 5.2 / 5.3 / 5.4 mm wide, dots = sample) + a 5.0 mm tongue stub: the stub should slide in with light finger pressure and no rattle -> sets JP_W
pinion.stl               2    print standing on the hub (already oriented).  Same part for both sides.  D hole through the core and hub.  NEEDS SUPPORTS: the toothed ring overhangs the hub by ~3.6 mm (supports only touch the flat back of the teeth, not the flanks).  Alternative (not done): flip it, small end down, and trim the dished underside flat.
lever.stl                2    RIGHT-hand lever as drawn (tapered 12 mm bar, disc, 45 mm detent arc plate with 13 notches, hub).  Print the inner face DOWN, hub up.
                              For the LEFT lever mirror the same STL in the slicer.  Bar is 240 mm: print it diagonally on the 256 mm bed (brim recommended).
cross_bar.stl            1    handle, 34 x 22 body with a 24 x 14 tenon on each end that pushes through the lever mortises; print flat (already oriented)
(the printed pivot_shaft / pinion_shaft are gone: steel parts replace them; the one-piece arm_*_geared files are gone: use arm + hook)

Bought parts:  4x M3 x 14 screws (button or low head, 1.8 mm deep head recess) + 4 M3 nuts: hooks to arms (2 per hook; heads on the rear face, nuts in the front face of the arm's end block)
                 2x 6 mm D-shaft, 5.5 mm across the flat, 50 mm long (pinion + lever on one shaft per side)
               2x 6 mm steel rod, 44 mm long (pivot rods, pressed into the pillow blocks; the arm turns on them)
               2x M8 x 1.25 x 16 ball-point set screws (Harfington, 4 mm ball, 1.25 mm stroke, 12-50 N) + 2x M8 hex nuts, 6.5 mm thick (the nut is the thread; the pocket is 6.7 deep)
               Both shafts are 200 mm long: cut the D-shaft to about 55 mm and the pivot rods to 44 mm.
               The detent is radial (no axial force on the shaft), so no grub screws, collars or M4 screws are needed.  If a D fit proves too weak, drill a 2.5 mm radial hole in the hub and self-tap an M3 grub onto the flat.
Assembly:  1. Press a rod through the rear pillow block, the arm's bore (loose) and the front block.  The arm is held between the blocks, so no collars.
           2. Mesh the arm with the pinion at the arm's HOME position (hooks at the closed flap tips).  The flat of the pinion's D hole must face the TOES (+Y), i.e. horizontal.
              The pinion has 12 teeth and 30 deg of tooth pitch: meshing on the wrong tooth puts the lever 30 deg out (at 120 or 60 instead of 90).
           3. Put the lever on the outside of the tower with its D flat also facing the toes and the lever standing vertical (peg against the end of its slot), then push the D-shaft
              from the lever side through lever hub, tower and pinion.  It ends flush with the pinion's inner end and 1 mm proud of the lever hub.
              The tower holds the pinion and lever in place axially (0.5 / 0.6 mm play); nothing else is needed.
           4. Detent (do this BEFORE the lever goes on): drop an M8 nut into the hex pocket in the block on the heel side of each tower (the pocket opens toward the shaft, corner up).
              Thread the Harfington screw in from the back (heel side, 4 mm hex key) until the screw end is about flush with the nut/pocket face: the ball then stands ~0.75 mm out and
              is pressed ~0.5 mm by the flat rim of the lever's arc plate.  Turn it in/out to tune the click strength.  The lever's notches are at 90, 86.25, ... 45 deg.
           5. Push the cross-bar tenons through the two lever mortises (the bar's shoulders stop against the levers' inner faces).
Use:  lever vertical = park.  Push it forward to 45 deg (clicks every 3.75 deg of lever, 13 positions) = flaps fully open.  After the foot is in, pull the lever back to about 75 deg
      (partly closed, hooks still behind the flaps) then pull the brace out BACKWARD and slightly UP along the tilted tip line (about 26 deg).
NOT TESTED: all of it.  Stress/force numbers are estimates.  Do not yank the levers: the stop pegs protect the gear teeth only up to a normal hard push.
The D fit carries the lever torque on a 0.5 mm shoulder (about 20 MPa bearing at normal load, estimate): watch it for slipping.

---- 2026-11-26 additions ----
saddle_heel.stl, saddle_mid.stl, saddle_toe.stl  (print 1 each, flat as they are; ~10% infill, 3 walls)
  Together they make a flat deck at the brace's sole height (58 mm above the table, 50 above the strip).
  The brace is not located sideways; it rests on the deck and slides side to side.
  - heel stand: stands on the table; tongue under the strip's REAR lip, 3 x M3 (x = -30/0/30, y = -43) into its nut traps.
  - middle saddle: sits on the strip; 2 x M4 x 16 down the deep counterbores into the strip's nut traps (x = 0, y = -30 and 0).
  - toe stand: stands on the table; tongue under the strip's FRONT lip, 3 x M3 (y = 11).  The toe STOP post has an
    M4 x 20 adjusting screw: put an M4 nut in the hex pocket on the post's back face, screw in from behind; the screw
    tip is the stop. Wind it out until the hooks sit under the flap tips when the toe touches it (up to ~10 mm).
dshaft_temp.stl  TEMPORARY printed D-shaft (6 mm, flat 5.5, 55 long). Print lying on its flat. Only for trying the
  D-hole fits until the steel shaft arrives; a printed shaft is not the same size as steel.
hook_left.stl / hook_right.stl  updated: capsules 40 mm long (were 25), covering most of the 40 mm flap span.

---- 2026-11-26 (later): WOOD saddle replaces the plastic one (that one is kept in alt_plastic_saddle/) ----
Beam: two 1x3 boards glued flat (about 39 tall x 64-65 wide), 267 mm long.  MEASURE the glued height: the printed
parts are built for 38.7 mm (measured 38.5-38.9; WOOD_H in cad/wood_saddle.scad); the beam top must be 58 mm above the table.
wood_heel_foot.stl  stands on the table, cradle + end wall for the beam's rear end; tongue under the strip's REAR lip (3 x M3);
                    2 wood screws per side (3.5 mm / #6 pan head x ~16) into the beam.
wood_spacer.stl     sits on the strip under the beam (11 mm); 2 x M4 x 16 into the strip's nut traps (heads recessed); walls locate the beam.
wood_toe_foot.stl   stands on the table, cradle for the beam's front; tongue under the strip's FRONT lip (3 x M3); 2 wood screws per side.
wood_toe_cap.stl    slides over the beam's front end (print standing on its back face); 1 wood screw per side; front wall bears
                    on the end grain.  Toe stop: M4 nut in the back pocket, M4 x 20 screwed in from behind; the tip is the stop.
Print ~20% infill, 3-4 walls.

---- 2026-11-27: WOOD BEAM WITHOUT CRADLES (chosen) ----
Three layers of 1x3, standing directly on the table (top must be 58.0 mm above the table, +-0.5):
  layers 1-2 (top, already glued, 38.7): 267.2 long.  Rear end = Y -151.9, front end = Y +115.3.
  layer 3 (bottom), TWO pieces glued under the pair, flush at the outer ends and sides:
     heel piece 102.7 long (Y -151.9 .. -49.2)    toe piece 97.8 long (Y +17.5 .. +115.3)
     The 66.7 mm gap between them straddles the strip (its lips end at Y -48.7 and +17.0): the pieces butt on the
     strip's lip edges, which fixes the beam fore-aft.
  Bolts (side-to-side location): 2 x M4 x 50 on the beam's centreline at 121.9 and 151.9 mm from the REAR end,
     counterbored 9-10 mm dia x 7 mm deep from the top (head below the surface), 4.5 mm hole through; in the ~11.3 mm gap
     under the beam put a spacer (1/4" + 1/8" ply squares with a hole + 1-2 washers) so tightening doesn't bow the beam;
     the bolts go into the strip's M4 nut traps (nuts in first).
  Toe stop: print_set/wood_toe_cap.stl, slid over the front end (1 wood screw per side into the top board).
  The printed cradles (wood_heel_foot / wood_toe_foot / wood_spacer) are not needed: moved to alt_cradles/.

---- 2026-11-28: pinion with grub screw ----
pinion.stl now has a boss on the D-FLAT side with a captured M3 nut and an M3 x 8 CUP-POINT set screw (radial,
bearing on the flat, so it acts as a key).  Drop the nut into the slot in the hub face BEFORE fitting the pinion (the tower face keeps it in).  At park the screw points toward the TOES, level
with the shaft: 1.5 mm hex key from the front, passing ~3 mm outside the arm's gear.  Same part both sides; print hub-down with supports as before.
D-shaft length: 48 mm (pinion 16.5 + tower + lever 16; 47.6 end to end).
