M5000 I200 C36.000000      ;Standard mode, first 50 layers: release speed 36 deg/s (ELEGOO default)
M5000 I200 D36.000000      ;Standard mode, first 50 layers: release second-stage speed 36 deg/s (default)
M5000 I200 F0.000000      ;Standard mode, first 50 layers: no first stage (default)
M5000 I210 C36.000000      ;Fast mode (S2), first 50 layers: release speed 36 deg/s (default)
M5000 I210 D36.000000      ;Fast mode (S2), first 50 layers: release second-stage speed 36 deg/s (default)
M5000 I210 F0.000000      ;Fast mode (S2), first 50 layers: no first stage (default)
M5000 I212 A8420      ;Standard mode tilt time, first 50 layers, ms (default)
M5000 I212 C8420      ;Fast mode tilt time, first 50 layers, ms (default)
M5999 I0           ;save machine parameters
