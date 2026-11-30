# Auto-level trigger force (I205 E)

Halving the auto-level trigger force from 7750 to 3875 gave back most of the base height my flat prints were losing to first-layer squish. A 5.00mm test bar went from 4.49-4.52 tall to 4.94, and it still stuck to the plate fine.

## What it changes

`set_autolevel_force_3875.gcode`:

```
M5000 I205 E3875      ;auto-level trigger force: half the default 7750 (test, November 29, 2026)
M5999 I0           ;save machine parameters
```

`I205 E` is the auto-level trigger threshold, the force the strain gauge has to read before the printer takes that position as Z = 0. ELEGOO's comment on it in the export says it's normally above 0 and already accounts for the resin. 7750 is the default (it's also the value in the January export in this repo). `M5999 I0` saves the parameters so the change survives a power cycle.

Nothing else in the auto-level group changes. The search window (`I205 A` 3.0mm, `I205 B` -3.0mm), step (`I205 C` 0.05mm) and speed (`I205 D` 2 mm/s) stay at their defaults.

## Why

At the start of each print the plate comes down onto the film and stops when the force reaches `I205 E`. The harder it presses, the further the plate is into the film and screen stack when Z = 0 is recorded, and the thinner the first layers come out. The leveling step is only 0.05mm, so stopping one step late can't account for a 0.5mm loss. The force was the setting left to try.

## Symptom

Every flat print came out about 0.5mm short, and all of it was in the base. I printed three 150 x 6 x 5mm test bars with 2.25mm-deep pockets at the front, middle and back of the plate. They averaged 4.53, 4.49 and 4.44 tall. The pocket walls printed to size, but the pocket floors sat 2.09-2.16mm above the plate instead of 2.75, about 0.6 low, evenly across the plate. That's a constant offset in the first layers, not something that depends on layer area.

## Result

The middle bar reprinted at 3875 with nothing else changed:

| | Default 7750 | 3875 |
|---|---|---|
| Bar height (designed 5.00) | 4.49 and 4.52 (two prints) | 4.94 (4.97 / 4.94 / 4.93 along the bar) |
| Pocket floor above the plate (designed 2.75) | about 2.1 | 2.50 |
| Pocket depth (designed 2.25) | 2.36 | 2.44 |

Halving the force gave back about 0.42mm of the base. The pocket floors are still about 0.25 low and the pockets come out 0.19 deep, so it isn't all of it, but it's most of it. Adhesion was fine.

This is one bar per setting, on one printer. Conditions:

- ELEGOO Saturn 4 Ultra 16K, firmware v1.5.7, November 29, 2026
- A clear castable resin, heated by the printer (30 C target)
- PFA film
- Stock build plate
- 0.1mm layers, 5 s bottom exposure and 5 s normal exposure

If you try it, I'd start at half and check adhesion on your resin before going lower. I haven't tested anything between 3875 and 7750, or below 3875.

## How to undo it

Run `restore_autolevel_force_7750.gcode`, which puts back ELEGOO's default and saves:

```
M5000 I205 E7750      ;auto-level trigger force: back to the default
M5999 I0           ;save machine parameters
```

Then run `get_current_settings.gcode` from the top of this repo and check the export shows the value you expect.
