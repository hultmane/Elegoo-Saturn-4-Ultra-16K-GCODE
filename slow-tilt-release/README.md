# Slow tilt release for the first 50 layers (I200 / I210 C and D, I212 A and C)

This slows the vat's tilt release to 9 deg/s for the first 50 layers, in both Standard and Fast mode. On my large flat prints it stopped the loud pops and knocks, and the printer's strain gauge reading during the peel came down by about half.

It has to be a single-stage release. The firmware's two-stage release doesn't work on v1.5.7, so keep `F` at 0. See "Don't use the two-stage release" below.

## What it changes

`set_slow_release_9.gcode`:

```
M5000 I200 C9.000000      ;Standard mode, first 50 layers: release speed 9 deg/s (default 36). I200 F stays 0: single-stage release (test, November 29, 2026)
M5000 I200 D9.000000      ;Standard mode, first 50 layers: release second-stage speed 9 deg/s too, so the single move is 9 whichever field it uses
M5000 I200 F0.000000      ;Standard mode, first 50 layers: no first stage (firmware v1.5.7 drops it)
M5000 I210 C9.000000      ;Fast mode (S2), first 50 layers: release speed 9 deg/s (default 36)
M5000 I210 D9.000000      ;Fast mode (S2), first 50 layers: release second-stage speed 9 deg/s
M5000 I210 F0.000000      ;Fast mode (S2), first 50 layers: no first stage
M5000 I212 A20090      ;Standard mode tilt time, first 50 layers, ms (default 8420): 140/9 + 140/36 s plus the 0.64 s overhead
M5000 I212 C20090      ;Fast mode tilt time, first 50 layers, ms (default 8420)
M5999 I0           ;save machine parameters
```

The vat tilt is the printer's X axis. Each layer it tilts 140 degrees to release the part (`I0 A1 B`), then returns to level. The export lists two stages for each move:

- Release: a first stage at speed `C` over angle `F`, then a second stage at speed `D`.
- Return: a first stage at speed `A`, then a final approach at speed `B` over angle `E`.

`I200` is the table for Standard mode and `I210` is the table for Fast mode (the firmware calls it "S2"). Letters A-F apply to the first 50 layers (`I201 E` and `I211 E` set that count). The letters match the labels in `100MachineParams-English - with section headers.gcode` ("lift" there is the release). ELEGOO ships `F` at 0, so the release is one 140 degree move. This file sets both release speeds to 9, so the single move runs at 9 whichever field the firmware reads, and leaves `F` at 0. The return, and everything after layer 50, stay at their defaults.

`I212 A` and `C` go up to match. `I212` is the time budget for the release stage: in the printer's log, the stage's "need tick" is `I212 A` plus the slice file's waits before and after the release. The firmware schedules the vat heater against that budget, though the motion itself ends when the tilt reports idle. ELEGOO's defaults are a full tilt cycle (140 out and 140 back) at the default speeds plus about half a second, and the firmware doesn't recompute them when a speed changes:

| Code | Default | Tilt at that speed | Plus |
|---|---|---|---|
| `I212 A`, Standard, first 50 layers | 8420 ms | 280 / 36 = 7.78 s | 0.64 s |
| `I212 B`, Standard, after 50 | 4410 ms | 280 / 72 = 3.89 s | 0.52 s |
| `I212 C`, Fast, first 50 layers | 8420 ms | 280 / 36 = 7.78 s | 0.64 s |
| `I212 D`, Fast, after 50 | 2430 ms | 280 / 144 = 1.94 s | 0.49 s |

The new value is 140/9 + 140/36 = 19.44 s plus the same 0.64 s. I haven't tested what happens if you slow the tilt and leave `I212` at the default, so I'd raise it.

The change adds about 11.7 seconds per layer for 50 layers, about 9.7 minutes per print.

## Symptom

Large flat prints, with solid layers of about 148 x 100mm (about 15,000 mm²), gave a loud pop on about layers 8-12, followed by about 7 knocks, then went quiet. Those are the largest layers in those prints. One print in Fast mode had 7,600 mm² layers from layer 29 to 50, and they were quiet. It popped and knocked again on its last two layers, 51 and 52.

The pops started when I moved large prints from Standard to Fast mode. The tilt mode is picked in the settings shown when a print starts, not in the slicer. Here's how the two modes differ:

- For the first 50 layers, Standard and Fast tilt identically: 36 deg/s in both tables, and `I212 A` = `I212 C` = 8420.
- After layer 50, Standard tilts at 72 deg/s and Fast at 144 deg/s. That's where the layer 51 pops came from.

Two other changes went in at the same time as the switch to Fast (an extra screen protector came off, and the auto-level force was halved, see `../auto-level-force/`), so I can't pin the layer 8-12 pops on Fast mode alone.

## Why

The knocks are lost steps. The tilt returns to level by counting back a fixed angle (`I201 A` and `I211 A` = 1), not by its limit switch. If the motor loses steps against a stuck film on the way out, the vat reaches level early on the way back and grinds against its stop for the difference. The stop resets the position physically each layer, and homing resets the count, so it doesn't build up. A slower release lowers the peel force, so the motor doesn't lose the steps in the first place.

## Result

I applied it on November 29 on top of a clean baseline (see "Applying it cleanly" below), then printed in Standard mode.

**The motion is right.** The printer's log shows one 140 degree move at 9 deg/s on every layer from 1 to 50, taking 16.2 s (15.6 s plus overhead), then 2.05 s at 72 deg/s after layer 50. The return took 4.25 s throughout, the same as before. No knocks.

**The peel force dropped.** The log records a strain gauge reading on every layer (`cs1237 ... layer N, avg, peak, diff`). I don't know its units or exactly how it's sampled, so I'm only comparing it to itself. Against an earlier large print at the default 36 deg/s, with a similar layer area:

| Layers | 36 deg/s | 9 deg/s |
|---|---|---|
| 1-3 | 26,500-27,800 | 12,600-15,000 |
| 49-50 | 20,000-22,000 | 7,100 |

That's about half on the first layers and about a third on layers 49-50. The largest layers, 10-12, read about 20,000 at 9 deg/s. After layer 50, where Standard steps up to 72 deg/s, it read 11,900 and 10,400 on layers 51 and 52.

**No loud pops or knocks.** Three large full-area flat prints since then have all come out with perfect adhesion and no loud pops or knocking. The only sound left is a very gentle pop as the film separates from the print.

Conditions: ELEGOO Saturn 4 Ultra 16K, firmware v1.5.7, Standard mode, auto-level force at 3875, stock build plate, PFA film, a clear castable resin heated to 30 C, November 29-30, 2026. My suggestion for large-area prints is Standard mode plus this file.

## Don't use the two-stage release

Before this, I tried slowing only the first 60 degrees of the release, using the first stage:

```
M5000 I200 F60.000000      ;Standard mode, first 50 layers: first release stage covers 60 of the 140 degrees (was 0, test November 29, 2026)
M5000 I200 C9.000000      ;Standard mode, first 50 layers: first release stage speed 9 deg/s (was 36)
M5000 I210 F60.000000      ;Fast mode (S2), first 50 layers: first release stage covers 60 degrees (was 0)
M5000 I210 C9.000000      ;Fast mode (S2), first 50 layers: first release stage speed 9 deg/s (was 36)
M5000 I212 A13420      ;Standard mode tilt time, first 50 layers, ms (was 8420): 60/9 + 80/36 + 140/36 s plus the same 0.64 s overhead
M5000 I212 C13420      ;Fast mode tilt time, first 50 layers, ms (was 8420)
M5999 I0           ;save machine parameters
```

**Don't run these lines.** The print was stopped on layer 1 after the vat knocked about 7 times. The printer's log (`axis_move` lines) shows why. The tilt motor moves 0.00703125 degrees per step (`I0 A1 D`).

1. The release went out as two moves 3 ms apart: 8533 steps (60 degrees) at 1280 steps/s (9 deg/s), then 11378 steps (the remaining 80 degrees) at 5120 steps/s (36 deg/s).
2. The tilt reported idle 2.34 s later. That's the time of the second move alone (11378 steps at 5120 steps/s is 2.22 s), so the second command overwrote the first. The vat went 80 degrees, not 140.
3. The return was sent as -19911 steps (-140 degrees) from the position the firmware assumed. The vat reached level about 60 degrees early and ground against its stop for the rest.

So on v1.5.7, keep `I200 F` and `I210 F` at 0. If you've already set them, `restore_release_36.gcode` puts them back to 0 along with the speeds and `I212`.

## How to undo it

Run `restore_release_36.gcode`, which puts back ELEGOO's defaults and saves:

```
M5000 I200 C36.000000      ;Standard mode, first 50 layers: release speed 36 deg/s (ELEGOO default)
M5000 I200 D36.000000      ;Standard mode, first 50 layers: release second-stage speed 36 deg/s (default)
M5000 I200 F0.000000      ;Standard mode, first 50 layers: no first stage (default)
M5000 I210 C36.000000      ;Fast mode (S2), first 50 layers: release speed 36 deg/s (default)
M5000 I210 D36.000000      ;Fast mode (S2), first 50 layers: release second-stage speed 36 deg/s (default)
M5000 I210 F0.000000      ;Fast mode (S2), first 50 layers: no first stage (default)
M5000 I212 A8420      ;Standard mode tilt time, first 50 layers, ms (default)
M5000 I212 C8420      ;Fast mode tilt time, first 50 layers, ms (default)
M5999 I0           ;save machine parameters
```

Then run `get_current_settings.gcode` from the top of this repo and check the export.

## Applying it cleanly

Don't stack patches onto settings you aren't sure of. What I did:

1. Run your own settings export (taken with `get_current_settings.gcode` before you changed anything) to put the printer back to a known state. Don't run mine: it holds my printer's leveling.
2. Run `../auto-level-force/set_autolevel_force_3875.gcode`.
3. Run `set_slow_release_9.gcode`.

Export with `get_current_settings.gcode` after each step and compare it with the one before. On my printer the final export differed from the baseline in exactly the 7 lines the two patches set.
