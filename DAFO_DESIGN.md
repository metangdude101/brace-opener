# DAFO 3.5 Softy opener: design spec

A bench device that opens the wrap-around flaps of a Cascade DAFO 3.5 Softy so the user can put a foot in. The device then lets the flaps close onto the foot. The user does the velcro straps themselves.

Latest illustration: `dafo_opener_v7.html` (open in a browser). Earlier versions (v1–v6) are kept only as history. **v6/v7 show a cam groove that does not work. See "Rejected ideas".**

The user's hand-drawn measurements are in `brace_measurements_sketch.jpg`.

---

## 1. Brace measurements (from the user; all mm)

Axes used everywhere: **x** = across the foot (0 = shell centreline, − = left, + = right). **y** = up (0 = inside of the sole). **z** = along the foot (0 = heel, + = toward the toes).

**Left = big-toe (medial) side.** Confirmed by the user.

### Along the foot (top view)
| part | length |
|---|---|
| Ankle opening (behind the flaps) | 90 |
| Flap span (where the two flap edges meet) | 40 |
| Toe plate (in front of the flaps) | 77 |
| Toe plate width | 84 |
| Toe plate height | 7 |

- The gap between the closed flap edges narrows **in a straight line** from **14 at the front** of the 40 mm span to **3 at the back**.
- The flap edge is 77 high at the back of the span and 59 high at the front.

### Cross-sections (looking from the toes toward the heel)
"Back" = back end of the 40 mm span; "Front" = front end.

| state | Back section | Front section |
|---|---|---|
| Closed: gap / height | gap 3, top 77, width 76; left flap reaches 32 in, right flap 41 in | gap 14, top 59, width 83; left 28 in, right 41 in |
| Partly open: gap / L height / R height | 39 / 86 / 90 | 39 / 60 / 67 |
| Fully open: gap / L height / R height | 79 / 89 / 92 | 72 / 66 / 72 |

The flap-edge points I derived (x, y), used in the code (`MEAS` in `calc/geom.js`):

```
back:  wall ±38   L closed (-6,77)     partly (-21.5,86)  open (-39.5,89)
                  R closed (-3,77)     partly (17.5,90)   open (39.5,92)
front: wall ±41.5 L closed (-13.5,59)  partly (-21.5,60)  open (-36,66)
                  R closed (0.5,59)    partly (17.5,67)   open (36,72)
```

For the partly-open points the sideways (x) position is **my assumption**; the user only gave the gap and heights.

### Stage 1 gauge fit results (user printed them, 2026-11-20)
- **Gap wedge (40 mm, 3 → 14 mm): fits perfectly.** The straight-line gap and its two end widths are confirmed.
- **Cross-section gauges: fit "mostly fine", with two differences:**
  1. **The sole is more rounded than the gauges, and there is an arch.** The gauges have a flat base. The real brace does not.
  2. **The top has a sharper slope than the gauges** (flap sides near the top are steeper than my curves). Exact meaning still to be confirmed with the user.
- No numbers yet for either difference. The flap-edge points (x, y) in the table above are not known to be wrong, but they were measured from a reference plane (which one is **not recorded**). Ask.
- Consequence: the tray cradle and heel cup must follow the real underside, not a flat plate. A scan of the brace would settle all of this (the user has a 3D scanner and offered one).

### Scan results (user's 3D scan + Fusion 360 sections, 2026-11-20)
Files in `scans/`: `brace-scan1.stl` (binary, 334k triangles, 16 MB, mm, bbox 103.5 x 130 x 256; user says it is very noisy, **not analysed yet**), `Brace-front1.dxf`, `Brace-back1.dxf` (both mm). Reader: `calc/dxf_spline.py`.
- **`Brace-front1.dxf` is a good closed-flap front section** (one spline). It matches the hand sketch closely: overall width 83.6 (sketch 83), height 62.0 (sketch 59), gap 14.4 (sketch 14), left flap reach 27.8 (28), right 41.3 (41). **This confirms the sketch's front numbers.**
- Its underside is **not flat**: the lowest point runs from y 0.5 on the right half to about y 1.8 in the middle and rises to 3-6 near the left corner (user's rounded base).
- My flat-base gauge misses this outline by 2 mm on average and 7 mm at worst.
- `Brace-back1.dxf` was a wrong export (two construction lines). **`Brace-back2.dxf` is the real back section** (one spline) and `Brace-bottom1.dxf` is the bottom view: the foot outline at **14 mm above the base**, plus two lines marking where the front and back sections were cut.
- Cleaned copies of all three profiles are in `scans/sections_clean.json` (200-300 points each, mm).

| | sketch | scan |
|---|---|---|
| Back: width / height / gap | 76 / 77 / 3 | **77.5 / 79.2 / 5.5** |
| Back: left reach / right reach | 32 / 41 | **30.8 / 41.2** |
| Front: width / height / gap | 83 / 59 / 14 | **83.6 / 61.5 / 14.4** |
| Front: left reach / right reach | 28 / 41 | **27.8 / 41.3** |

- **Sketch and scan agree within about 2 mm everywhere.** The scan is a little taller (2-3 mm) and the back gap is wider (5.5 vs 3), so the stems have more room than I assumed.
- The two cut lines are **40.3 mm apart** (sketch: 40).
- **The underside is not flat.** Front lowest point is y 0.5, back lowest point is y 2.7 (a 2 mm rise), and near the left corner of the front it rises to y 3-6. The front section's right half is the flattest part.
- The width of each section at 14 mm above its base matches the bottom outline at the same cut line (front 82.8 vs 83.7, back 60.5 vs 61.6), so the three files are consistent with each other.
- Bottom outline: **247 mm long, 90 mm wide** at its widest. It is widest near the toe end (88 mm) and has a long concave arch on the **left** (small-x) side, which fits left = big-toe side.
- **Mismatch to check:** along the outline, the heel end is 104.5 mm behind the back cut and the toe end is 102.3 mm in front of the front cut. The sketch has 90 and 77. The outline is at 14 mm height, so it includes the shell wall and rounded ends. The 90 / 77 may be inner opening lengths. Ask the user which lengths they meant.
- Section positions along the foot: the **front cut is 40 mm toward the toes of the back cut**, with the back cut 104.5 mm from the heel end of the outline.

### Scan registration and underside (2026-11-20)
- `calc/register_scan.py` fits slices of the noisy STL to the clean section splines. Front section lines up at scan z = -248.4 with median miss 1.6 mm; back at z about -287 with median 2.2 mm (but a bad tail, 80th percentile 7.6 mm). The two planes come out 38.4 mm apart (sections are 40.3). **So the scan is only good to about 2 mm.** Section frame = scan frame shifted by (dx 6.5, dy -70.5).
- `calc/underside.py` makes an underside height map in the section frame. Rough findings (noisy, plus or minus several mm): the **heel end is about 4 mm lower than the front cut**, the **toe end rises about 20 mm**, and the **left (big-toe) side is lifted 20-30 mm under the midfoot** (the arch). The lateral (right) edge is unreliable.
- X2D build volume (user): 256 x 256 x 260 mm (main nozzle), 235.5 x 256 x 256 (aux / dual nozzle). The brace is 247 mm long, so a tray around 290 mm long has to be printed in two halves.
- **Cradle plan:** flat tray plate plus 4 separate saddles (heel cup, two midfoot including an arch filler, toe), each up to about 15 mm high, 0.5 mm clearance, leaving the flap span free. Needs a clean watertight solid of the brace underside, which the user is making in Fusion Forms (STL, mm, same position as the scan).

### CAD status: tray and hooks (2026-11-20, OpenSCAD 2021.01, folder `cad/`)
Build with `sh cad/build.sh` (writes `cad/stl/`). Dimensions: `cad/params.scad` (hand-edited) and `cad/hook_params.scad` (generated by `calc/hook_params.py` from `scans/sections_clean.json`; do not edit by hand). Machine frame: X across (0 = brace centre), Y along the foot (+Y toward the toes, Y = 0 at the front cut), Z up (0 = lowest sole plane of the sections).
- **Built:** `base.stl`, `arm_left.stl`, `arm_right.stl`, `roller.stl`. All pass OpenSCAD's manifold check ("Simple: yes").
- **Tray: removed** (see the decision above).
- **Hooks:** roller OD 6 x 25 mm (on a 3 mm pin), 3 mm printed stem coming up through the gap, tilted to follow the flap tips (**tips rise 26 deg toward the heel**, not 19 as assumed earlier), finger bar 12 mm thick at Z 81-93, arm plate to the pivot at (+/-58, -10). Arm swing: left 9.2 deg, right 18.9 deg (to the sketch's open points). Roller centre sits 7.15 mm below each tip, 4.5 mm outward. **Roller-to-flap clearance is only 0.1-0.4 mm** (designed 0.3), so expect to adjust after the first print.
- **Stems fit the real gap:** at the rear end of the roller zone (25 mm behind the front cut) the two 3 mm stems leave 1.9 mm between them.
- **NOT built yet:** the saddles (user, in Fusion Forms), handles, bevel gears, ratchet, and the **spring-flip latch**. The arms are rigid for now, so this set only tests that the rollers sit under the flap tips and the arms sweep correctly.
- Viewer: `python3 -I calc/stl_views.py out.html [--sections] file.stl ...` renders solid top/front/side views, with the real sections overlaid. `calc/check_hook_fit.py` measures hook clearance to the real front section.

### CAD status: base, pivots and arm swing (2026-11-20)
- **Added `cad/base.scad`:** base plate 168 x 228 x 8 (top at Z = -50), two pivot modules (a pair of 18 mm pillow blocks per arm, 6 mm pivot rod, M3 grub-screw pocket), and the 4 rail end blocks. Each arm now has a 24 mm ear below its pivot that runs between two stop tabs: park stop at -7 deg, open stop at (full swing + 1.5) deg. `build.sh` now also builds `cad/stl/base.stl`. Pose the assembly with `-D thetaL=9.2 -D thetaR=18.9`.
- **Sweep test (arm vs base, OpenSCAD intersection):** left arm clear from -7 to +11.5 deg (the open stop is at 10.7), right arm clear from -7 to +20.4 deg, collides at -9 and +21.5. So both arms **swing freely through their whole range and the stops catch them**. Not tested: arms against the brace or the saddles (the saddles do not exist yet).
- **Horizontal loading fails (new finding):** the rollers are tilted 26 deg to follow the flap tips (62.0 at the front cut, 81.9 at 40.3 mm behind it). If the brace is pushed in horizontally, a roller that is 10 mm short of its final spot is already inside the flap material (2 mm below the tip line, flap surface is about 3.4 mm below). Loading has to slide the brace along the tip line: 40 mm forward while dropping 20 mm. This also applies to the rail tray as built (its rails are horizontal), so **the rail tray cannot load the hooks as drawn**.
- **Decision (user, 2026-11-20): no rail tray and no ramp.** The user lifts the brace and slides it in by hand, following the tilted tip line themself. The rail tray, bearings, rods and rail end blocks are gone. The old rail files are kept in `cad/old_rail_tray/` for reference only.
- **Current base (`cad/base.scad`):** one fixed plate, 168 x 250 x 8 mm (X -84..84, Y -147..103, top at Z = -50), the two arm pivot modules, and a saddle bolt grid (M4, X = -30/0/30, every 15 mm in Y, nut traps on the underside). Corner and edge M5 holes for fixing it to a table. Fits the X2D's 256 mm bed (main nozzle) with 3 mm to spare at each end, so print without a brim. The grid includes rows in the flap span (Y -40..0); the saddles should simply not use them. Arm sweep re-run on this base: left clear from -7 to 10.7 deg, right clear from -7 to 20.4 deg.
- **Loading, as now planned:** with the arms at home, lift the brace, put the toe plate between the arms and slide it forward (+Y) about 45 mm, along the tilted line (40 mm forward, 20 mm down at the end). The rollers enter the gap from the toe-plate side, where it is widest, and end under the flap tips. Arm-to-toe-plate gap is 7 mm each side (84 wide plate, 98 between the pillow blocks), so the brace has little sideways play.
- **Not yet checked:** the arms against the brace itself and the saddles. That is what the first print should test.

### CAD status: gears (2026-11-21)
- **Design:** straight bevel pair, 90 deg shafts, module 2, 12-tooth handle pinion and 24-tooth arm sector (2:1), 20 deg pressure angle, 8 mm face, **0.6 mm backlash** (0.3 mm would bind in FDM). Only a 4-tooth sector of the 24-tooth gear is built (the arm turns 9-21 deg, the pinion twice that).
- **Verified:** (1) `calc/bevel.py` exact spherical-involute teeth; its sphere simulation shows +/-1.4 deg (0.6 mm) of free play at every arm angle from -11 to +21 deg. (2) **3D interference tests in OpenSCAD** (arm-gear blank intersected with the posed pinion): zero overlap at 7 different arm angles on both sides (left -7, 4.6, 9.2; right -7, 0, 9.5, 18.9), and clear overlap when the pinion is turned 3 deg off in either direction (the negative controls), so the test can detect a jam. The frame matrices in `gear.scad` were checked against the maths for both sides. **Not tested:** an arm angle between the sampled ones, and real printed tooth fit.
- **Machine layout:** gear apex on each arm's pivot axis at Y = -24.5 (`GY_A`); the sector gear is fused to the arm over its Y range (-21 to -6). The pinion axis runs across the machine, outward, at 90 deg to the arm's pivot axis, on a 6 mm shaft through a tower on the base (`tower()` in `gear.scad`, added to `base_all()`); the lever clamps to the shaft outside the tower with an M3 pinch screw. The base is now 232 x 250 mm (X2D bed 256 x 256) to carry the towers.
- **Files:** `calc/bevel.py` (`python3 -I calc/bevel.py --emit` rewrites `cad/bevel_data.scad`), `cad/gear.scad`, parts `arm_left_geared`, `arm_right_geared`, `pinion` (x2 per machine), `lever` (x2) in `cad/stl/` via `sh cad/build.sh`. Hand-posing: `-D part=geared_assembly -D thetaL=9.2 -D thetaR=18.9`. Each render takes about 2 minutes.
- **Part sizes (mm):** base 232 x 250 x 61; geared arms 75-89 x 48 x 132; pinion 28 x 28 x 16; lever 200 x 20 x 12.
- **Hardware:** two 6 mm steel pivot rods (about 60 mm), two 6 mm steel pinion shafts (about 60 mm), M3 grub screws and pinch screws, M4 bolts for the saddles.
- **Pinion mounting:** a printed tower on the base (22 mm long, inner face 32.5 mm out from the arm's pivot axis, top 12 mm above the axis) carries a plain 6.15 mm hole; the 6 mm shaft runs through it. The pinion (hub at 26-32 mm axial, teeth 17-24 mm) clamps on the shaft inside the tower with an M3 grub screw; the lever clamps outside it (hub at 55-67 mm). Both hubs stop within 0.5 mm of the tower faces, which holds the shaft in place along its length. No bearing: a brass or PTFE bushing in the hole is advisable.
- **Arm gear vs tower check (2026-11-21, Python over the real STL, arm swept -7 to +11/+21 deg):** the furthest the geared arm reaches toward the tower is 24.8 mm from the pivot axis (the gear tooth tips), against a tower inner face at 32.5 mm, so **7.7 mm clearance on both sides**. The two posed full-assembly renders (home, and fully open) built without errors (Simple: yes).
- **Not done:** handle ratchet and thumb release, adjustable stop screw, return spring, the **spring-flip latch** (arms still have rigid fingers), and any check of the arms against the brace and saddles (the first print should test this).
- **Tooling gotchas (so nobody repeats them):** (1) OpenSCAD 2021.01 renders the geared assembly in about 2 minutes, so run posed renders in the background with explicit output names; a shell loop with `set --` once produced empty file names. (2) Pose angles are set with `-D thetaL=... -D thetaR=...` (this worked for the earlier base and arm poses); one posed geared-assembly render hit a 'syntax error in parts.scad line 39' that was not reproduced, and its cause was never found, so re-run if you see it. (3) `calc/stl_views.py` renders solid views from any STL (`--sections` overlays the real front and back cross-sections).

### Pivot rods and latch analysis (2026-11-21)
- **Pivot rods now held by shaft collars** (one on each end, outside the pillow blocks), not by a printed grub screw. Rod 60 mm long, collar 6 mm bore x about 13 OD x 6 wide (check the collars you buy). `cad/base.scad` no longer has the grub-screw pocket; `parts.scad` has `pivot_rod()` and `collar_shape()` for assembly views only. `base.stl` rebuilt (Simple: yes); the geared full-assembly renders were NOT re-run after this change (they take about 7 min).
- **Finger flip geometry (calc, `calc/finger_torque.py`, `calc/latch.py`):** during the flip, the two rollers stay at least **26 mm apart** (centre to centre), so the fingers cannot hit each other. The flip is about the finger pivot Q on each arm.
- **Key finding: the flap holds the finger hooked, even at the release point.** The flap's force on the roller pushes the finger toward the hooked position until the flap is about 70% open (left) or 100% open (right) on the way back, then it starts helping the flip. So the release spring must beat the flap force. With the flap force assumed to fall linearly from 20 N at full opening (an **assumption**; the user measured 20 N at the farthest point they tried, not the force-vs-opening curve):
  - **Left finger at 40% open:** flap holds with about 156 N*mm. A 250 N*mm spring flips it with 94 N*mm to spare.
  - **Right finger at 40% open:** flap holds with about 285 N*mm. A 400 N*mm spring flips it (115 N*mm spare); 250 does not.
  - At about 10-20% open either spring size works easily, but then the roller is close to the foot when it is released (not yet checked).
- **Pawl load on the opening stroke:** while the arm opens, the flap and the spring both push the finger toward flipped, so the pawl holds the finger hooked against about 590-680 N*mm of flap torque plus the spring: **roughly 33-37 N at a 25 mm radius** (21-24 N if the flap force is only 10 N). That is a lot for a printed pawl; it needs a thick pawl in a tough material, or a steel pin.
- **Rejected for release:** driving the flip directly with a ramp (no spring) has the same 60-90 deg pressure-angle problem as the old cam groove.
- **Open design questions:** (1) force-vs-opening curve for each flap (user could measure at half open); (2) the release point (40% open is arbitrary; earlier clearance checks used it); (3) spring type: a 250-400 N*mm torsion spring is a stout one (about 2-3 mm wire), so check what is available at 6 mm bore; (4) cocking force during reset: about 10-16 N at the pawl radius.
- **Latch CAD is NOT built.**

### Latch update (2026-11-21, after the user's force reading)
- **User confirmed 2 kg (20 N) per flap, and the luggage scale reads zero at half open.** So the flap force is far below the scale's resolution by 50% open. The force is probably very nonlinear (most of the 20 N appears near full opening). Force law modelled as F = 20 N x t^n (t = fraction open); `calc/latch2.py` tabulates n = 1..5.
- **Flap holding torque on the finger at the release point (N*mm, per `calc/latch2.py`):** if n = 1 (straight line) the left holds with 156 and the right with 285 at 40% open; if n = 2, 62 and 114; if n = 3 or more, **under 50 at 40% open, under 25 at 30%**. The scale's zero reading (below about 5 N at 50% open) is consistent with n of 2 or more, so **a spring of about 150 N*mm should flip either finger at 40% open** (spare torque at least 36 N*mm on the right if n = 2, much more if n is larger). Still an assumption.
- **Pawl load on the opening stroke** (spring 150 N*mm, radius 25 mm): about **30-33 N**, whatever n is. It is dominated by the flap's pull near full opening, which the user measured, so this one is safe to use. A printed pawl needs a steel pin or a thick tough part.
- **Early release works geometrically.** After the pawl lets go, the roller clears the flap after only **8-12 deg of finger flip**, whatever the release point (10-40% open). The flap then closes with a **gap of at least 23 mm (left) / 31 mm (right)** between the roller and the closed flap at a 45 deg flip, and 33 / 44 mm at 60 deg. So the release point can be moved to about 10-20% open without trouble from the roller.
- **Not yet checked:** how the roller leaves the gap between the flap and the foot (the foot is not modelled), and whether the pawl's trip tab can be placed to release at that angle with the printed stops around. Still no latch CAD.
- **Terms for the user:** a *pawl* is a small hook or pin that drops into a notch to stop a part moving one way (as in a ratchet). Here it holds the sprung finger down until the trip tab knocks it out.

### Release point limit set by the foot (2026-11-21, `calc/foot_limit.js`)
- The hooked roller sits **between the flap and the foot**, so once the closing flap is nearly on the foot, the roller is already inside the space the foot occupies. If the finger has not released by then, the roller is trapped (the original problem). The check: slide the hooked roller (as at the scanned front section) back toward the closed position and see where it would touch the foot, with the foot surface assumed to start a given distance inside the scanned outer surface (shell 1.2 mm thick at the edge, plus any liner or sock).
- **Result:** the roller reaches the foot at roughly **t = 0.4 (left) / 0.1-0.2 (right)** of the opening for a 1.2 mm skin, at about **0.3 / 0.1** for 3 mm, and at **0.1 / 0.0** for 5 mm. The left roller reaches the foot sooner than the right because it sits lower and the left flap is smaller. A real foot has a sock and its own shape (assumed here to follow the shell), so these are rough.
- **Design rule (superseded below):** release no later than about 50% open on the left and 30% on the right. **See 'Finger flip pivot search' for the corrected release point (about 50% on both).** The earlier clearance results (rollers clear the flap after 8-12 deg of flip) show a flip that fast is feasible.
- **User's design instruction (2026-11-21):** **no sharp corners** on the arm where it holds the dowel (and on the finger and pawl), because they would poke the foot if they touched it, or the user's fingers while freeing a stuck hook. Round all outer edges, minimum 2 mm radius, 3 mm where there is room.

### Finger flip pivot search (2026-11-21, `calc/flip_path.js`, `calc/pivot_search.js`, `calc/flip_collide.py`, `calc/finger_layout.py`, `calc/pawl.py`)
- **Release near the end of the closing stroke does not work with a flip about the arm-top pivot Q.** The roller has to leave by moving inboard, but it sits outboard of the flap tip and the sheet is in its way, so for a few degrees of flip it must push the 1.2 mm sheet (worst dip into the sheet: 2.6 mm at 10% open, 0.8 mm (left) / 1.4 mm (right) at 40% open, **0.2 mm (left) / 0.8 mm (right) at 50% open**). A thin flexible sheet can give a fraction of a millimetre, so **about 50% open is the earliest sensible release**. A search of other pivot positions found **none that works at 30% or 40% open on the right**; at 50% a pivot about 40 mm inboard of the roller and 40-55 mm above it works on both sides (flip about 8 deg).
- **The foot limits the other end:** release no later than the foot limit above (left roller touches the foot at about 40% open for a 1.2 mm skin, right at about 10-20%). So the window is roughly **50-60% open on the left and 50-100% on the right: aim for about 50% on both.**
- **Both fingers flipping together (45 or 90 deg) do not collide** at 40-50% open (stems clear of each other). At 20% open they would at 90 deg.
- **Spring:** a rubber band or O-ring between a peg on the finger's rear cheek (radius 24 mm from Q) and a peg on the arm horn gives about 190 N*mm per band at the start of the flip, falling to about 18 at 55 deg. One to two bands is enough if the flap holding torque at 50% open is under about 100 N*mm (the force-law table in `calc/latch2.py`; true for n of 2 or more). Band stiffness (0.35 N/mm) is a guess.
- **Pawl geometry (unresolved):** in my first layout the pawl nose sits inboard of its pivot, which turns the dowel's downward push into a force that **releases** the pawl. The pivot has to be moved to the other side of the nose (a self-locking layout), or a different catch used. Not yet worked out.
- **CAD status:** nothing built. `cad/params.scad` has new finger/latch parameters (not yet used) and `cad/round.scad` has rounded-edge helpers.

### Release at full open instead of 50% (2026-11-21, `calc/flip_path.js`, `calc/full_open_exit.js`)
- **User asked** whether the rollers are needed (the shell is smooth and has little friction). **They are not for friction.** The roller was there so the edge would roll on it as it tips from flat to upright; with a smooth shell a plain rounded rod works, so the roller can become a fixed, smooth, rounded bar (no pin, no sleeve, fewer parts). The 25 mm length stays (spreads the load), and it should be polished or printed smooth.
- **Release at FULL open works cleanly (new):** with the arm fully open the roller does not push the sheet at all (clearance +0.6 mm left / +1.1 mm right at 0 deg of flip, +3 to +4 mm by 10 deg) because the sheet is almost upright and the roller sits right at its edge. After a 45 deg flip and the arm easing back to park with the flap fully closed on the foot: min gap to the closed flap **22 mm (left) / 28 mm (right)**, to the foot **15 / 23 mm** (35 deg: 16 / 20 mm and 8.5 / 14 mm; 60 deg: 31 / 39 and 26 / 36 mm). So **release at full open is both geometrically clean and leaves the roller far from the foot.**
- **What it costs:** the flap springs shut on the foot while the arm is still out, so the closing is **not guided by the hook** (the flap closes by its own spring, not slowly under hand control). Since the user's concern is getting the foot in and out, this is probably acceptable; **it needs the user's OK**.
- **Why this changes the design (if accepted):** the finger no longer needs an automatic trip at 50% open. The user pushes the handle to the stop and then flips the finger by hand or by a second lever or button, instead of a pawl, trip post and spring. That removes the whole latch problem (pawl self-locking, band spring, trip tab).

### Automatic release at about 50% open: 2D latch design (2026-11-21, `calc/latch2d.py`, `calc/latch2d_v2.py`)
- **User decisions:** (1) the hook should NOT be a pin roller (the shell is smooth); use a fixed, rounded 25 mm bar. (2) **Full-open release is rejected:** the flap would shut on the foot with force. The user releases by hand gently, one side at a time. **Build the automatic release** (the user's wording: "try the automatic release"). At 50% open the flap force is small (the user's scale reads zero), so the final closing is gentle.
- **Mechanism (sear latch):** a **dowel** on the finger sits on the nose of a small **rocker** (sear) pivoted on the arm. The finger's spring pushes the dowel down onto the nose, and a stop keeps the rocker from turning that way, so the latch is **self-locking**: the load presses the rocker onto its stop. A fixed **trip post** on the base meets a **leaf** (a small blade) on the rocker tail as the arm swings back. The leaf is a hinged blade that folds flat when the post passes it on the way OPEN, but is rigid on the way back, so the post turns the rocker and frees the dowel. The finger then flips under its spring (one or two rubber bands).
- **First layout was wrong** (the pawl pivot on the wrong side of the nose, and a tall wall that jams the post). Left-side simulation of the revised layout (post radius 2.5, rocker pivot 17 mm below the finger pivot, dowel radius 2): it **closes and opens** with the leaf top 8 mm above the finger pivot, a 3 mm bevel on the leaf, wall top at or below 0 mm, blade at u = -30 mm (all 'inboard = +u, up = +v' from the finger pivot). Rocker turns up to about 13 deg, the leaf folds up to about 27 deg, and the nose clears the dowel at arm angle 3.7 deg (about 40% open) for a trip set at arm 7.5; **moving the trip to 8.5 deg gives release at about 4.7 deg (50% open)**. The sheet-pushing limit says 50% or later, so the post needs to sit for 8.5 deg (left). The right side has not been simulated yet and will have its own numbers (different swing and roller offset).
- **Sensitivity:** about 1 deg of arm angle is 1.8 mm at the post (101.6 mm from the arm pivot), so the release point moves a lot with small errors. **The post bracket must be adjustable (slotted).**
- **Forces (rough):** at the release point the dowel load is only the finger spring (about 8 N), so the post only needs about 2 N to turn the rocker; the large 30 N pawl load only occurs on the opening stroke, when the rocker is held against its stop.
- **Hook bar:** to be a fixed rounded bar (no pin, no sleeve); `roller.stl` is no longer needed.
- **Not yet built:** finger, rocker, leaf, post bracket and spring pegs in CAD; rounded arm corners. **Not yet simulated:** the right side; friction; the leaf's return spring.

### First printable set (2026-11-21): STLs in `cad/stl/`, no latch yet
- **Parts:** `base.stl`, `arm_left_geared.stl`, `arm_right_geared.stl`, `pinion.stl` (x2), `lever.stl` (x2), `pivot_shaft.stl` (x2), `pinion_shaft.stl` (x2). Rebuild with `sh cad/build.sh`. All built with "Simple: yes".
- **Changes this round:** (1) the pin roller is gone: each hook is now a **fixed rounded capsule bar** (6 mm across, 25 mm long) on a rounded 3 mm stem; (2) **all outer edges rounded** (arm plate 2.5 mm, hook bar and stem 1.4 mm, finger bar 2.5 mm, lever 3 mm; hubs chamfered), as the user asked, so nothing sharp can poke the foot or fingers; (3) printed shafts added (`cad/shaft.scad`): 5.85 mm diameter (0.15 under the 6.15 mm holes), 10 mm x 3 mm head, an E-clip style groove 4 mm from the free end. Pivot shaft 56 mm, pinion shaft 74 mm (lengths checked against the holes). **The clip size is unchecked; the groove (4.7 mm dia, 1.2 wide) may not match any real clip, and a 4.7 mm neck on a printed 5.85 mm shaft is weak.** Use two printed or M3 cross-pins or a drop of glue instead if it will not hold.
- **Checks run:** both geared arms swept against the base and towers at -7, 0, full and just past full (left 9.2/10.7 deg, right 18.9/20.4): all clear. Hook-to-flap clearance at the front section: left 1.4 mm, right 0.9 mm (the rounded bar needs more room than the old design's thin stem). Sizes (mm): base 232 x 250 x 61; arms 74-89 x 48 x 132; pinion 28 x 28 x 16; lever 200 x 20 x 12; shafts 10 x 10 x 56/74. **Not opened in a slicer.**
- **The hooks are still rigid.** With the brace in place and the arms opened and let back, the hooks stay between the flap and the foot (that is the trapped-hook problem). So this set can only be tried **with the brace empty**. The latch (sear + trip post + finger on a pivot) is simulated in 2D for the left side only and is not in these files.
- **Not included:** the handle ratchet and thumb release, the adjustable stop screw, any return spring, and the saddles (the user makes them in Fusion). No pivot-rod collars needed for the printed shafts (they have heads).

### HANDOFF: where things stand (2026-11-21), read this first in a new session
- **Printable and checked on paper:** `print_set/` (base, 2 geared arms, 2 pinions, 2 levers, 2 pivot shafts, 2 pinion shafts). Rigid hooks, so **test with the brace EMPTY**. Not yet printed or opened in a slicer. Arms swept against the base and gear meshing verified (see the gear and CAD status sections).
- **Latch is NOT built.** The 2D search found a sear layout for the LEFT side only (dowel on the finger resting on a small rocker, a trip post on the base turns the rocker on the closing stroke, release at about 50% open, `calc/latch_path.py`, `calc/latch_layout.py`). It passes with only about 1 mm of margin, the rubber-band spring gives only about 80-100 N*mm (want about 150), the right side is not designed, and the finger is not yet a separate part (the hook is fused to the arm). The assistant declined to generate unverified latch STLs and offered: (a) print the current set first, (b) a left-side-only latch test rig on a board, or (c) a by-hand release lever per finger. **The user has not chosen yet.**
- **Settled user decisions:** no rails or tray (the user lifts and slides the brace in by hand along the tilted tip line); no sharp corners anywhere; hook is a fixed rounded 25 mm bar, not a roller; automatic release at about 50% open (not full open, because the flap would slam on the foot); 2 kg (20 N) per flap; left = big-toe side; the user models the saddles themself in Fusion 360 Forms; prints on a Bambu X2D (PETG or PLA-Tuf); OpenSCAD 2021.01 is installed at `/Applications/OpenSCAD-2021.01.app`.
- **Next steps:** user prints the set and reports shaft fit and gear mesh; then decide the latch route above; the user's saddles and a check of the arms against the brace are still to do.
- **Folder contents to keep together:** `DAFO_DESIGN.md`, `brace_measurements_sketch.jpg`, `scans/` (the 16 MB `brace-scan1.stl` is only needed to rerun `calc/load_scan.py` and the registration scripts), `calc/`, `cad/`, `gauges/`, `print_set/`. `dafo_opener_v1..v6.html` are history only; `dafo_opener_v7.html` still shows the rejected cam groove.

### Shell and forces
- Flap thickness: **1.2 at the edge**, thickening to 2 lower down and 3 at the sole.
- The liner is only around the ankle and the toes (it adds 1–2). **There is no liner on the flaps.**
- Opening force: **2 kg (≈20 N) per flap**, measured by the user.
- Shell material: polypropylene. **Do not modify the brace** (no drilling, gluing or heating).

---

## 2. Current design (v7 + the spring-flip fix)

### Overview
1. **Loading (under review, see 'CAD status').** The brace goes in toes first, so the rollers end up under the flap tips. **A straight horizontal slide does not work** because the tips rise 26 deg toward the heel (checked 2026-11-20): entry has to follow the tilted tip line, about 40 mm forward and 20 mm down. The first design used a horizontal rail tray (110 mm, later 45 mm); the user proposed dropping the rails and sliding the brace in by hand.
2. **Two swing arms, one per flap.** They are outside the shell and swing on pivot shafts that run along z.
3. **Hooks.** Each arm carries a finger with a **25 mm roller**. The roller lies along the flap edge, tucked about 4 mm under it.
4. **Handles.** One per side. Pushing the handle forward swings its arm outward through bevel sector gears at **2:1**. A handbrake-style ratchet holds the arm with a thumb-button release. An adjustable stop screw sets the maximum opening.
5. **Release.** On the closing stroke, once the flap is about **40% open**, the finger **snaps up on a spring**. The roller leaves the edge and the flap closes onto the foot. **Nothing is left between the flap and the foot.**
6. **Reset.** The arm returns to a park position with the finger still up. When the tray is pulled out, the arm drops to home and the finger re-latches.

Nothing passes over the foot opening, which the user specifically required.

### Arm geometry (mm, front section; x/y as above)
| | left (medial) | right (lateral) |
|---|---|---|
| Arm pivot P | (−58, −10) | (58, −10) |
| Finger pivot Q at home | (−46, 84) | (46, 84) |
| Roller centre K at home | (−17.5, 55.6) | (4.5, 55.6) |
| Arm length P→Q | 94.8 | 94.8 |
| Finger length Q→K | 40.2 | 50.3 |
| Arm swing to fully open | **12.3°** | **21.2°** |
| Arm angle at release (40% open) | 4.7° | 8.3° |
| Worst roller-to-edge tracking error | 1.4 | 2.6 |

- The arcs about P pass within 1–3 mm of every measured closed and open point.
- The hooks act in the **front 25 mm** of the 40 mm span, z ≈ 105–130 from the heel. The gap there is 14 → ~7 mm.
- The arms and pillow blocks stay at least 49 mm off the centreline, so the 84 mm toe plate passes between them.

### Hook
- Roller: **Ø5 × 25 mm**, acetal sleeve spinning freely on a Ø3 pin, with a tapered or rounded toe-end so it threads in.
- Stem: 1.5 mm plate. It comes up through the gap between the flaps to the finger. Two stems need about 7 mm of gap, which is available at the back end of the rollers.
- Load: 20 N spread over 25 mm ≈ 0.8 N/mm of edge.
- **The user's requirement:** contact along at least 2–3 cm of the edge, like two fingertips. A point contact would just flex the thin flap and slip off.

### Forces
- Arm torque ≈ **1.5 N·m (left), 1.7 N·m (right)**.
- Through 2:1 gears on a 200 mm handle, that is about **4 N (0.4 kg) of push**.
- Size parts for stiffness, not strength.

### Release mechanism: spring-flip finger (replaces the cam groove)
- The finger pivots at Q on the arm. A torsion spring pushes it **up** (flipped). A latch holds it **down** (hooked).
- A **trip tab, fixed to the base,** knocks the latch when the arm passes about 40% open on the **closing** stroke. On the opening stroke the latch must pass the tab without tripping. Use a one-way (pivoting) tab or a pawl that only catches in one direction.
- Flip angle: **35–60°**. Verified foot clearance on the way back from release to park: 35° → 16 mm (L) / 20 mm (R); 45° → 22 / 28; 60° → 31 / 39 (`calc/snap.js`).
- Reset: on the home stroke with the tray out, a fixed ramp pushes the finger back down until the latch catches.
- **Not designed yet.** This is the next real engineering task: latch, trip tab, spring, reset ramp, and how the tray interlocks with park and home.

---

## 3. Rejected ideas (do not reintroduce)
| idea | why it was dropped |
|---|---|
| v1: tower behind the heel with long arms | Long cantilever; it would flex 5–20 mm under load. |
| v2: lead screw with drop-in blades | Too slow. The blades had to be fitted one at a time, which was fiddly. |
| v3/v4: bridge with a centre handle over the foot | The handle blocks the foot. A straight slide can't follow a flap edge that **rises** 7–15 mm as it opens. |
| v4: lowering the hooks onto the brace | The hooks land on top of the closed flaps. Loading the brace toes-first under the hooks works instead. |
| v5: C-clip that grips the flap edge | The edge tips about 90° as it opens while the arm only turns 12–21°. A plain roller is simpler. |
| Point pin hook | The thin 1.2 mm flap flexes and slips off. Contact must be ≥ 25 mm along the edge. |
| **v6/v7: cam groove that flips the finger** | Calculated pressure angle **60–90°**; it jams (the limit is 30–45°). Foot clearance on the left was only 0.8 mm (`calc/groove.js`). The v6/v7 pages still *show* this groove, which is **out of date**. |

---

## 4. Build plan

The user has a **Bambu X2D**. Prototype everything in print first, then send the final parts to SendCutSend.

Materials: **PETG or PLA-Tuf** for the mechanism. ABS isn't needed. PLA is fine for gauges.

### Stage 1: fit gauges (PLA, ≈1 h)
- Make flat 3 mm cut-out profiles of the Back and Front cross-sections: closed, partly open and fully open. Also make a top-view outline of the 40 mm span showing the 14 → 3 gap.
- The user holds them against the real brace to confirm the numbers above.
- **Do this before anything else.**

### Stage 2: one-side test rig (PETG, overnight)
- One arm, finger, roller, handle and spring-flip latch, clamped to a board beside the brace.
- It tests:
  - whether the roller lifts the flap without slipping;
  - whether the release lets go cleanly at about 40% open;
  - how the latch and tab feel.

### Stage 3: full printed machine (PETG / PLA-Tuf)
- Parts: base, tray and rails, both arms, pillow blocks, bevel sector gears, ratchet, handles.
- Bought hardware: Ø3 pin, Ø6–8 pivot shafts, bearings or bushings, M3/M4 screws, torsion springs.

### Stage 4: SendCutSend
- Base plate and pillow-block plates in 3/16″ aluminium.
- Arms in 6 mm aluminium.
- Hook stems in 1.5 mm stainless.
- Gears, ratchet and rollers can stay printed or be machined.

### Tools
- CAD: **OpenSCAD** (parametric, text-based, so it's easy to edit after fit tests). Installed (see section 5).
- Keep every dimension in one shared file (e.g. `params.scad`) mirroring the tables above.
- Export STL or 3MF for the X2D, and DXF for SendCutSend.

---

## 5. Open questions / next steps
1. **OpenSCAD is installed** (user installed it by hand): `/Applications/OpenSCAD-2021.01.app/Contents/MacOS/OpenSCAD`. Verified it runs and exports STL from the command line (`OpenSCAD -o out.stl in.scad`). It is the 2021.01 release, so avoid newer-only features. The user previews STL files in macOS Preview.
2. Stage 1 gauges are **done**: `gauges/make_gauges.py` writes STLs to `gauges/stl/`. Wait for the user's fit-check results, then update section 1 and re-run the script.
3. Design the spring-flip latch and trip tab, and re-run the clearance checks with the real part shapes. Opus recommended.
4. Design the bevel sector gears (2:1, about 25° and 42° handle swing) and the ratchet. Opus recommended.
5. Update the illustration (v8) to show the spring-flip release instead of the cam groove.

## 6. Files
| file | contents |
|---|---|
| `DAFO_DESIGN.md` | this spec |
| `brace_measurements_sketch.jpg` | the user's hand-drawn measurements |
| `dafo_opener_v7.html` | latest illustration (cam groove panels out of date) |
| `calc/geom.js` | arm and edge geometry model (from v7). Run with `node` |
| `calc/snap.js` | spring-flip foot-clearance check |
| `calc/groove.js` | cam-groove pressure-angle check (shows why it was rejected) |
| `calc/lip.js` | roller roll-off check against the 1.2 mm flap |
| `gauges/make_gauges.py` | generates the Stage 1 STL fit gauges (pure Python, no CAD program needed). Edit the numbers at the top, re-run `python3 -I make_gauges.py` |
| `gauges/stl/` | the 7 gauge STL files |
| `scans/` | brace scan (STL), Fusion 360 section DXFs (front1, back2, bottom1; back1 is a bad export), and `sections_clean.json` |
| `calc/dxf_spline.py` | reads a Fusion 360 DXF spline into (x, y) points |
| `cad/` | OpenSCAD: `params.scad`, `tray.scad`, `hook.scad`, `parts.scad`, `build.sh`, `stl/` |
| `calc/bevel.py`, `cad/gear.scad`, `cad/bevel_data.scad` | bevel gear maths, CAD modules and generated tooth data |
| `calc/hook_params.py`, `calc/hook_geometry.py`, `calc/check_hook_fit.py`, `calc/stl_views.py` | hook placement from the real sections, fit check, STL viewer |
| `calc/load_scan.py`, `calc/register_scan.py`, `calc/underside.py` | load the noisy scan, register it to the sections, and map the underside |

### UPDATE (2026-11-21, later): hand-release fingers and modular base
- **Finger split from the arm** (`cad/finger.scad`, parts `finger_left/right`, `finger_pin`, arm now `arm_core`): the finger pivots at Q on a printed 5.85 pin between two cheeks around a tongue on the arm. A ledge on the tongue is the home stop; a neck on the tongue stops the flip at about 40 deg (`FG_FLIP`); a rubber band between a post on the arm and a post on the finger is an over-centre spring (dead centre half-way through the flip). A thumb tail (135 deg from +u, 38 mm long) with a pad flips the finger by hand. **The user chose the hand-release route.**
- **Checked (OpenSCAD intersections, `/tmp` scripts, not saved):** arm vs finger clear at 0 and 40 deg, contact at 41.5 (both sides); fingers clear of the base at home and full swing at flip 0 and 40; left vs right finger clear at 25/50/75% open with both flipped 40, **but they touch when both arms are at HOME with flip >= 10 deg**, so reset both fingers before the arms go home. Not checked: tail reach for a thumb, the band's real force (estimate only ~20 N*mm of holding torque), and release effort (about 14 N at the thumb pad against the flap load, estimated).
- **Modular base** (`cad/base_modular.scad`, parts `module_left/right`, `strip`): see `print_set/BASE_INTERFACE.txt` and `print_set/base_interface.dxf` (made by `calc/modular_dxf.py`). M3 half-lap joints; strip has lips on all four sides so it prints upside down; the user's heel and toe plates carry the tongues. Checked: no overlap between strip and modules; no geometry lost from the old pivot modules and towers.
- **Tooling:** OpenSCAD 2021.01 runs in WSL from an AppImage at `~/opt/openscad` (wrapper `~/bin/openscad`, use `QT_QPA_PLATFORM=offscreen`); Python venv with numpy/scipy at `~/venv-dafo`. `cad/build.sh` uses `openscad` from PATH.
- **Not done:** slicer check of any part, saddles, handle ratchet, stop screw.

### UPDATE (2026-11-22): v2 = equal swing, 3:1 gears, click-detent lever, cross-bar, pull-out release  -- READ THIS FIRST, it supersedes the finger/thumb-release design above
Old set (2:1 gears, finger split, 190 mm levers) is in `backup_v1_20261122/` (cad + print_set).  `cad/finger.scad` is still in the folder but no longer included.

**Decisions made with the user (all discussion, then "go ahead"):**
- The brace is NOT held: it sits free on the base and may slide sideways (about +-7 mm), so the two flaps share the opening by force balance, like hands prying them open.  Therefore both arms swing the SAME angle: `SWING = 15` deg (was left 9.2 / right 18.9; sum 28 -> 30 so the total opening is about 2 mm larger).  Hook positions at 15 deg: left hook moves about 18 mm outward, right about 18 mm (was 10.9 / 23.7 mm).  NOT checked against the scan: hook path vs flap tips beyond the measured open pose; medial flap force at the larger opening.
- No thumb release, no finger.  The arm carries the old fixed hook (`arm_hook()`).  Release = the user pulls the brace (with the foot) out BACKWARD and slightly UP along the 26 deg tilted tip line (the reverse of loading, about 25 mm of hook length plus margin); the flaps slide off the rear end of the hooks and close.  Sequence: brace on base, lever pushed forward (vertical -> 45 deg) = flaps fully open, foot in, lever pulled back to about 75 deg (flaps partly closed on the foot), pull brace out backward/up, lift foot, push lever back to vertical.  Not tested.
- Bevel ratio 3:1 (`RATIO`): Z1 12 / Z2 36, module 1.75 (calc/bevel.py, was 2:1 module 2).  Lever angle = 3 x arm angle: 15 deg arm = 45 deg lever (90 -> 45).  Mesh check on the sphere: free play 3.2 deg of pinion (0.59 mm at the pitch circle) at all arm angles -3..17.5.  Lever torque for the same flap load is 1/3 of the 2:1 value.
- Lever: 240 mm bar (longest that fits a 256 mm bed diagonally; 300 did not), 16 x 8 bar, 68 mm disc, 16 mm hub with an M3 grub screw.  Lever park = vertical (90 deg), open = 45 deg (`LV_PARK`, `LV_OPEN`), measured from +Y (toward toes) toward up.  The pinion axis is at Y = -24.5, which is mid-foot (the foot outline runs -142.3 .. +102.3; midpoint -20).  A cross-bar at radius 190 mm is at Y about +110 at 45 deg, high above the toes (toe tip at Y +102, toes only about 20 mm above the sole).
- Click detent (`LV_CLICK` = 5 deg of lever = 1.67 deg of arm, 10 clicks): a bought M8 x 1.25 ball-nose spring plunger (20-40 N) in each tower presses its ball on a 10-dimple arc on the inner face of the lever disc (cone dimples r 2.3 x 1.2 deep at the plunger radius 22.7).  Symmetric: it clicks both ways.  Holding torque needed about 0.43 N.m per lever (estimate: 20 N flap load x 65 mm lever arm / 3), so tangential hold at the dimples must be >= 19 N: that needs a plunger of about 25+ N.  The plunger's nut sits in a hex recess in the tower's OUTER face (the nut is the thread; adjust from the inner side).  All plunger numbers (`PL_*`, `DIMPLE_*`) are parameters - they depend on the plunger you buy.
- Lever stops: a printed Ø10 peg on each tower's outer face rides in an arc slot in the lever disc; the slot ends are at exactly 90 and 45 deg (+-0.3 deg).  This protects the gear teeth (a 30 N push at the tip would otherwise put about 860 N on a tooth).  The arm-ear stops on the module are now only a backup at -2.5 and +17.5 deg arm.  Checked: peg clear at 90 / 45 / mid, contact at 0.6 deg past either end, both sides.
- Cross-bar (`cross_bar.stl`): 225 x 36 x 22 between the two lever bars, M4 self-tapping screws into 3.4 mm pilot holes (2 per end, 22 mm apart) through the 4.4 mm lever slot (radius 150..225 mm).  A rigid bar forces equal lever angles, which is why the swing had to be made equal.

**Geometry changes:** tower moved/shortened (axial 40.5 .. 54.5, was 32.5 .. 54.5), rear grown to Y -52 (module foot y -58 .. 12, |x| 44 .. 118); lever disc inner face at axial 55.1 (0.6 mm from the tower); pinion hub axial 34 .. 40 (pinion teeth end at 32.1); pinion shaft 53 mm.  Tower hull no longer flares in X (the first version clipped the lever disc and the pinion hub; found by the collision checks).  New parameters in `cad/params.scad`: SWING, RATIO, LV_*, DISC_D, DET_*, PL_*, DIMPLE_*, PEG_*, CB_*, LINK_*.  Parts now: module_left/right, strip, arm_left/right_geared, pinion x2, lever x2 (right-hand STL; mirror for left), cross_bar, pivot_shaft x2, pinion_shaft x2.  `cad/build.sh` builds exactly these.

**Checks run (OpenSCAD intersections, scratch harness in /tmp, not saved):** lever vs module at arm 0 / 7 / 15 both sides: clear.  Pinion vs module: clear.  Arm vs module at 0 and 17.5: clear (at -2.5 the ear just touches its stop tab, as designed).  Lever vs arm and pinion: clear at 0.  Cross-bar vs levers and arms at 0 and 15: clear.  Arm vs strip: clear.  Gear mesh solids (arm + pinion): clear at arm 0, 15 and, left side, 7.5; right side at 7.5 with the pinion offset +-1.2 deg: clear.  The deliberate-collision test (offset 3.5 deg, to prove the test can fail) did not finish, so the mesh test itself is only validated by the free-play numbers from calc/bevel.py (+-1.6 deg).

**NOT done / unknown:** the actual forces; whether the hook path slides off cleanly with the brace in place (no brace solid was available - only the two section splines); plunger availability and the real click strength; the hooks' geometry was NOT changed for the backward exit (the stem and the finger bar run the full capsule length, so the flap edge can leave over the rear end, but this was only reasoned, not simulated); the lever clamp angle sets the park hook position (+-1 deg lever = +-0.3 deg arm = about 0.4 mm), so set the lever with the arm at home; a free brace can touch the arms if it slides the full 7 mm (7 mm gap each side); mirrored left lever/dimple layout checked only by the collision tests; hard-coded `58` in `CB_LEN` (pivot x).  S/M/L generic sizes: only the arms/hooks (and the toe/heel plates) would change per brace; modules, gears, levers, cross-bar and stops are now side-independent apart from mirroring.

### UPDATE (2026-11-23): v3 = D-shaft + press-fit pivots, thicker lever, push-fit cross-bar  -- supersedes the shaft/grub/cross-bar-screw parts of the v2 section
- Fixes: pinion was two bodies (teeth ring 23.9..32.1 vs hub 34..40): added a core cone (r 5.2 at axial 24 -> 8.5 at 34.5) so it is one body.  Pivot bore is a plain circle (was a teardrop).  One `module.stl` (left = exact mirror of right; verified by vertex comparison); print two, mirror one.
- Bought: 2x 6 mm D-shaft (5.5 mm across the flat, 50 mm, axial 22..72 from the pinion apex); 2x 6 mm steel rod 44 mm (pivot, pressed into both pillow blocks, arm bore stays 6.2 loose); Harfington M8x16 ball-point set screws (4 mm ball, 1.25 mm stroke, 12-50 N) + M8 nuts 6.5 mm; M3x6 button/low-head screws + M3 nuts (modules).  Te-Co plungers (about 15 -> 30 N) are the better-specified option but cost far more.
- D hole: `dhole()` in gear.scad, hole = 6.0 + FIT_D, flat at 5.5 + FIT_D.  The flats face +Y (toes) in the machine frame for both pinion (`D_PHI_PIN = -PIN_PHASE`) and lever (`D_PHI_LEV = -90`) at park, on both sides (derived so the left, mirrored, lever is consistent).  No grub screws.  A wrong tooth mesh puts the lever 30 deg out.  Axial retention: the tower sits between the pinion hub (0.5 mm) and lever disc (0.6 mm), which also take the plunger preload and gear separation force.
- FIT_D, FIT_PIV, CB_FIT are all 0.10 as a GUESS.  `test_d.stl`, `test_pivot.stl`, `test_tenon.stl` (samples 1..5 = 0, .05, .10, .15, .20 mm, marked by dots) must be printed in the real material (ABS first) and the numbers fed back.  PET-CF / PAHT-CF / PC were discussed for the pinion and arms later; refit with new test pieces then.
- Lever: 12 mm thick, tapered 36 -> 26 mm wide, round tip, no truss (root stress about 3 MPa at 30 N tip, estimate).  Cross-bar has 24 x 14 tenons through 24.1 x 14.1 mortises at radius 190; body 34 x 22.  Tower bore 6.3.
- Checks (OpenSCAD intersections, harness in /tmp, not saved): lever vs module at arm 0 and 15, both sides: clear.  Pinion vs module at 0, 15 (right) and 7.5 (left): clear.  Gear mesh 0, 15, +-1.2 deg backlash offsets (right) and left at 7.5: clear; the deliberate 3.5 deg collision test DOES report an overlap (58 facets), so the test can fail.  Lever vs arm, lever vs pinion, cross-bar vs arms, cross-bar vs levers (0 and 15), stop pegs at both slot ends: clear.  The shaft solid itself was not in these checks.
- NOT done / unknown: all forces; hook path with a real brace; D fit strength (0.5 mm shoulder, about 20 MPa bearing at normal load); plunger stroke vs the 1.2 mm dimples; press-fit sizes; aluminium under-bar (judged not needed for now).

### UPDATE (2026-11-25): radial detent, fit results  -- supersedes the face-dimple detent and plunger/grub parts above
- Fit tests (ABS): pivot hole +0.15 (rod measures 5.96) -> `FIT_PIV` 0.15; tenon between +0 and +0.05 -> `CB_FIT` 0.03; D hole assumed like the round one -> `FIT_D` 0.15 (untested).  D-shaft and round rod bought as 200 mm lengths, to be cut (D ~55 mm, rod 44 mm).
- Harfington ball-point screw (M8x1.25x16, ball 4 mm, 1.25 mm stroke): the user measured breakaway between 22 N (5 lb) and 44 N (10 lb).  It pushed the lever outward with the face detent and the tower only stops the pinion (not the lever), so the face detent needed grubs.  My earlier claim that the tower holds both was wrong.  Also the face dimples (4.6 mm wide at 2 mm pitch) overlapped into one groove: a real bug.
- New: RADIAL detent.  Screw horizontal (along Y), heel side, level with the shaft, ball toward +Y; lever arc plate of radius `DET_R` 45 on the lever (az 85..140 in the lever frame), 13 circular notches (ball radius, `DET_ND` 0.35 deep) every `LV_CLICK` 3.75 deg of lever (1.25 deg of arm), centred at lever az 180 - (90 - 3.75 k).  Holder = wall in the tower's layer plus a block behind the plate (x1 -62.75 .. -45.75, screw end flush with the nut), M8 nut pocket in the shaft-facing face.  The peg and slot stops are kept.  Notch geometry gives a lateral/axial force ratio of about 0.6 (estimate): about 15 N hold, 24 N break-out at the plate rim, i.e. about 0.7 / 1.1 N.m on the lever (needed about 0.43 N.m).
- Checks (scratch harness, /tmp): ball (4 mm, 0.06 under) in the notch at k = 0, 5, 12 (right), 0, 12 (left): no overlap; ball on the flat rim at half a step: overlap (so the test can fail).  Lever vs module (holder included) at arm 0, 7.5, 15 both sides: clear.  Not re-run for this change: pinion vs module, gear mesh, lever vs arm/pinion, cross-bar, pegs (the pinion geometry only changed the D fit).
- Open: arm/hook split (arm standard and mirrored, custom hooks with a tongue + 2 M3 screws) discussed, NOT started, waiting for the user's go-ahead; D-fit untested; real click strength depends on the screw's compression.

### UPDATE (2026-11-25, later): arm/hook split, left gear sector fix, rounded module
- BUG FOUND AND FIXED: the left arm's gear sector (azimuth -25..+15 in a frame rotated 180 deg about Y relative to the right) only reached the contact at +15 deg when the arm was fully open (th = 15): the deliberate 3.5 deg offset test gave 32 facets / 2 volumes on the left against 56 / 3 on the right.  The left sector is now mirrored in azimuth (`scale([1, sg, 1])` on `arm_gear_blank`), so the left arm is an exact mirror of the right (vertex comparison: 0 differences) and the offset test gives 55 / 3 at th = 15 and 58 / 4 at 12.  Mesh at d = 0 clear at th = -3, 0, 7.5, 15, 17.5 (left) and 15 (right).  The old arm_*_geared.stl files had this fault and are removed.
- Arm / hook split: standard `arm` (plate, ear, gear sector, end block 24 mm inboard of Q with a 26 x 5.3 x 7.5 pocket, 2 M3 holes along Y at 7 and 19 mm from the joint plane; heads on the rear face, nut traps in the front face) and custom `hook_left/right` (`hook_piece()`: capsule, web, stem, short bar from the joint face, 5 x 7.2 tongue).  The pocket is cut from the WHOLE arm (the plate's rounded end otherwise fills part of it - first attempt had that bug).  Parameters JB_*, JP_*, JT_GAP, JS_X in params.scad.  M3 x 14 screws.  Checks: tongue vs its arm, hook vs the other arm: no overlap.  Not tested: print of the pocket (bridging 7.5 mm), strength of the 5 mm tongue, whether the screw clearance leaves any hook play.
- Module: edges rounded and inside corners filleted (see BASE_INTERFACE.txt).  First rounding attempt disconnected the tongue/peninsula from the foot because rbox spheres are 0.04 mm inside their nominal faces: overlaps raised to 0.6 mm; fillets overlap 0.3 mm.  Component count checked with a connectivity script: one body.
- Hook simplified (2026-11-25, later): the stem is now VERTICAL in the machine frame (was perpendicular to the capsule, a 27 deg lean = the Z shape): a 3 mm plate (`STEM_T` unchanged, user chose not to thicken yet) in the y-z plane, bottom edge following the capsule's slope, top inside the bar; the web reaches the stem's inboard face and is clipped flush to it.  The bar is trimmed from y -28..20 to `HB_Y` = -22..-2 (20 mm).  The capsule's centre is at y about -11, the arm's centre at -13.5: a 2.3 mm offset remains.  `hook_print()` gives the print orientation (x vertical, stem face on the bed, no supports expected; layers then lie in the stem/capsule plane, so the flap load runs along the layers).  Checks: tongue vs own arm, hook vs the other arm, left hook vs right hook (home pose): no overlap.  Not checked: hook vs the brace, the hook at the swung poses against the other hook, the actual strength of the 3 mm stem (estimated about 25 MPa at 20 N: marginal; thicken to 4-4.5 if it flexes or cracks).
- Correction (2026-11-25): the pinion is NOT printable without supports in its hub-down orientation (tooth ring radius about 12 mm over a hub of 8.5 mm: 3.6 mm overhang; the earlier claim was wrong).  Printing it flipped (teeth small end down) would avoid supports but needs the dished underside trimmed flat (about 0.35 mm) and the gear checks re-run: not done.  The hooks are printed on their side with supports (user's choice).

## UPDATE (2026-11-25, root boss)
The sector gear was carried by a narrow neck (~5 mm x 14 mm at r = 7.5 mm from the pivot; est. 30-40 MPa peak with the sharp corner). Added `arm_root_boss()` in cad/gear.scad: a solid fan about the pivot, full arm thickness (Y -21..-6), radius 20 mm, azimuth -34..+24 deg in the gear frame, 3 mm rounded. Wedge now joins the plate over a ~20 mm wide root. Collision-checked arm vs pinion / module / lever at -3, 0, 7.5, 15, 17.5 deg both sides: clear. print_set/arm.stl regenerated (right arm; mirror for left).

## UPDATE (2026-11-25, module rounding fixes)
- Foot: `rfoot_in()` keeps the INNER face's top edge sharp (the strip's end lip butts against it flush); all other foot edges/vertical corners r3.
- Tower: all exposed edges r3 (hull of cylinders + spheres, TW_R); detent wall + block raised to the tower top (DH_HW 12 -> 13) so they are flush.
- Pillow blocks: the outer web is now an rbox (r1.5) whose ends stop inside the blocks, so the block corners stay round all the way down.
- Stepped fillets replaced by smooth ones (`fil_line`, `fil_corner` in base_modular.scad): r3 round the pillow-block bases (none inside the arm gap), r2.5 along both tower/wall faces.
- Checked clear: module vs lever (R 0/15, L 15), arm (R -2.4/0/15/17.5, L 17.5), pinion (R 0/15). At -3 deg the ear touches the stop tab as designed (backup stop -2.5).
- Dimensioned drawing for rebuilding in Fusion: drawings/module_dims.png (origin = inner-rear-bottom corner of the foot).

## UPDATE (2026-11-26)
- Hook capsule HK_LEN 25 -> 40 (covers about Y 0 .. -36 of the 40 mm flap span); stem + bar HB_Y -> [-34, -2]; web reaches further toward the stem. Brace must slide ~14 mm further to hook on/off. Checked clear: hook vs hook (0/0, 15/15, 0/15, 15/0), hook vs the other arm at 0 and 15.
- New part `dshaft_temp` (print_set/dshaft_temp.stl): printed 6 mm D-shaft (flat 5.5), 55 long, prints on its flat; for trying D-hole fits only.
- drawings/module_dims.svg (+png): module drawing with a full feature table (X' from foot inner face, Y' from foot rear face, Z' from bed).
- Detent clearances (as designed): lever arc-plate rim R45 to holder block face 0.75 mm radial; plate inner face to wall/tower 0.6 mm axial.
- User found the hooks ~30 mm above the flaps: the brace sole must sit 58 mm above the table (50 above the base top); saddles not built yet. Saddle proposal pending user measurements.
- Saddles (cad/saddle.scad; parts saddle_heel / saddle_mid / saddle_toe): flat deck at Z = 0 (user confirmed the brace sits flat on heel, midfoot and forefoot; at 145 mm from the heel no gap, at 105 mm gap only under the arch). Heel stand |x| <= 40 from Y -151.9 to -49 + tongue; middle saddle |x| <= 34 on the strip, 2 x M4; toe stand |x| <= 40 from Y 17.3 to 115.3 + tongue, stop face at Y 105.3 (toe end 102.3 + 3) with an M4 adjusting screw at Z 12. Checked clear vs both modules, the strip (face contact only), arms + hooks at -2.4 / 0 / 15.
- BASE_INTERFACE fix: heel-plate tongue now ends at y = -37.3 (was -36.7, which overlapped the strip body by 0.3); dxf regenerated.
- WOOD saddle chosen (cad/wood_saddle.scad; parts wood_heel_foot / wood_spacer / wood_toe_foot / wood_toe_cap): beam of two glued 1x3s (WOOD_H 39 default - user to measure; WOOD_W 65), top at Z = 0, Y -151.9 .. 115.3. Cradles 0.3 clearance per side, outer |x| 36.3. Toe cap front wall bears on the beam end; stop face Y 105.3, M4 adjusting screw at Z 12. Checked clear vs both modules, strip (face contact), arms + hooks at -2.4 / 0 / 15, beam vs cradles. Plastic saddle kept in print_set/alt_plastic_saddle/.
- User confirmed on the right side: notched plate close but not rubbing; peg reaches the slot ends; lever travels the full 45 deg; arm stops ~2.5 deg short of the ear tabs (as designed: ear tabs are backups).
- WOOD_H set to 38.7 (user measured 38.5-38.9); feet/spacer rebuilt.
- Laser-cut alternative to the glued beam: calc/laser_box.py -> laser/ (box_sheet1/2 .svg/.dxf, previews). 1/4" ply (T 6.35, kerf 0.10 - user to measure), finger joints on all edges, spine + 5 half-lapped ribs with through tabs. Checked: parts don't overlap (union volume = sum), outside 65 x 267.2 x 38.7, shell closed.
- 2026-11-27: user chose a 3-layer 1x3 beam standing on the table, no printed cradles. Bottom layer in two pieces (heel Y -151.9..-49.2, toe Y 17.5..115.3) straddling the strip (lips end -48.7 / 17.0), butting on the lip edges for fore-aft location; 2 x M4 x 50 at x 0, Y -30 / 0 (121.9 / 151.9 from the rear end), 7 mm deep counterbores, spacer in the ~11.3 mm gap, into the strip nut traps. Printed toe cap kept. Cradles moved to print_set/alt_cradles/.
- 2026-11-28: pinions slipped on the printed temp D-shaft under brace load. Added a grub-screw boss to the pinion (gear.scad pinion_blank: GB_A0 32.3 .. hub face 40, radial reach 11, half-width 5, opposite the D flat): captured M3 nut in a slot open on the hub face, M3 x 8 cup-point set screw along the radius at axial ~36.5. Checked clear: pinion vs arm R at -2.4/0/7.5/15/17.5 and L at 0/15/17.5; vs module both sides at 0/15. D-shaft cut length 48 mm.
- 2026-11-28 (later): grub-screw boss moved to the D-FLAT side (screw bears on the flat; points toward the toes at park). Re-checked clear: arm R -2.4/0/7.5/15/17.5, L 0/15/17.5; module both sides 0/15.

## UPDATE (2026-11-29) v4/v5 - stiffer module, two arms per side, wider loading gap
- User report: pinion no longer slips (steel D-shaft + grub). Modules bent toward each other (thin strip); tower and pillow blocks only joined by the base; 86 mm forefoot didn't pass between the arms; arm too narrow for the 40-50 mm hook/flap; brace not opening fully.
- Gear sector +4 teeth (calc/bevel.py SECTOR_TEETH range(-6,2), az -65..15); pinion data unchanged; analytic mesh clean to 55 deg of arm.
- Arm: outward elbow ARM_ELBOW (54, 55) -> gap between arms >= 92 up to Z 55; no stop ear; tip at Z 80 into the top bar. Second plain arm (arm2) at Y 9.1..24.1 outside the module; both arms clamp a 68 mm D-shaft pivot (D hole, captive M3 nut, M3 grub on the flat, pointing inward); top_bar joins both tips (sockets, 2 x M4 along Y) and carries the hook with the old interface.
- Module: no stop tabs/peninsula/peg; rear wall (Y -44..-39) and front wall (Y -5.4..3) tie the pillow blocks to the tower (tower front grown to Y 3); struts to 0.5 mm from the wood beam (STRUT_X 33); access holes; hex-key hole to the pinion grub; 4 plywood-base screw holes; lever stop = arc slot (STOP_ARC -105..-55 at PEG_R) + M4 x 25 + stop_sleeve; pillow bores 6.3 running fit.
- Backups: backup_print_set_20261129/, backup_cad_20261129/. NOT yet collision-checked (user wanted to view STLs first).
- v6 (2026-11-29): top bar dropped; hook = block between the two arm tips + cap over both tips (Z 81..93, Y -34..24.1) + old stem/capsule; 2 x M4 x 45 through arm, hook block, arm2 (TB_BOLT_Z 66 / 77). Hooks print cap-down. NOT collision-checked yet.
- v7: hook cheek (HK_CHEEK_T 5) on the geared arm's rear face; bolts M4 x 50 through cheek/arm/block/arm2; arm head recesses removed.
- v7 collision checks all clear (26 checks: unit vs module/pinion/lever/beam/other side, module vs pinion/lever, left side). Forefoot gap 92.6 at Z 50.
- 2026-11-30: optional metal hook: hook_piece_metal (cap inner edge along the plate line, tab pocket, 2 x M3) + metal_strip (C-section, 1.6 mm, 36 long, tab 12, lip 6; lip top = old capsule top; plate angled in plan with the tip line). Template drawings/metal_hook_template.pdf/svg. Plastic hooks kept.
- 2026-11-30: struts split into module stubs (flat face x 44, 2 x M3 nut slots) + separate beam_spacer rear/front (BEAM_W param, 0.5 gap). Checked: spacers vs strip / beam / module clear.
- 2026-11-30: beam spacers now slide into a vertical dovetail groove in the module stubs (SP_DT_W 8 widening to 10, depth 4, 0.2 clearance); no screws. Checked spacer vs module both sides, strip, beam: clear.
- beam spacers flat-bottomed (rest on the strip lip at Z -50); checked vs both modules, strip (face contact), beam: clear.
- 2026-12-12: metal hook printed part slimmed (arm clamp + pad + hull bridge); L vs R clear at 0/0, 45/45, 0/45, 45/0.
- 2026-12-12: metal hook v2: metal_strip2 (lip + plate to Z 93 + flange to |x| 55.5 over Y +2..-24) on hook_saddle (16 cm3). Template drawings/metal_hook_v2_template.pdf. L/R clear at 4 poses.
- 2026-12-12: metal v2 flange: 4 x M3 (MH2_HOLES 42/51 x -4/-20), nuts at Z 84.4; holes >= 4.5 mm inside the flange; clear of arm bolts. Template regenerated (calc/metal_hook_v2_template.py).
- 2026-12-12: metal v2: nut slots replaced by hex pockets in the saddle underside over the arm tips (MH2_HOLES 43/51 x -13.5/16.6, MH2_NUT_TOP 84.5); flange extended to Y +24 (front inner corner |x| 35), one inside corner with relief hole. Pockets fully covered by the arm tips; strip sits flat on saddle.
