# HyperFusion XC project handover

HyperFusion XC is an MSX cartridge with an Altera FPGA and an ESP32-S3 for audio processing. The hardware prototype uses a Cyclone II. The final design targets a Cyclone 10 LP.

## Current work as of 27 December 2026

The [baseboard review](baseboard-review.md) records SR-06, including the MSX slot power budget and connector ground returns. The routed J3 circuit uses ESP32 GPIO41 for TPS25821 host enable, GPIO39 for the switched CC pull-downs and GPIO40 for active-high VBUS-valid detection from U16. U15 drives J4 debug reset. KiCad DRC and schematic parity pass. Firmware handling, role transitions and 5 V supply qualification remain open. The [hardware and firmware guide](hardware-and-firmware.md#fpga-som) links to the standalone SOM review.

The [audio schematic review](baseboard-review.md#audio-schematic-review--26-december-2026) records the verified VR1 and MSX slot DAC schematic corrections. The audio PCB is routed and passes DRC and schematic parity. The AX1 signal chain and local return corrections are verified. C28 and the exposed pad share GNDA with VSSA. C111 and C112 return to VSSD on GND. ERC, DRC and schematic parity pass. VR1 C22 and C32 now use the existing Samsung 4.7 uF part, with DC-bias margin checked against the regulator guidance. The tested codec clock return improvements are applied to the PCB. The saved B.Cu GND zone and three standard stitching vias at U5 and the layer transitions pass DRC and schematic parity. AX1 is the primary output. The J6 BTL drivers are to remain disabled, and J6 headphones require external coupling. Codec firmware and prototype AX1 noise measurements remain open.

The reusable OpenSCAD base closes the old Carnivore2 CompactFlash and audio jack openings. The HyperFusion model adds openings for the current PCB. All four individual shells have rendered as closed meshes in OpenSCAD. A physical fit check with the board, card, plugs and MSX slot is still pending.

Start a session by reading the [project instructions](../AGENTS.md) and running `git status --short` from the repository root to identify existing local changes. Follow the [enclosure guide](enclosure.md) for mechanical work or the [hardware and firmware guide](hardware-and-firmware.md) for electronics and software.

## Keeping the handover current

After a design decision or test, update the relevant guide with the hardware revision, supporting source or measurement, and the next open check. Update the dated summary above when the project status or priority changes. Keep SOM design, review and sourcing details in the SOM repository. Link to its documentation from the baseboard handover.

Verified STEP exports of both enclosures are available in [case/step](../case/step), including the individual shells and their assemblies.
The HyperFusion board pocket and KiCad shell offsets now use the measured mounting shoulders. The bare board passed the digital seating and interference checks described in the enclosure guide. Physical fit remains to be tested.
