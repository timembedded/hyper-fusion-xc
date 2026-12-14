# Enclosure

## Source geometry and model selection

The two original Carnivore2 STL shells are stored alongside the OpenSCAD files. Keep them there for import. The [original attribution](../case/readme_case.txt) credits Cristiano Goncalves.

- Use [msx-base-cartridge.scad](../case/msx-base-cartridge.scad) for a reusable cartridge enclosure. The module `base_half(n)` provides shell 1 or 2 in assembly coordinates. It restores the old CF slot and jack opening by extending intact cross sections of the rear wall.
- Use [hyper-fusion.scad](../case/hyper-fusion.scad) for the HyperFusion openings and PCB outline preview. OpenSCAD is the enclosure design tool. FreeCAD can be used to inspect STEP components.

## PCB alignment and openings

All dimensions are in millimetres. The board outline follows Edge.Cuts in the [KiCad layout](../board/HyperFusionXC.kicad_pcb). H1 at (120.7973, 113.60866) maps to the support at (−36.68, −35.82) on shell s1. The function `xy()` swaps the KiCad axes and translates the origin. H2 at (177.05, 118.79788) provides the second alignment check. KiCad specifies a board thickness of 1.6 mm. The PCB underside seats on the flat H1 and H2 shoulders at z = 7.55 mm. The upper face is at 9.15 mm. The enclosure pocket allows 0.25 mm around the board outline and 0.20 mm above the upper face. Cross sections at both shoulders show contact below and clearance above. A solid intersection check of the drilled PCB outline against each rendered shell returned zero overlap volume. In KiCad the s1 model at H2 uses a Z offset of -9.15 mm and the rotated s2 model at H1 uses +7.80 mm.

| Component | Opening |
|---|---|
| AX1 and AX2 | Rear audio jacks. Trial diameter 6.8 mm including clearance, with the centreline 2.9 mm above the PCB top. |
| J2 | Rear card slot below the PCB. |
| J3 and J4 | USB-C. J3 is on B.Cu at the rear wall. J4 is on F.Cu at the side wall. |
| X2 | Rectangular rear connector opening. |
| S1 and S3 | Two round rear access holes, each 1.0 mm in diameter, centred 0.75 mm above F.Cu, midway between the 0.30 and 1.20 mm edges of the EVQ-P7A01P actuator face. |
| LED1 | Covered by the lid. |

## Preview, export and fit checks

1. Open the desired SCAD file and select `assembly` for `part`. Press F5 to preview. The HyperFusion PCB preview shows the outline. Use KiCad and the STEP models to inspect component volumes.
2. Select `s1` and `s2` in turn. Press F6 and export each shell as a separate STL. The model orients s2 for printing.
3. For the first physical fit check, seat the PCB on both supports, close the shells and check the MSX contact edge protrusion. Test both audio plugs, both USB plugs, the card, X2 and access to S1 and S3. Record the board revision, model version, component reference, direction and measured correction in millimetres.

All four shells have passed the render check. Connector heights and clearances still need physical verification.

## STEP exports

The [STEP directory](../case/step) contains both enclosure variants. Each assembly file holds two solids in their installed positions, in the s1 coordinate system. The individual s1 and s2 files use the OpenSCAD print orientations. These are faceted solids derived from the OpenSCAD meshes. The conversion used a 0.002 mm mesh simplification tolerance. All six exports were read back with OpenCascade and checked for solid validity, count and volume. Regenerate the exports after changing either source model.

## Amphenol USB-C placement

Both ports use the 12401948E412A mid-mount footprint. J3 is on B.Cu at (179.76575, 72.50) mm, rotation 0�. J4 is on F.Cu at (192.7673, 76.20) mm, rotation 90�. Footprint and board-level Edge.Cuts form both 9.14 mm wide seats. The port centreline is 0.65 mm from the mounting copper towards the component. The seats have constant width from the board edge to the rounded inner corners. The metal lips are flush with the local rear wall at x = -83.64 mm (J3) and side wall at y = 42.00 mm (J4) in assembly coordinates. The local connector STEP is the supplied manufacturer model aligned to the KiCad footprint.

The rear opening follows the current J3 footprint and retains 0.40 mm nominal clearance per side. The updated assembly STEP has zero nominal overlap with J3 in the OpenCascade intersection test. Cable overmould fit remains to be tested.
