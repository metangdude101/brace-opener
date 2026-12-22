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

---- 2026-11-29: v4 module + arm (NOT YET COLLISION-CHECKED - for viewing first).  Old files: backup_print_set_20261129/ ----
arm.stl     outward elbow (gap between the arms >= 92 mm up to 55 mm above the sole), no stop ear, gear sector +4 teeth
            (meshes to ~55 deg of arm).  Mirror for the left.  Hooks unchanged.
module.stl  no arm stop tabs / peninsula / fixed lever peg.  Frame walls (rear: behind the pinion, front: in front of the arm)
            tie the pillow blocks to the tower; struts reach inward to 0.5 mm from the wood beam (shim with tape if needed);
            7 mm holes over the module-strip M3 screws; 7 mm hex-key hole in the front wall to the pinion grub screw;
            4 x 4.5 mm holes in the foot for screwing to a plywood base (pan-head wood screws).  Mirror for the left.
            Lever stop: arc slot through the tower.  M4 nut in the groove on the tower's inner face, M4 x 25 socket-head bolt
            from outside through stop_sleeve.stl (rides in the lever's slot); slide to set the park position and tighten.
            Assembly: the shaft now goes in from the LEVER side into the pinion (grub screw), not from inside.
stop_sleeve.stl  print 2 (10 x 9.6 mm, M4 hole).

---- 2026-11-29 (later): v5 = TWO ARMS PER SIDE on a D-shaft pivot + TOP BAR  (NOT YET COLLISION-CHECKED - for viewing) ----
Per side (print the right-side files as they are, mirror them for the left):
  arm.stl      geared arm, in the gap between the pillow blocks.  D hole + captive M3 nut (slot opens on its FRONT face) +
               M3 x 8 cup-point grub screw on the flat, pointing INWARD (toward the beam) at home.  Ends at Z 80 (tip).
  arm2.stl     plain arm, same profile, on the same shaft just in FRONT of the module (Y 9.1 .. 24.1).  Nut slot opens on its
               REAR face.  Same grub screw.
  top_bar.stl  both arm tips push up into its sockets; 2 x M4 x 50 bolts front-to-back through the bar and both tips (heads in
               the rear recesses, nuts in the front traps).  The hook mounts exactly as before (same tongue pocket);
               hook screws now M3 x 16-18 (head in the deep rear recess, nut dropped down the channel from the front face).
               Printed standing on its rear face (already oriented).
  module.stl   v4 frame + pillow-block bores now 6.3 RUNNING fit (the pivot shaft turns).
Pivot: 6 mm D-shaft, 68 mm long per side (replaces the round rod).  Slide it in from the front: arm2 -> front pillow block ->
  arm -> rear pillow block.  Mesh the arm with the pinion (park-tab method is gone: set the lever at its park stop and the arm
  at home), fit the top bar and its M4 bolts, then tighten both grub screws (lift the beam out, or a short L-key).
Hardware per side: 1 x D-shaft 68, 2 x M3 nut + 2 x M3 x 8 cup-point grub (arms), 2 x M4 x 50 + nuts (top bar), hook M3 x 16-18.
Previews: drawings/v5_assembly_front.png, v5_assembly_rear.png

---- 2026-11-29 (v6): TOP BAR REMOVED - the hook is clamped between the two arm tips  (NOT YET COLLISION-CHECKED) ----
arm.stl / arm2.stl  as v5 but the tips end flat at Z 81 with 2 x 4.5 mm holes front-to-back: M4 head recesses in arm's
                    REAR face, M4 nut traps in arm2's FRONT face.
hook_left.stl / hook_right.stl  NEW: a block that fills the 15 mm gap between the arm tips + a 12 mm cap over both arm tops
                    (the flaps push it down onto them) + the same stem and 40 mm capsule.  Printed cap-top-down (already oriented).
Assembly: 2 x M4 x 45 per side through arm, hook block and arm2.  That's all the hook needs.
Previews: drawings/v6_assembly.png, v6_hook_closeup.png

---- 2026-11-29 (v7): hook gets a CHEEK on the geared arm's rear face  (collision-checked 2026-11-30: all clear) ----
hook_left/right.stl  block between the arm tips + 5 mm cheek on the geared arm's rear face + cap + stem/capsule.
arm.stl              no head recesses any more (the cheek covers that face).
Bolts: 2 x M4 x 50 cap-head per side: cheek -> arm -> hook block -> arm2, nuts in arm2's front traps (heads sit on the cheek).
Previews: drawings/v7_hook_cheek.png, v7_hook_front.png

v7 checks (all CLEAR): arm unit (arm + arm2 + hook) vs module at 0/15/30/45 deg; arm vs pinion 0/15/30/45; unit vs lever 0/15/30;
unit vs wood beam 0/15/30/45; left vs right units 0/0, 15/15, 45/45, 0/45; module vs pinion 0/15/45; module vs lever 0/15;
left unit vs left module at 30.  Forefoot gap between the arms: 98.8 at the sole, 93.8 at 40, 92.6 at 50 mm up.
Current v7 print list per side: module (mirror for L), arm, arm2, hook_left/right, pinion, lever (mirror for L), stop_sleeve.

---- 2026-11-30: OPTIONAL METAL hook (the plastic hook_left/right stay as they are) ----
hook_metal_left.stl / hook_metal_right.stl  printed part: same cheek + block + cap (same 2 x M4 x 50 to the arms), NO plastic stem
   or capsule.  Pocket in the cap underside for the strip's tab, 2 x M3 holes with nut traps in the cap top.  Printed cap-down.
Metal strip: drawings/metal_hook_template.pdf (print at 100%) / .svg.  1/16" aluminium 5052 or brass, 36 mm long, one per side,
   two bends toward the flap (C shape).  Fix with 2 x M3 x 12 from below into the nuts in the cap top.
The strips follow the flap tips, which converge toward the heel: 10 mm apart at the front, 2.3 mm at the back.
Not yet checked against the real brace (no brace model); checked that the two metal hooks don't touch each other.

---- 2026-11-30: BEAM SPACERS are now separate parts ----
module.stl  the struts are replaced by short stubs with a flat face (x = 44) and 2 x M3 nut slots each (drop the nuts in from the
            top of the stub).  Everything else as v7.
beam_spacer_rear.stl (print 2) / beam_spacer_front.stl (print 2): bolt onto the stubs with 2 x M3 x 12 each (heads in the
            recesses on the beam side).  They carry the arms' inward pull into the beam in compression; the screws only hold them.
            Sized for a 65 mm wide beam (0.5 mm gap each side): for another beam set BEAM_W in cad/params.scad and rebuild
            only these two parts.  Same parts for left and right (turn them round).  Print lying on a side face.
            Fit the spacers after screwing the module to the strip (or use the 7 mm access hole in the rear spacer).

---- 2026-11-30 (later): beam spacers SLIDE IN (dovetail), no screws ----
module.stl  each stub has a vertical dovetail groove (open at the top); no nuts or screws.
beam_spacer_rear/front.stl  dovetail tongue on the module side: drop each spacer down into its groove after the module is
            screwed to the strip, then put the beam in.  Lift the rear spacer out to reach the module-strip screw under it.
            (Replaces the M3-bolted version above.)
  (2026-11-30, later) beam spacers are now flat-bottomed blocks resting on the strip's end lip (no 45 deg underside).
  (2026-12-12) hook_metal_left/right slimmed: arm clamp + strip pad + narrow bridge only (about 30-40% less plastic); same strips, screws and bolts.  Checked: left vs right metal hooks + strips clear at 0/0, 45/45, 0/45, 45/0.

---- 2026-12-12: METAL HOOK v2 (big C + small printed saddle).  Older metal-hook files are kept. ----
hook_saddle_left.stl / hook_saddle_right.stl  print 1 each (top face down, already oriented): cheek + block + cap over the two
   arm tips only; 2 x M4 x 50 to the arms as before.  2 M3 nuts slide into slots from the saddle's inner face.
Metal: drawings/metal_hook_v2_template.pdf (PRINT THE PDF at 100%).  1/16" aluminium 5052, one piece per side (left and right
   differ).  Lip + plate (36 mm tall at the front, 18 at the back) + long flange out to the arm.  Bend the lip first, then clamp
   the long flange in the vise and fold the plate over.  Flange screws onto the saddle top with 2 x M3 x 12.
Checked: left vs right (saddle + metal) clear at 0/0, 45/45, 0/45, 45/0; metal sits flat on its saddle.
  (2026-12-12) hook_saddle: flange-screw holes now only in the cap (Z 81.5 up), clear of the M4 arm-bolt holes.
  (2026-12-12) hook_saddle + metal v2: 4 x M3 x 12 (was 2), nuts lower in the cap (centre Z 84.4: ~7 mm plastic above, 2 mm floor).  Re-print the template: drawings/metal_hook_v2_template.pdf (new hole positions).  Script: calc/metal_hook_v2_template.py
  (2026-12-12, later) hook_saddle: NO nut slots.  4 hex nut pockets open on the saddle's UNDERSIDE, 2 over each arm tip.
   Assemble: nuts into the pockets, metal flange on top, 4 x M3 x 12 (+ washers); then put the saddle on the arms (the arm tips
   close the pockets) and fit the 2 x M4 x 50.  The metal flange is longer at the front (reaches over the plain arm) and has one
   inside corner with a 1/8" relief hole - re-print drawings/metal_hook_v2_template.pdf.

---- 2026-12-18: beam_bolt_spacer.stl (print 1) ----
One printed spacer (20 x 50 x 11 mm, two 4.6 mm holes 30 mm apart) that goes on the strip's top under the 3-layer beam, between the
bottom-layer pieces, instead of the plywood squares + washers.  The two M4 x 50 bolts pass through it into the strip's nut traps.
Height 11.0 mm (= bottom board 19.3 - 8 strip, minus 0.3 so the bolts clamp it).  If it rattles, add a washer; if your bottom board
is a different thickness, change BOLT_SPACER_H in cad/wood_saddle.scad.  Print flat, 30% infill.

---- 2026-12-21: ADJUSTABLE beam spacers (replace the fixed ones; the fixed version with the beam face at 31.9 mm is in alt_fixed_spacers/) ----
beam_spacer_rear.stl (1 right as drawn + 1 mirrored for the left), beam_spacer_front.stl (same), beam_spacer_pad.stl (print 4), beam_spacer_wedge.stl (print 4).
  Each spacer has a pocket with a ramp.  A pad (touches the beam) sits in front of a wedge; an M3 x 12 set screw (+ M3 nut in the slot at the top of the spacer)
  enters from the spacer's OUTER Y end (heel end of the rear spacer, toe end of the front one) along the ramp and pushes the wedge, which pushes the pad
  toward the beam.  The pad face moves from 32.8 mm (retracted) to 30.6 mm from the centreline (about 0.17 mm per screw turn); the lips stop it at 30.4.
  Drop the nut, the pad (narrow head toward the beam) and the wedge (square end toward the screw) in from the top, thread the screw in, then drop the spacer into the module's groove.
  The front spacer is 4.5 mm longer toward the toes (Y to 13.0) than before; the dovetail is still where the module's groove is.
  Pad and wedge are the same STL for all four places (turn them over to fit).  Print the spacers standing upright.
  All four spacer files are in their FINAL orientation and position (right rear spacer, pad retracted), so they overlay in a viewer.  Flat-lying copies of the pad and wedge for printing are in print_flat/.
  Checked in CAD (OpenSCAD): no overlaps between spacer, pad, wedge, module and arms at 0, 3.3 and 6.6 mm of wedge travel; the wedge touches the ramp and the pad touches the lips.
  NOT printed or tried.  bambu_projects/beam_spacer.3mf is the old one.

---- 2026-12-21: crush ribs on the fixed spacers (alt_fixed_spacers/) ----
alt_fixed_spacers/beam_spacer_rear.stl (3 ribs) and beam_spacer_front.stl (2 ribs): vertical ridges 0.5 mm high (1.6 mm wide at the base, 0.4 at the tip, nearly the full height) on the beam face.
  The flat face is still at 31.9 mm from the centreline; the rib tips are at 31.4 mm, so a beam 63.2 to 63.6 wide (31.6 .. 31.8 per side) squashes them by 0.2 to 0.4 mm and leaves 0.1 to 0.3 mm in reserve.
  Print upright, quantities as before (one right, one mirrored left, of each).  Not printed or tried; use a softer print (3 walls, no ironing) if the ribs are too stiff.

---- 2026-12-21: fixed spacers with the faces 0.5 mm closer (alt_fixed_spacers_0.5mm_closer/) ----
beam_spacer_rear.stl / beam_spacer_front.stl: plain flat face (no ribs) at 31.4 mm from the centreline (the other fixed set is at 31.9).  Built with cad/params.scad SP_GAP = -0.4
  (BEAM_W 63.6): openscad -D 'part="beam_spacer_fixed_rear"' -D 'SP_GAP=-0.4' -D 'SPF_RIB_Y=[[],[]]' ...
  WARNING: a beam that is 63.2 .. 63.6 mm wide (31.6 .. 31.8 per side) does NOT fit between faces 31.4 from the centreline: it needs a beam of 62.8 mm or less
  (or planing about 0.4 mm off each side).  Not printed or tried.
