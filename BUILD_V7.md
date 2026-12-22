# DAFO brace opener: v7 build sheet

Consolidated from `print_set/README.txt` (entries 2026-11-28 to 2026-12-12), `print_set/BASE_INTERFACE.txt` and `cad/params.scad`.
**Nothing here has been tested on a real brace.** Collision checks in CAD were clear. Items marked **CHECK** are places where the source files disagree or are vague.

Use the STLs in `print_set/` only. Ignore `cad/stl/`, `backup_*/`, `bambu_projects/` (may be stale), `alt_*/` and `old_one_piece_base/`.

Left = big-toe side. Axes: X across, Y toward the toes, Z up.

---

## 1. The printed parts

"Mirror" means mirror the right-hand file in the slicer to get the left part.

| File | Qty | What it is | Print orientation |
|---|---|---|---|
| `module.stl` | 2 | The pivot module, one per side. It is the frame: a foot, two pillow blocks that carry the arm pivot, a tower that carries the lever shaft, frame walls, dovetail grooves for the beam spacers, an arc slot for the lever stop and an M4 nut groove. Drawn as the right one, mirror for the left. | Foot down. |
| `arm.stl` | 2 | The geared arm. A flat plate with a D hole for the pivot shaft, a gear sector that meshes with the pinion, a captive M3 nut slot and a flat tip with two 4.5 mm bolt holes. Mirror for the left. | Big face down, rear face (bolt side) on the bed. |
| `arm2.stl` | 2 | The plain arm. Same profile as `arm` but with no gear. It sits just in front of the module on the same shaft and holds the front of the hook. Mirror for the left. | Same as `arm`. |
| `pinion.stl` | 2 | A 12-tooth bevel gear that drives the geared arm. It has a D hole and a hub boss with a captive M3 nut slot for the grub screw. Same part for both sides. | Standing on the hub, already oriented. **Needs supports** under the toothed ring. |
| `lever.stl` | 2 | The handle. A tapered 240 mm bar with a disc (carrying the arc slot for the stop sleeve), a D-hole hub and a mortise for the cross-bar. Mirror for the left. | Inner face down, hub up. Place the bar diagonally on a 256 mm bed, with a brim. |
| `stop_sleeve.stl` | 2 | A small 10 x 9.6 mm sleeve with an M4 hole. It rides in the lever's arc slot and sets the park position. | Any flat face. |
| `hook_left.stl` | 1 | The plastic hook for the big-toe side. A block fills the 15 mm gap between the arm tips, a 12 mm cap sits over the tips, a 5 mm cheek covers the geared arm's rear face, and a stem and 40 mm capsule reach under the flap edge. | **Do not mirror.** Already oriented, supports expected. |
| `hook_right.stl` | 1 | Same as `hook_left` for the other side. | **Do not mirror.** |
| `strip.stl` | 1 | The centre strip (87 x 66 mm). It joins the two modules and the heel and toe plates with lap joints and carries the beam's M4 nut traps. | **Upside down**, lips on the bed. |
| `cross_bar.stl` | 1 | The handle that joins the two levers. A 34 x 22 mm bar with a 24 x 14 mm tenon on each end. | Flat, already oriented. |
| `beam_spacer_rear.stl` | 2 | An adjustable block that slides into the module's rear dovetail groove. It carries the arms' inward pull into the wood beam. It has a pocket for a pad and a wedge, a ramp for the wedge to slide on, and a tilted screw hole with a nut slot, entered from the heel end. Drawn as the right one, mirror for the left. | Standing upright (flat bottom down). |
| `beam_spacer_front.stl` | 2 | The same adjustable block for the front groove, 4.5 mm longer toward the toes, with its screw entered from the toe end. Drawn as the right one, mirror for the left. | Standing upright. |
| `beam_spacer_pad.stl` | 4 | The part that touches the beam. A narrow head sticks out through the front of the spacer, and a wider flange behind it stops the pad falling out. | Final orientation: standing upright, as installed in the right rear spacer (retracted). A flat-lying version for printing is in `print_set/print_flat/`. |
| `beam_spacer_wedge.stl` | 4 | The wedge that pushes the pad out. Its back slides on the spacer's ramp and its square end takes the screw. One screw turn moves the pad about 0.17 mm. | Final orientation: standing upright, as installed in the right rear spacer (retracted). A flat-lying version for printing is in `print_set/print_flat/`. |
| `wood_toe_cap.stl` | 1 | A cap that slides over the front end of the wood beam. It is the toe stop (see the CHECK in section 2). | Standing on its back face. |
| `beam_bolt_spacer.stl` | 1 | A 20 x 50 x 11 mm block with two 4.6 mm holes 30 mm apart. It sits on the strip under the beam, between the bottom-layer pieces, so the two beam bolts clamp the beam without bowing it. It replaces the plywood squares and washers. | Flat, 30% infill. |

**Optional metal hook** (instead of `hook_left/right.stl`):

| File | Qty | What it is |
|---|---|---|
| `hook_saddle_left.stl` | 1 | A printed saddle that clamps to the two arm tips and holds a bent aluminium C-hook. It has four hex nut pockets on its underside. Print top face down. |
| `hook_saddle_right.stl` | 1 | Same for the other side. |

Cut one aluminium piece per side from `drawings/metal_hook_v2_template.pdf` (print it at 100%). Use 1/16" 5052. Left and right pieces differ.

**Test prints.** Print these first, because fits are the main risk.

| File | What it tests |
|---|---|
| `test_d.stl` | Five D-hole sizes against a real 6 mm D-shaft. **This fit has never been tested.** |
| `test_pivot.stl` | Pivot hole sizes. Already tested: `FIT_PIV 0.15`. |
| `test_tenon.stl` | Cross-bar tenon fit. Already tested: `CB_FIT 0.03`. |
| `test_joint.stl` | Hook tongue joint widths. |
| `dshaft_temp.stl` | A printed stand-in D-shaft, only for trying the D-hole fits. |

The old fixed-width beam spacers are kept in `print_set/alt_fixed_spacers/` (beam face at 31.9 mm, no adjustment).

**Do not print** (obsolete): `top_bar.stl`, `hook_metal_left/right.stl`, `hook_saddle` alternatives in `alt_*`, `wood_heel_foot`, `wood_toe_foot`, `wood_spacer`, `saddle_*`, `old_one_piece_base/base.stl`.

Settings: PETG or PLA-Tuf, 3-4 walls on arms, levers, hooks and modules.

---

## 2. Bought parts and wood

**Per side** (buy double):

| Item | Qty per side | Used for |
|---|---|---|
| 6 mm D-shaft, 5.5 mm across the flat | 1 x ~68 mm | Arm pivot (along Z). |
| 6 mm D-shaft, 5.5 mm across the flat | 1 x ~48 mm | Pinion and lever shaft (along X). |
| M3 x 8 cup-point set screws | 3 | 2 on the arms' D-flats, 1 in the pinion hub. |
| M3 nuts | 3 | Captive in the two arms and the pinion hub. |
| M4 x 50 cap-head screws | 2 | Hook: cheek, `arm`, the hook's block, `arm2`. |
| M4 nuts | 2 | In `arm2`'s front traps. |
| M4 x 25 socket-head bolt | 1 | Lever stop sleeve. |
| M4 nut | 1 | In the groove on the tower's inner face. |
| M3 x 12 set screw (grub screw) | 2 | One per beam spacer, from its outer end. |
| M3 nut | 2 | One per beam spacer, in its nut slot. |

Shafts come as 200 mm lengths: cut them to size.

**Base** (shared, counts from BASE_INTERFACE.txt):
- 4 x M3 x 6 button-head screws + nuts joining the modules to the strip (2 per module).
- 12 x M3 x 10-12 screws + nuts for the heel plate (6) and toe plate (6).
- Your own heel and toe plates, built to `print_set/BASE_INTERFACE.txt` and `base_interface.dxf`, top surface flush at z = -50.

**Wood beam** (README 2026-11-27). The top must sit 58.0 mm above the table (+/-0.5).
- Layers 1-2: two 1x3 boards glued flat, about 38.7 mm tall, 267.2 mm long (rear end Y -151.9, front end Y +115.3).
- Layer 3: two pieces glued underneath, flush at the outer ends and sides. Heel piece 102.7 mm (Y -151.9 to -49.2), toe piece 97.8 mm (Y +17.5 to +115.3). The 66.7 mm gap between them straddles the strip.
- 2 x M4 x 50 bolts on the centreline, 121.9 and 151.9 mm from the rear end, with 9-10 mm x 7 mm deep counterbores from the top and 4.5 mm holes through.
- The printed `beam_bolt_spacer.stl` in the gap under the beam, between the bottom-layer pieces. It is 11.0 mm tall, for a bottom board 19.3 mm thick (minus the strip's 8 mm, minus 0.3 so the bolts clamp it). If your bottom board is a different thickness, change `BOLT_SPACER_H` in `cad/wood_saddle.scad`; if it rattles, add a washer.
- 2 x M4 nuts for those bolts (in the strip's nut traps) and 1 wood screw per side for the toe cap.
- The beam spacers are adjustable: each pad can be set between 30.6 and 32.8 mm from the centreline, so beams from about 61 to 65 mm wide fit, and the two sides can be set separately for a beam that sits off-centre (updated 2026-12-21). Your beam is 63.2 to 63.6 mm wide where the spacers touch it.
- Measure the glued height. The printed parts assume 38.7 mm.

**CHECK before you buy:**
1. `cad/params.scad` line 112 still says M4 x 45 for the hook bolts, but the README (v7) and line 114 say **M4 x 50**. Use 50.
2. `ROD_LEN = 44` and `PINION_SH_L = 53` in `params.scad` are old lengths. The README's current ones are 68 mm and 48 mm. Cut long and trim to fit.
3. The ball-point M8 detent is **gone** in v7 (the stop sleeve replaced it). Don't buy the Harfington screws or M8 nuts the README's top section lists.
4. The README (2026-11-26) says `wood_toe_cap.stl` takes an M4 nut in its back pocket and an M4 x 20 screw as the adjustable toe stop. I did not verify that against the STL. If it is right, add 1 x M4 x 20 + 1 M4 nut.

---

## 3. Assembly

Each step is one action. Sections C and D are done once per side (mirror them for the left), and everything else is done once.
The order matters: the lever and pinion go in first and are fixed at park, because the arm is meshed to the pinion afterwards.

### A. Preparation

1. Cut one 68 mm and one 48 mm D-shaft per side from the 200 mm lengths, leaving each a little long.
2. Push each cut shaft into a sample of `test_d.stl` to confirm the D-hole fit before you assemble anything.

### B. Base

3. Press an M3 nut into every M3 nut trap on the underside of the strip and the plates.
4. Press an M4 nut into each of the strip's two beam nut traps (the M4 holes at x = 0 on the strip's centreline).
5. Lay each module beside the strip with its tongue under the strip's end lip.
6. Screw each module to the strip with two M3 x 6 screws, heads in the counterbores.
7. Screw the heel plate to the strip's rear lip with three M3 screws.
8. Screw the toe plate to the strip's front lip with three M3 screws.

### C. Pinion, lever and stop (per side)

9. Drop an M3 nut into the slot in the pinion hub.
10. Press an M4 nut into the groove on the tower's inner face.
11. Set the pinion against the inner face of the tower with its D-flat facing the toes, which holds the nut in its slot.
12. Set the lever on the outside of the tower with its D-flat facing the toes and its bar standing vertical.
13. Push the 48 mm D-shaft from the lever side through the lever hub, the tower and the pinion.
14. Check the shaft ends flush with the pinion's inner end and about 1 mm proud of the lever hub.
15. Tighten the pinion's M3 x 8 grub screw through the 7 mm hole in the front wall with a 1.5 mm hex key.
16. Pass the M4 x 25 bolt from outside through the stop sleeve, which sits in the lever's arc slot, into the M4 nut.
17. Slide the sleeve until the lever stands vertical against it, then tighten the bolt, which sets the park position.

### D. Arm unit (per side)

18. Drop an M3 nut into the slot in `arm`, which opens on its front face.
19. Drop an M3 nut into the slot in `arm2`, which opens on its rear face.
20. Set `arm` between the pillow blocks at its home position, with the gear sector meshed to the pinion and the lever still resting at park.
21. Set `arm2` just in front of the module on the same axis.
22. Slide the 68 mm D-shaft in from the front through `arm2` and the front pillow block.
23. Continue the D-shaft through `arm`, with its grub-screw side facing the beam.
24. Push the D-shaft on through the rear pillow block.
25. Check the lever is still vertical against its stop with the arm at home (if it is 30 deg out, the arm is on the wrong tooth).
26. Set the hook (`hook_left.stl` or `hook_right.stl`) onto the arm tips, with its middle block in the gap between them and its cheek on the rear face of `arm`.
27. Push two M4 x 50 screws through the hook's cheek, `arm`, the hook's block and `arm2`.
28. Tighten the screws into the M4 nuts in `arm2`'s front traps.
29. Tighten one M3 x 8 grub screw onto the D-flat through `arm`.
30. Tighten one M3 x 8 grub screw onto the D-flat through `arm2`.

Metal hook only: before step 26, drop four M3 nuts into the saddle's underside pockets, screw the aluminium flange to the saddle top with four M3 x 12 screws and washers, then use the saddle in place of the hook in step 26.

### E. Cross-bar and beam (once both sides are built)

31. Push the cross-bar's two tenons through the lever mortises until its shoulders stop against the levers' inner faces.
32. Drop an M3 nut into the nut slot at the top of each beam spacer.
33. Drop a pad into the pocket of each spacer with its narrow head toward the beam side.
34. Drop a wedge into each pocket behind the pad with its square end toward the screw hole.
35. Thread an M3 x 12 set screw into each spacer from its outer end until the tip just touches the wedge.
36. Drop each beam spacer straight down into its dovetail groove on the module, with the screw end toward the heel for the rear spacer and toward the toes for the front one.
37. Set the wood beam between the beam spacers, resting on the strip's end lips.
38. Put `beam_bolt_spacer.stl` in the gap under the beam, over the strip's two M4 nut traps.
39. Bolt the beam down with the two M4 x 50 bolts into the nuts in the strip.
40. Turn each set screw in until its pad just touches the beam, without pushing the beam sideways.
41. Slide `wood_toe_cap.stl` over the front end of the beam.
42. Fix the toe cap with one wood screw per side.

---

## 4. Use

- Park: levers vertical.
- Slide the brace in toes first, then push the levers forward. The flaps are fully open at 45 deg.
- Once the foot is in, pull the levers back to about 75 deg, then pull the brace out backward and slightly up along the tilted tip line (about 26 deg).
- Don't yank the levers. The stop only protects the teeth against a normal hard push.

---

## 5. Open items

- Run the whole thing with the brace **empty** first. The README expects the flaps to need about 2 kg (20 N) each.
- The D-hole fit is untested (see section 1). If the hubs slip, reprint with a tighter fit.
- The forefoot gap between the arms is 98.8 mm at the sole and 92.6 mm at 50 mm up. Check that against the real brace.
- The collision checks were against CAD models only, not a scan of the brace.
- If the lever is 30 deg out at park, the pinion is on the wrong tooth: redo step 20 (pull the arm out and mesh it one tooth over).
