; === Saturn 4 Ultra – Magnetic Plate Offset + Detection Patch ===
; For +2.5 mm magnetic plate stack
; Geometry corrections + stronger desensitization for resin/obstruction detection

; --- Auto-level window shift (+2.5 mm) ---
M5000 I205 A5.500000        ; auto-level start height
M5000 I205 B-0.500000       ; auto-level end height

; --- Resin detection end height shift (+2.5 mm) ---
M5000 I204 B5.500000        ; resin detection end height

; --- Resin detection force threshold (fixes "overfull") ---
M5000 I204 E95              ; was 55 → bumped to 95

; --- Obstruction detection threshold (fixes false "foreign matter") ---
M5000 I206 C10000           ; was 3000 → bumped to 10000 - another vendor had 12K

; --- Save parameters ---
M5999 I0