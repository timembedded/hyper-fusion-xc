# Hardware and firmware

## PCB design

Open the [KiCad project](../board/HyperFusionXC.kicad_pro). Trace signals and net names in the [schematic](../board/HyperFusionXC.kicad_sch). Use the [PCB layout](../board/HyperFusionXC.kicad_pcb) for positions, rotation, mounting side and board outline. The board directory holds [local footprints](../board/Library.pretty), [STEP models](../board/3dmodels), production data in `production/` and backups in `HyperFusionXC-backups/`.

U9 uses the [project-local TPS25821DSSR STEP model](../board/3dmodels/TPS25821DSSR.step). It represents the TI DSS0012B package with a 2.00 mm by 3.00 mm nominal body and 0.80 mm maximum seated height. The simplified model includes the terminals, exposed pad and pin 1 marker. Use it for visualization and package-envelope checks. [TI package drawing](https://www.ti.com/lit/ds/symlink/tps25821.pdf#page=32)

MP1 uses the project-local WA-SMSI_9774015151 footprint. Its GND land is a 6.00 mm outer diameter and 4.10 mm inner diameter copper ring around the 3.70 mm non-plated hole. The four stencil openings follow the copper ring. This adds 0.20 mm of radial copper clearance and reduces the solder land relative to the [Würth recommended pattern](https://www.we-online.com/components/products/datasheet/9774015151.pdf#page=1). KiCad DRC on 14 December 2026 reported zero errors and zero unconnected items after the change. Assembly has yet to be verified.

The board-level custom rule in [HyperFusionXC.kicad_dru](../board/HyperFusionXC.kicad_dru) connects Q1 pad 1 directly to the F.Cu GND zone. A thermal relief at that pad resolves only one spoke, including with a 0.26 mm spoke width and 0.25 mm gap. After synchronizing MP1 from the project library and refilling the zones, KiCad reported zero DRC violations and zero unconnected items.

After an external edit to the local MP1 footprint, the PCB Editor still reported a library mismatch when reopened, while the KiCad 10.0.8 CLI reported zero violations on disk. Fully exiting KiCad, including the project manager, and reopening the project cleared the stale warning.

J3 and J4 use the [local straight-cutout Amphenol footprint](../board/Library.pretty/USB_C_Receptacle_Amphenol_12401948E412A_Straight_Cutout.kicad_mod). Each 9.14 mm cutout retains the original internal corner radii. Board-level Edge.Cuts segments connect the footprint ends to the respective board edges. These segments are required because J3 and J4 sit at different depths from the outline. Both openings and recesses were verified in the bare-board STEP export. J4 uses a board-level direct GND connection for the overlapping A12/B1 pads. KiCad reported zero DRC violations and zero unconnected items after refilling the zones. Physical fit remains to be verified.

The [baseboard review](baseboard-review.md) records SR-06, including the MSX slot power budget, the SOM interface and the J3 USB-C power role.

## FPGA SOM

The [standalone SOM review](../sub/som-fpga-lp/docs/schematic-and-pcb-review.md) records SR-04 as closed in design review. C26 and C99 specify Samsung `CL31A226KAHNNNE` (22 µF, 25 V, 1206, JLCPCB `C12891`). The estimated small-signal capacitance has margin over Semtech's input guidance, and PCB DRC and schematic parity pass. The worst-case rail current budget, prototype measurements and production export remain follow-up tasks.

Use 0603 (1608 metric) or larger packages for SOM chip passives. The SR-05 schematic and PCB use 0603 low-DCR ferrite beads on both PLL branches. VCCD_PLL also has a 0603 0.2 Ω series resistor and a 0603 1 µF bypass. The layout passes PCB DRC and schematic parity. The SOM review records the remaining high-frequency bypass and filter-response checks.

## Hardware targets

| Target | Development entry point | Project configuration |
|---|---|---|
| Prototype FPGA | [Prototype Quartus project](../firmware/proto/fpga.qpf) | Cyclone II, EP2C8Q208C8, top-level entity `top` |
| Final FPGA | [Cyclone 10 LP Quartus project](../firmware/cl10som/fpga.qpf) | Cyclone 10 LP, 10CL025YU256C8G, top-level entity `top` |
| Audio processor | [ESP-IDF project](../firmware/esp32s3/CMakeLists.txt) | ESP32-S3, target `esp32s3` in sdkconfig |

Both Quartus projects have HDL in `hdl/`, IP in `ip/`, pin assignments and project settings in `fpga.qsf`, and timing constraints in `fpga.sdc`. The [prototype README](../firmware/proto/README.md) documents the MSX I/O ports and memory map. The [cl10som README](../firmware/cl10som/README.md) also describes the prototype. Check the cl10som implementation and board connections when changing the final design.

Start tracing ESP32-S3 firmware in [main.c](../firmware/esp32s3/main/main.c) and the [component build definition](../firmware/esp32s3/main/CMakeLists.txt). The latter lists the FPGA interface, SPI, I²S, DAC, audio emulation sources and embedded MOONSOUND.rom.

The handover currently records enclosure render checks. A reproducible firmware build and hardware test for each selected target remain to be documented.
