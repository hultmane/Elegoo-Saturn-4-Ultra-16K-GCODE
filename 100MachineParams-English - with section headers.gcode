; ===========================
; == Z‑AXIS PARAMETERS ==
; ===========================
M5000 I0 A0 B230.000000      ; Z travel range (mm)
M5000 I0 A0 C20.000000       ; Z max motor speed (mm/s)
M5000 I0 A0 D0.000625000000  ; Z distance per motor step (mm/step)
M5000 I0 A0 E1               ; Z motor direction (1=forward, -1=reverse)
M5000 I0 A0 F1               ; Z limit mode (0=min, 1=max, 2=both)
M5000 I0 A0 S1               ; Z homing direction (1=forward, -1=reverse)
M5000 I0 A0 P5.000000        ; Z homing speed stage 1 (mm/s)
M5000 I0 A0 R1.000000        ; Z homing speed stage 2 (mm/s)
M5000 I0 A0 T0.000000        ; Pre-homing reverse distance (mm)
M5000 I0 A0 X5.000000        ; Backoff distance after limit trigger (mm)
M5000 I0 A0 Y2.400001        ; Z zero position (mm)
M5000 I0 A0 Z1               ; Z zero separate from limit switch (1=yes)
M5000 I5 A0 B0               ; Z min limit polarity (0=low trigger)
M5000 I5 A0 C0               ; Z max limit polarity (0=low trigger)
M5000 I5 A0 D7.000000        ; Z acceleration (mm/s²)
M5000 I5 A0 E0.050000        ; Z initial speed (mm/s)

; ===========================
; == MOTOR CURRENTS ==
; ===========================
M5000 I6 A12                 ; X motor idle current (0–31)
M5000 I6 B25                 ; X motor run current (0–31)
M5000 I6 C36.000000          ; X acceleration (°/s²)
M5000 I6 D36.000000          ; X deceleration (°/s²)
M5000 I6 E36.000000          ; X initial speed (°/s)
M5000 I6 P1                  ; X current change step size
M5000 I6 R1000               ; X current change interval (ms)
M5000 I6 F9                  ; Z idle current (0–31)
M5000 I6 S18                 ; Z run current (0–31)

; ===========================
; == RESIN HEATING / TEMPERATURE ==
; ===========================
M5000 I7 E30                 ; Resin target temperature (°C)
M5000 I7 F30                 ; Preheat target temperature (°C)
M5000 I7 S1440               ; Max preheat time (min)
M5000 I7 P35                 ; Single heating cycle timeout (min)
M5000 I7 R1                  ; Positive temp tolerance (°C)
M5000 I7 T5                  ; Negative temp tolerance (°C)
M5000 I7 X0.000000           ; Temp compensation 1–10°C
M5000 I7 Y0.000000           ; Temp compensation 10–20°C
M5000 I7 Z0.000000           ; Temp compensation 20°C+

; ===========================
; == X‑AXIS (TILT MOTOR) ==
; ===========================
M5000 I0 A1 B140.000000      ; X total tilt angle (°)
M5000 I0 A1 C900.000000      ; X max motor speed (°/s)
M5000 I0 A1 D0.007031250000  ; X angle per motor step (°/step)
M5000 I0 A1 E1               ; X motor direction
M5000 I0 A1 F1               ; X limit mode
M5000 I0 A1 S1               ; X homing direction
M5000 I0 A1 P36.000000       ; X homing speed stage 1 (°/s)
M5000 I0 A1 R36.000000       ; X homing speed stage 2 (°/s)
M5000 I0 A1 T0.000000        ; Pre-homing reverse angle
M5000 I0 A1 X60.000000       ; Backoff angle after limit trigger
M5000 I0 A1 Y0.000000        ; X zero position
M5000 I0 A1 Z1               ; X zero separate from limit switch
M5000 I5 A1 B0               ; X min limit polarity
M5000 I5 A1 C0               ; X max limit polarity

; ===========================
; == PEEL / LIFT PROFILES ==
; ===========================
M5000 I200 A36.000000        ; N-layer fast return speed (°/s)
M5000 I200 B36.000000        ; N-layer slow return speed (°/s)
M5000 I200 C36.000000        ; N-layer slow lift speed (°/s)
M5000 I200 D36.000000        ; N-layer fast lift speed (°/s)
M5000 I200 E0.000000         ; N-layer return angle stage 2
M5000 I200 F0.000000         ; N-layer lift angle stage 1
M5000 I200 S72.000000        ; Post-N fast return speed
M5000 I200 P72.000000        ; Post-N slow return speed
M5000 I200 R72.000000        ; Post-N slow lift speed
M5000 I200 T72.000000        ; Post-N fast lift speed
M5000 I200 X0.000000         ; Post-N return angle stage 2
M5000 I200 Y0.000000         ; Post-N lift angle stage 1

; ===========================
; == PEEL MODE / SYNC ==
; ===========================
M5000 I201 A1               ; Return mode (0=limit, 1=fixed angle)
M5000 I201 B1               ; Peel sync mode (0=sync, 1=X first, 2=Z first)
M5000 I201 E50              ; N-layer count
M5000 I201 C40.000000       ; X manual speed (°/s)
M5000 I201 D-10.000000      ; Max zero adjust range (°)
M5000 I202 A0.000000        ; Post-return dwell time (s)

; ===========================
; == PRINT END / PAUSE / STOP ==
; ===========================
M5000 I1 A5.000000          ; End-print lift speed (mm/s)
M5000 I1 B100.000000        ; End-print lift distance (mm)
M5000 I1 C1                 ; End-print lift mode
M5000 I1 D5.000000          ; Pause lift speed
M5000 I1 E100.000000        ; Pause lift distance
M5000 I1 F1                 ; Pause lift mode
M5000 I1 S5.000000          ; Stop lift speed
M5000 I1 P100.000000        ; Stop lift distance
M5000 I1 R1                 ; Stop lift mode
M5000 I1 T5.000000          ; Manual Z speed

; ===========================
; == LIGHT / FAN / BEEPER ==
; ===========================
M5000 I2 B200               ; Light fan frequency
M5000 I2 C200               ; Light frequency
M5000 I2 D200               ; Illumination frequency
M5000 I2 E3000              ; Beeper frequency
M5000 I3 B2                 ; Light fan mode
M5000 I3 C2                 ; Light mode (machine/file/hybrid)
M5000 I4 B255               ; Light fan PWM
M5000 I4 C255               ; Light PWM
M5000 I4 D255               ; Illumination PWM
M5000 I4 E100               ; Beeper volume
M5000 I4 F0                 ; Screen rotation
M5000 I4 S180               ; Screensaver timeout (s)
M5000 I4 P5                 ; Gray screensaver timeout (min)
M5000 I4 R0                 ; Resin estimation enable
M5000 I4 T870.000000        ; Vat max volume (ml)
M5000 I4 X25.500000         ; Resin detection max line (mm)
M5000 I4 Y4.000000          ; Resin detection min line (mm)

; ===========================
; == TEMPERATURE SAFETY ==
; ===========================
M5000 I7 A80                ; Temp protection upper limit (°C)
M5000 I7 B1                 ; Temperature sensor enabled
M5000 I7 C1                 ; Vat temp sensor enabled
M5000 I7 D60                ; Vat temp protection upper limit (°C)

; ===========================
; == STRAIN GAUGE / RESIN LEVEL ==
; ===========================
M5000 I203 B4.500000        ; Strain gauge movement speed (mm/s)
M5000 I203 C30000           ; Max calibration time (ms)
M5000 I203 D5000            ; Static detection time (ms)
M5000 I203 E50              ; Static detection threshold
M5000 I204 A45.000000       ; Resin detection start height (mm)
M5000 I204 B3.000000        ; Resin detection end height (mm)
M5000 I204 C0.050000        ; Resin detection step (mm)
M5000 I204 D2.500000        ; Resin detection speed (mm/s)
M5000 I204 E55              ; Resin detection trigger threshold
M5000 I204 S143.000000      ; Vat width (mm)
M5000 I204 P244.000000      ; Vat height (mm)
M5000 I204 R100.000000      ; Resin volume compensation (ml)

; ===========================
; == AUTO‑LEVELING (Z OFFSET WINDOW) ==
; ===========================
M5000 I205 A3.000000        ; Auto-level start height (mm)
M5000 I205 B-3.000000       ; Auto-level end height (mm)
M5000 I205 C0.050000        ; Auto-level step (mm)
M5000 I205 D2.000000        ; Auto-level speed (mm/s)
M5000 I205 E7750            ; Auto-level threshold

; ===========================
; == FOREIGN OBJECT DETECTION ==
; ===========================
M5000 I206 C3000            ; Obstruction detection threshold
M5000 I206 D1               ; Resin detection enable
M5000 I206 E10              ; Resin detection attempts
M5000 I206 F-55             ; Resin detection min threshold
M5000 I206 S55              ; Resin detection max threshold

; ===========================
; == CAMERA / TIMELAPSE ==
; ===========================
M5000 I208 A1               ; AI camera enable
M5000 I208 B100.000000      ; AI camera position
M5000 I209 A1               ; Timelapse enable
M5000 I209 B50              ; Height threshold to skip timelapse
M5000 I209 C30              ; Height to start timelapse
M5000 I209 D10              ; Timelapse interval (layers)
M5000 I209 E0               ; Manual Z home moves to zero?
M5000 I209 F1               ; Manual X home moves to zero?
M5000 I209 S10000           ; Fast-shot exposure time (ms)
M5000 I209 P70              ; Fast-shot interval (ms)

; ===========================
; == VAT HEATING / STIRRING ==
; ===========================
M5000 I215 A1000            ; Heating wait time (ms)
M5000 I215 B100.000000      ; X position during heating
M5000 I215 C40.000000       ; X speed during heating
M5000 I215 D3000            ; X interval (ms)
M5000 I215 E18.000000       ; Z upper position during heating
M5000 I215 Z5.000000        ; Z lower position during heating
M5000 I215 F5.000000        ; Z speed during heating
M5000 I215 X3000            ; Z interval (ms)
M5000 I215 Y1               ; Stirring mode (0=X, 1=Z)

; ===========================
; == FACTORY / MISC ==
; ===========================
M5000 I8 A50                ; Factory temp sensor max (°C)
M5000 I8 B0                 ; Factory temp sensor min (°C)
M5000 I212 A8420            ; Pre-N slow mode X time (ms)
M5000 I212 B4410            ; Post-N slow mode X time (ms)
M5000 I212 C8420            ; Pre-N fast mode X time (ms)
M5000 I212 D2430            ; Post-N fast mode X time (ms)
M5000 I212 E0               ; Print time compensation (ms)

; ===========================
; == FINAL SAVE ==
; ===========================
M5999 I0                    ; Save machine parameters