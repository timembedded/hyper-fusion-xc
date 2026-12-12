# Hardware and firmware

## PCB design

Open the [KiCad project](../board/HyperFusionXC.kicad_pro). Trace signals and net names in the [schematic](../board/HyperFusionXC.kicad_sch). Use the [PCB layout](../board/HyperFusionXC.kicad_pcb) for positions, rotation, mounting side and board outline. The board directory holds [local footprints](../board/Library.pretty), [STEP models](../board/3dmodels), production data in `production/` and backups in `HyperFusionXC-backups/`.

## Hardware targets

| Target | Development entry point | Project configuration |
|---|---|---|
| Prototype FPGA | [Prototype Quartus project](../firmware/proto/fpga.qpf) | Cyclone II, EP2C8Q208C8, top-level entity `top` |
| Final FPGA | [Cyclone 10 LP Quartus project](../firmware/cl10som/fpga.qpf) | Cyclone 10 LP, 10CL025YU256C8G, top-level entity `top` |
| Audio processor | [ESP-IDF project](../firmware/esp32s3/CMakeLists.txt) | ESP32-S3, target `esp32s3` in sdkconfig |

Both Quartus projects have HDL in `hdl/`, IP in `ip/`, pin assignments and project settings in `fpga.qsf`, and timing constraints in `fpga.sdc`. The [prototype README](../firmware/proto/README.md) documents the MSX I/O ports and memory map. The [cl10som README](../firmware/cl10som/README.md) also describes the prototype. Check the cl10som implementation and board connections when changing the final design.

Start tracing ESP32-S3 firmware in [main.c](../firmware/esp32s3/main/main.c) and the [component build definition](../firmware/esp32s3/main/CMakeLists.txt). The latter lists the FPGA interface, SPI, I²S, DAC, audio emulation sources and embedded MOONSOUND.rom.

The handover currently records enclosure render checks. A reproducible firmware build and hardware test for each selected target remain to be documented.
