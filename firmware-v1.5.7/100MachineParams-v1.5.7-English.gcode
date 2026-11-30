; ELEGOO Saturn 4 Ultra 16K machine parameters, firmware v1.5.7, exported November 29, 2026 with get_current_settings.gcode
; ELEGOO's Chinese comments translated to English, line for line, with ELEGOO's own notes and warnings kept. Values are unchanged.
; REFERENCE ONLY. Don't run this file as is: it writes every value below and saves them (M5999 I0 on the last line).
; I0 A0 Y (Z axis zero position) is this printer's own manual-leveling result. Yours will be different. See README.md.
M5000 I0 A0 B230.000000      ;Z axis travel (mm)
M5000 I0 A0 C20.000000      ;Z motor maximum speed (mm/s)
M5000 I0 A0 D0.000625000000  ;Z distance per motor step (mm/step)
M5000 I0 A0 E1      ;Z motor direction; 1 = forward, -1 = reverse
M5000 I0 A0 F1      ;Z limit mode; 0 = minimum limit, 1 = maximum limit, 2 = both limits
M5000 I0 A0 S1      ;Z homing direction; 1 = forward, -1 = reverse
M5000 I0 A0 P5.000000      ;Z homing speed, first stage (mm/s)
M5000 I0 A0 R1.000000      ;Z homing speed, second stage (mm/s)
M5000 I0 A0 T0.000000      ;Z reverse move before homing (mm); mainly for a limit switch mounted far from the physical zero, to avoid a crash when homing with the axis below the limit
M5000 I0 A0 X5.000000      ;Z reverse move after the limit first triggers while homing (mm)
M5000 I0 A0 Y0.950002      ;Z axis zero position
M5000 I0 A0 Z1      ;Z zero vs limit position: 0 = the limit position and Z zero are the same, 1 = the limit position and Z zero are different
M5000 I5 A0 B0      ;Z minimum limit polarity; 0 = triggers low, 1 = triggers high
M5000 I5 A0 C0      ;Z maximum limit polarity; 0 = triggers low, 1 = triggers high
M5000 I5 A0 D7.000000      ;Z acceleration (mm/s^2)
M5000 I5 A0 E0.050000      ;Z initial speed (mm/s)
M5000 I6  A12      ;X motor current at rest (0-31): (N+1)/32 * 2.5 (A)
M5000 I6  B25      ;X motor running current (0-31): (N+1)/32 * 2.5 (A)
M5000 I6 C36.000000      ;X acceleration (deg/s^2)
M5000 I6 D36.000000      ;X deceleration (deg/s^2)
M5000 I6 E36.000000      ;X initial speed (deg/s)
M5000 I6 P1      ;X current change step each time (1-31)
M5000 I6 R1000      ;X time between current changes (ms)
M5000 I6  F9      ;Z motor current at rest (0-31): (N+1)/32 * 1.915 (A)
M5000 I6  S18      ;Z motor running current (0-31): (N+1)/32 * 1.915 (A)
M5000 I7 E30      ;Resin target temperature (C) (integer)
M5000 I7 F30      ;Preheat target temperature (C) (integer)
M5000 I7 S1440      ;Maximum preheat time (min) (integer)
M5000 I7 P35      ;Vat heating time limit for a single round; timeout for one heating round (min) (integer)
M5000 I7 R1      ;Vat heating action band: allowed temperature error, positive (C) (integer)
M5000 I7 T5      ;Vat heating action band: allowed temperature error, negative (C) (integer)
M5000 I7 X0.000000      ;Temperature compensation 1-10 (C) (float)
M5000 I7 Y0.000000      ;Temperature compensation 10-20 (C) (float)
M5000 I7 Z0.000000      ;Temperature compensation 20+ (C) (float)
M5000 I0 A1 B140.000000      ;X total release angle (deg)
M5000 I0 A1 C900.000000      ;X motor maximum speed (deg/s)
M5000 I0 A1 D0.007031250000  ;X angle per motor step (deg/step)
M5000 I0 A1 E1      ;X motor direction; 1 = forward, -1 = reverse
M5000 I0 A1 F1      ;X limit mode; 0 = minimum limit, 1 = maximum limit, 2 = both limits
M5000 I0 A1 S1      ;X homing direction; 1 = forward, -1 = reverse
M5000 I0 A1 P36.000000      ;X homing speed, first stage (deg/s)
M5000 I0 A1 R36.000000      ;X homing speed, second stage (deg/s)
M5000 I0 A1 T0.000000      ;X reverse move before homing (deg); mainly for a limit switch mounted far from the physical zero, to avoid a crash when homing with the axis below the limit
M5000 I0 A1 X60.000000      ;X reverse move after the limit first triggers while homing (deg)
M5000 I0 A1 Y0.000000      ;X axis zero position
M5000 I0 A1 Z1      ;X zero vs limit position: 0 = the limit position and Z zero are the same, 1 = the limit position and Z zero are different (ELEGOO's text says Z here)
M5000 I5 A1 B0      ;X minimum limit polarity; 0 = triggers low, 1 = triggers high
M5000 I5 A1 C0      ;X maximum limit polarity; 0 = triggers low, 1 = triggers high
M5000 I200 A36.000000      ;X first N layers: return to level, first stage speed <fast> (deg/s)
M5000 I200 B36.000000      ;X first N layers: return to level, second stage speed <slow> (deg/s)
M5000 I200 C36.000000      ;X first N layers: release, first stage speed <slow> (deg/s)
M5000 I200 D36.000000      ;X first N layers: release, second stage speed <fast> (deg/s)
M5000 I200 E0.000000      ;X first N layers: return to level, second stage angle (deg)
M5000 I200 F0.000000      ;X first N layers: release, first stage angle (deg)
M5000 I200 S72.000000      ;X after N layers: return to level, first stage speed <fast> (deg/s)
M5000 I200 P72.000000      ;X after N layers: return to level, second stage speed <slow> (deg/s)
M5000 I200 R72.000000      ;X after N layers: release, first stage speed <slow> (deg/s)
M5000 I200 T72.000000      ;X after N layers: release, second stage speed <fast> (deg/s)
M5000 I200 X0.000000      ;X after N layers: return to level, second stage angle (deg)
M5000 I200 Y0.000000      ;X after N layers: release, first stage angle (deg)
M5000 I201 A1      ;X return-to-level mode (0 = by limit switch, 1 = by fixed angle)
M5000 I201 B1      ;Rotary release mode: 0 = both motors move together, 1 = X motor finishes first, then Z starts, 2 = Z motor moves first, then X starts
M5000 I201 E50      ;X N-layer value
M5000 I210 A36.000000      ;S2 - X first N layers: return to level, first stage speed <fast> (deg/s)
M5000 I210 B36.000000      ;S2 - X first N layers: return to level, second stage speed <slow> (deg/s)
M5000 I210 C36.000000      ;S2 - X first N layers: release, first stage speed <slow> (deg/s)
M5000 I210 D36.000000      ;S2 - X first N layers: release, second stage speed <fast> (deg/s)
M5000 I210 E0.000000      ;S2 - X first N layers: return to level, second stage angle (deg)
M5000 I210 F0.000000      ;S2 - X first N layers: release, first stage angle (deg)
M5000 I210 S144.000000      ;S2 - X after N layers: return to level, first stage speed <fast> (deg/s)
M5000 I210 P144.000000      ;S2 - X after N layers: return to level, second stage speed <slow> (deg/s)
M5000 I210 R144.000000      ;S2 - X after N layers: release, first stage speed <slow> (deg/s)
M5000 I210 T144.000000      ;S2 - X after N layers: release, second stage speed <fast> (deg/s)
M5000 I210 X0.000000      ;S2 - X after N layers: return to level, second stage angle (deg)
M5000 I210 Y0.000000      ;S2 - X after N layers: release, first stage angle (deg)
M5000 I211 A1      ;S2 - X return-to-level mode (0 = by limit switch, 1 = by fixed angle)
M5000 I211 B1      ;S2 - Rotary release mode: 0 = both motors move together, 1 = X motor finishes first, then Z starts, 2 = Z motor moves first, then X starts
M5000 I211 E50      ;S2 - X N-layer value
M5000 I201 C40.000000      ;X manual control speed (deg/s)
M5000 I201 D-10.000000      ;X maximum zero position: how far leveling can continue after homing (deg)
M5000 I202 A0.000000      ;Local rest time T after the return, first N layers (s) (0 = follow the slice file)
M5000 I1 A5.000000      ;Lift speed when a print finishes (mm/s)
M5000 I1 B100.000000      ;Relative lift distance after a print finishes (mm)
M5000 I1 C1      ;Lift mode when a print finishes; 0 = to the top, 1 = by the set relative distance, 2 = no move
M5000 I1 D5.000000      ;Lift speed when a print is paused (mm/s)
M5000 I1 E100.000000      ;Relative lift distance after a print is paused (mm)
M5000 I1 F1      ;Lift mode when a print is paused; 0 = to the top, 1 = by the set relative distance, 2 = no move
M5000 I1 S5.000000      ;Lift speed when a print is stopped (mm/s)
M5000 I1 P100.000000      ;Relative lift distance after a print is stopped (mm)
M5000 I1 R1      ;Lift mode when a print is stopped; 0 = to the top, 1 = by the set relative distance, 2 = no move
M5000 I1 T5.000000      ;Manual control speed (mm/s)
M5000 I2 B200      ;Light source fan frequency
M5000 I2 C200      ;Light source frequency
M5000 I2 D200      ;Lamp frequency
M5000 I2 E3000      ;Buzzer frequency
M5000 I3 B2      ;Light source fan mode; 0 = always on from power-up, 1 = off from power-up, 2 = follows print status, 3 = follows exposure
M5000 I3 C2      ;Light source mode; 0 = machine parameters only, 1 = print file only, 2 = combine the print file and machine parameters
M5000 I4 B255      ;Light source fan PWM (0-255)
M5000 I4 C255      ;Light source PWM (0-255)
M5000 I4 D255      ;Lamp PWM (0-255)
M5000 I4 E100      ;Buzzer volume (0-100)
M5000 I4 F0      ;Screen orientation (0-3): 0 = 0, 1 = 90, 2 = 180, 3 = 270
M5000 I4 S180      ;Time before the screensaver (s)
M5000 I7 A80      ;Temperature protection upper limit (C)
M5000 I7 B1      ;Temperature check: 0 = disabled, 1 = enabled
M5000 I7 C1      ;Vat temperature check: 0 = disabled, 1 = enabled
M5000 I7 D60      ;Vat temperature protection upper limit (C)
M5000 I4 P5      ;Time before the gray screensaver (min)
M5000 I4 R0      ;Estimated resin check: 0 = disabled, 1 = enabled
M5000 I4 T870.000000      ;Vat maximum volume (ml)
M5000 I4 X25.500000      ;Resin detection: abnormal level, maximum line (mm)
M5000 I4 Y4.000000      ;Resin detection: abnormal level, minimum line (mm)
M5000 I8 A50      ;Factory mode temperature sensor maximum (C)
M5000 I8 B0      ;Factory mode temperature sensor minimum (C)
M5000 I203 B4.500000      ;Strain gauge calibration move speed (mm/s)
M5000 I203 C30000      ;Strain gauge maximum calibration time (ms)
M5000 I203 D5000      ;Strain gauge settle time (ms)
M5000 I203 E50      ;Strain gauge settle threshold
M5000 I204 A45.000000      ;Resin detection start position (mm). Start measuring at least above the highest liquid level the vat can hold.
M5000 I204 B3.000000      ;Resin detection end position (mm). 1mm or 2mm suggested. Don't go down to the bottom: too close to it, the film's stress gives false readings.
M5000 I204 C0.050000      ;Resin detection step (mm). 0.05mm suggested. Too small makes detection slow; too large tends to increase the estimate error.
M5000 I204 D2.500000      ;Resin detection move speed (mm/s)
M5000 I204 E55      ;Resin detection trigger threshold. When the stress from the liquid surface on the way down exceeds it, the liquid level is taken as found.
M5000 I204 S143.000000      ;Vat width (mm). The firmware uses it with the detected liquid height to estimate the volume in the vat.
M5000 I204 P244.000000      ;Vat height (mm) (the vat's length). The firmware uses it with the detected liquid height to estimate the volume in the vat.
M5000 I204 R100.000000      ;Resin detection estimated volume compensation (ml).
M5000 I205 A3.000000      ;Auto-level start position (mm). More than 1mm suggested: start probing down where the film puts no stress on the plate.
M5000 I205 B-3.000000      ;Auto-level end position (mm). -1mm suggested; too large may damage the screen.
M5000 I205 C0.050000      ;Auto-level step (mm). 0.05mm suggested; too small makes leveling slow, too large easily presses too tight.
M5000 I205 D2.000000      ;Auto-level move speed (mm/s). Should not be fast.
M5000 I205 E7750      ;Auto-level threshold. Normally above 0. The effect of the resin itself was already taken into account when tuning this value.
M5000 I206 C3000      ;Foreign object detection trigger threshold
M5000 I206 D1      ;Resin detection probing switch
M5000 I206 E10      ;Resin detection number of probes
M5000 I206 F-55      ;Resin detection minimum threshold
M5000 I206 S55      ;Resin detection maximum threshold
M5000 I208 A1      ;AI camera detection switch: 0 = off, 1 = on
M5000 I208 B100.000000      ;AI camera detection position
M5000 I209 A1      ;Time-lapse switch: 0 = off, 1 = on
M5000 I209 B50.000000      ;Model height threshold: no time-lapse below it
M5000 I209 C30.000000      ;Model height at which time-lapse starts
M5000 I209 D10      ;Time-lapse interval (layers)
M5000 I209 E0      ;Manual Z homing: move to the zero position
M5000 I209 F1      ;Manual X homing: move to the zero position
M5000 I215 A1000      ;Vat heating wait time (ms): release <(this)|(heating)|(this)>
M5000 I215 B100.000000      ;Vat heating: X motor move position
M5000 I215 C40.000000      ;Vat heating: X motor move speed
M5000 I215 D3000      ;Vat heating: X motor interval (ms)
M5000 I215 E18.000000      ;Vat heating: Z motor move position (upper)
M5000 I215 Z5.000000      ;Vat heating: Z motor move position (lower)
M5000 I215 F5.000000      ;Vat heating: Z motor move speed
M5000 I215 X3000      ;Vat heating: Z motor interval (ms)
M5000 I215 Y1      ;Vat heating stir mode: 0 = X, 1 = Z
M5000 I212 A8420      ;Slow mode, before n layers: X axis motion time (ms)
M5000 I212 B4410      ;Slow mode, after n layers: X axis motion time (ms)
M5000 I212 C8420      ;Fast mode, before n layers: X axis motion time (ms)
M5000 I212 D2430      ;Fast mode, after n layers: X axis motion time (ms)
M5000 I212 E0      ;Print time estimate compensation (ms); can be negative
M5000 I209 S10000      ;Time-lapse snapshot time (real time, ms)
M5000 I209 P70      ;Time-lapse interval between snapshots (ms)
M5999 I0           ;Save machine parameters
