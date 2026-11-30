Load the Elegoo-Saturn-4-Ultra-16K.gcode onto a USB stick - load and 'print' the file via front panel controls. This causes the machine to write out its current values to the USB drive. This comes out as 100MachineParams.gcode, but is in chinese. 
The file 100MachineParams-English.gcode is the Chinese file run through GPT translator. 
100MachineParams-English - with section headers.gcode is the english file oreorganized into like sections for easier reference.

Mag_Plate-Z_offset_Patch-Saturn4Ultra16K-2o5mm.gcode  - is why I created the files above. I added a magnetic bedplate and needed to edit the Z offsets, limits and threshold values for objstruction detection. Measure your own bedplate and adjust as needed. Mine was 2.5mm of added thickness when the plate was mountded to the magnet.

These files are based on the firmware loaded as of 1/15/2026. 

Added in November 2026, on firmware v1.5.7, one folder each. The two setting changes each have a G-code file to make the change, one to undo it, and a README covering what it changes, why, the symptom, the measured result and how to undo it. I used get_current_settings.gcode above to export and check the settings before and after every change.

auto-level-force/ - halves the auto-level trigger force (I205 E 7750 -> 3875). It gave back about 0.42mm of base height lost to first-layer squish.

firmware-v1.5.7/ - the full settings export from firmware v1.5.7, with ELEGOO's comments translated line for line and their warnings kept, for reference (don't run it as is). Its README compares it with the January export above, collects ELEGOO's warnings, and lists what I learned from testing: how auto-level sets Z = 0, why the stored Z zero position (I0 A0 Y) doesn't set print height, why the two-stage tilt release must stay off, and what I212 is for.

slow-tilt-release/ - slows the vat's tilt release to 9 deg/s for the first 50 layers, as one single-stage move. On large flat prints it stopped loud pops and knocks, and the strain gauge reading during the peel dropped by about half. Adds about 9.7 minutes per print. Its README also warns not to use the two-stage release (I200 F or I210 F above 0): on v1.5.7 the vat only tilts part of the way out, then counts back the full 140 degrees and grinds against its stop.

To apply these cleanly, create your own settings export file first (taken before you changed anything), then run the patches one at a time, exporting with get_current_settings.gcode after each one to check what changed. Don't stack patches onto settings you aren't sure of.
