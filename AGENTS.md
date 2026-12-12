# HyperFusion XC

Use Dutch for conversation with the project owner. Use English for project documentation, filenames, code identifiers, comments, model parameters and other project deliverables.

Start each session with the [project handover](docs/README.md). Update it when a design decision, test result or open task changes.

The Cyclone II prototype and Cyclone 10 LP target use separate Quartus projects. Check pin assignments, clocks and the selected device before changing firmware. The ESP32-S3 handles audio processing.

Use the KiCad board in board/ for the PCB outline, mounting holes, footprint positions and mounting sides. For mechanical work, preserve the original Carnivore2 STL files. Use case/msx-base-cartridge.scad for the reusable enclosure and case/hyper-fusion.scad for cartridge-specific openings. Work in millimetres and check alignment at both H1 and H2 after board revisions. Record whether dimensions come from footprints, trial clearances or physical measurements. Check each shell separately and verify access to the cartridge contacts.
