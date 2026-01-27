Load the Elegoo-Saturn-4-Ultra-16K.gcode onto a USB stick - load and 'print' the file via front panel controls. This causes the machine to write out its current values to the USB drive. This comes out as 100MachineParams.gcode, but is in chinese. 
The file 100MachineParams-English.gcode is the Chinese file run through GPT translator. 
100MachineParams-English - with section headers.gcode is the english file oreorganized into like sections for easier reference.

Mag_Plate-Z_offset_Patch-Saturn4Ultra16K-2o5mm.gcode  - is why I created the files above. I added a magnetic bedplate and needed to edit the Z offsets, limits and threshold values for objstruction detection. Measure your own bedplate and adjust as needed. Mine was 2.5mm of added thickness when the plate was mountded to the magnet.

These files are based on the firmware loaded as of 1/15/2026. 
