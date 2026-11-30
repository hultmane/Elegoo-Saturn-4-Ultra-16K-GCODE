M5000 I200 C9.000000      ;Standard mode, first 50 layers: release speed 9 deg/s (default 36). I200 F stays 0: single-stage release (test, November 29, 2026)
M5000 I200 D9.000000      ;Standard mode, first 50 layers: release second-stage speed 9 deg/s too, so the single move is 9 whichever field it uses
M5000 I200 F0.000000      ;Standard mode, first 50 layers: no first stage (firmware v1.5.7 drops it)
M5000 I210 C9.000000      ;Fast mode (S2), first 50 layers: release speed 9 deg/s (default 36)
M5000 I210 D9.000000      ;Fast mode (S2), first 50 layers: release second-stage speed 9 deg/s
M5000 I210 F0.000000      ;Fast mode (S2), first 50 layers: no first stage
M5000 I212 A20090      ;Standard mode tilt time, first 50 layers, ms (default 8420): 140/9 + 140/36 s plus the 0.64 s overhead
M5000 I212 C20090      ;Fast mode tilt time, first 50 layers, ms (default 8420)
M5999 I0           ;save machine parameters
