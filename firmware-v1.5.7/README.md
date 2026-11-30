# Firmware v1.5.7: settings export, translated, and what I learned

`100MachineParams-v1.5.7-English.gcode` is my Saturn 4 Ultra 16K's full settings export on firmware v1.5.7, taken November 29, 2026 with `get_current_settings.gcode` from the top of this repo. I translated ELEGOO's Chinese comments line for line and kept their notes and warnings. The values are exactly what the printer wrote. As far as I know, every setting was still at ELEGOO's default when I took it, apart from my printer's own leveling.

**It's for reference. Don't run it as is.** Running it writes all 160 values and saves them. One of them, `I0 A0 Y`, is my printer's manual-leveling result, and yours will be different.

Below are ELEGOO's own warnings, how this export differs from the January one in this repo, and what I learned from testing.

## ELEGOO's warnings

These are in ELEGOO's comments. Translated:

- `I205 A`, auto-level start position (3.0mm): more than 1mm suggested. Start probing where the film puts no stress on the plate.
- `I205 B`, auto-level end position (-3.0mm): -1mm suggested. Too large may damage the screen.
- `I205 C`, auto-level step (0.05mm): 0.05mm suggested. Too small makes leveling slow, too large easily presses too tight.
- `I205 D`, auto-level speed (2 mm/s): should not be fast.
- `I205 E`, auto-level threshold (7750): normally above 0. The effect of the resin itself was already taken into account when tuning it.
- `I204 A`, resin detection start (45mm): start at least above the highest liquid level the vat can hold.
- `I204 B`, resin detection end (3mm): 1mm or 2mm suggested. Don't go down to the bottom: too close, and the film's stress gives false readings.
- `I204 C`, resin detection step (0.05mm): 0.05mm suggested. Too small is slow; too large increases the volume estimate error.
- `I0 A0 T` and `I0 A1 T`, reverse move before homing (0): for a limit switch mounted far from the physical zero, to avoid a crash when homing from below the limit.

## Compared with the January export

I compared every value with `100MachineParams-English.gcode` in this repo (firmware as of January 15, 2026, on a different printer). They're identical except for two things:

- `I0 A0 Y`, the Z axis zero position: 0.950002 here, 2.400001 in January. That's each printer's own leveling, so it should differ.
- 15 lines that the January export doesn't have: `I210` A-F and S-Y, and `I211` A, B and E. They're a second copy of the tilt table, prefixed "S2" in ELEGOO's comments. It's the table for Fast mode. `I200` and `I201` are the table for Standard mode.

## What I learned

These are from test prints on one printer: stock build plate, PFA film, a clear castable resin heated to 30 C, 0.1mm layers. I've marked what's measured and what's my interpretation.

**Applying settings.** ELEGOO says G-code parameter changes don't survive a firmware update or a factory reset.  Keep backups of your settings somewhere safe to restore from after a factory reset.   Firmware upgrades can change the G-code field layout and default values, so re-baseline with a fresh export after a firmware upgrade.   When applying patches on top of your baseline, apply one change at a time and export after each one. Compare each export with the one before, so you always know what state the printer is in. Don't stack patches onto settings you aren't sure of.

**Auto-level sets Z = 0 by force, at the start of every print.** Measured: on a 150 x 6 x 5mm test bar with 2.25mm pockets, the default `I205 E` 7750 gave 4.49-4.52 tall, with the pocket floors about 2.1mm above the plate instead of 2.75. At 3875 the same bar came out 4.94, with the floors at 2.50, and it stuck to the plate fine. My interpretation: the plate comes down until the strain gauge reads the `I205 E` force, and that position becomes Z = 0. The harder it presses, the thinner the first layers. The 0.05mm step can over-press by at most one step, so it can't explain a 0.5mm loss on its own. See `../auto-level-force/`.

**`I0 A0 Y` doesn't set print height.** It's where the printer's manual leveling stores its result. Measured: after I took off an extra screen protector about 0.45mm thick, running the manual leveling changed this one value, from 1.400002 to 0.950002, and nothing else. A test bar printed at both values came out the same: 4.48 / 4.49 / 4.51 at 1.40 (average 4.49), and 4.57 / 4.48 / 4.47 at 0.95 (average 4.52). My interpretation: the force probe sets Z = 0 at each print, and `I0 A0 Y` only centers the probe's search window, from `I205 A` +3mm to `I205 B` -3mm. That's also why taking off the protector didn't move Z = 0 by itself. **Don't edit `I0 A0 Y` to raise or lower prints**; change `I205 E` instead. I'd expect anything that changes the plate stack by more than a few millimeters, like a magnetic plate, to need the search window moved, which is what `Mag_Plate-Z_offset_Patch-Saturn4Ultra16K-2o5mm.gcode` does.

**Keep the release's first-stage angle at 0 (`I200 F`, `I210 F`, and after layer 50, `Y`).** The tables list a two-stage release (first stage at speed `C` over angle `F`, second at speed `D`) and a two-stage return (first at `A`, final approach at `B` over angle `E`). ELEGOO ships the angles at 0. Measured from the printer's log: with `F` at 60, the firmware sent the two release moves 3 ms apart and the second overwrote the first, so the vat only tilted 80 of its 140 degrees. The return still counted back 140 and drove the vat base into its stop. I only tested `F` in the first-50-layer rows. I haven't tested the return's `E` either way. See `../slow-tilt-release/`.

**The tilt returns by a fixed angle, so lost steps knock.** `I201 A` and `I211 A` are 1: the vat returns to level by counting back a fixed angle, not by its limit switch. If the tilt motor loses steps against a stuck film on the way out, the vat reaches level early on the way back and grinds against its stop for the difference. On my large flat prints that sounded like a loud pop followed by about 7 knocks. The stop resets the position physically each layer, and homing resets the count, so it doesn't build up. Slowing the release for the first 50 layers stopped it (`../slow-tilt-release/`).

**Standard and Fast tilt the same for the first 50 layers.** Both tables run 36 deg/s for layers 1-50 (`I201 E` and `I211 E` = 50). After that, Standard tilts at 72 deg/s and Fast at 144 deg/s. On one large print in Fast, the pops came back on layers 51 and 52, right where the speed jumps. For large flat prints I use Standard mode. The mode can be picked in the settings shown when a print starts, or in the menu tree.

**`I212` is the release stage's time budget, and it doesn't follow the speeds.** Every default is a full tilt cycle (140 degrees out and 140 back) at that mode's speed, plus about half a second: 8420 ms for the first 50 layers in both modes (280/36 = 7.78 s + 0.64), 4410 for Standard after 50 (3.89 + 0.52), and 2430 for Fast after 50 (1.94 + 0.49). Read from the log: the release stage's "need tick" was `I212 A` plus the slice file's waits before and after the release. The firmware schedules the vat heater against it, though the motion ends when the tilt reports idle. The firmware doesn't recompute `I212` when you change a speed, so if you slow the tilt, raise it to match.

**The tilt finishes before Z moves.** `I201 B` and `I211 B` are 1: on each release the tilt motor finishes first, then Z starts.

**The log records a strain gauge reading on every layer** (`cs1237 ... layer N, avg, peak, diff`). I don't know its units or exactly how it's sampled, but it tracked the peel: slowing the release to 9 deg/s roughly halved it on the first layers.
