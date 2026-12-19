# Four-drive SATA cassette · A1

A six-layer carrier connects a removable ASRock ASM1064 controller to the host PCIe slot and distributes fused 5 V power to four 7 mm, 2.5-inch SATA SSDs. The printed cassette adds PCB supports to the shared bay's drive ledges and runners. The controller plugs and cables need open space above and behind the bay.

| Project files | Contents |
| --- | --- |
| [SATA KiCad project](SATA/SATA.kicad_pro) | Editable schematic, board and local libraries |
| [Fabrication archive](fabrication/SATA-cassette-A1-fab.zip) | Gerbers, plated and nonplated drills, IPC-D-356 netlist and board notes |
| [Assembly BOM](assembly-BOM.csv), [placement data](review/SATA-positions.csv), [assembly drawing](review/SATA-assembly.svg) | One carrier and its harnesses |
| [Cassette source](mechanical/sata-pcb-cassette.scad), [print mesh](mechanical/sata-pcb-cassette.stl) | Four-drive printable frame with PCB supports |

## Controller and test interface

The **ASRock Industrial M2-SATA-4P** contains the active PCIe-to-SATA controller and four SATA sockets. The similarly named M2X4-SATA-4P requires flexible I/O lanes and is electrically incompatible with this board. Install the removable controller and standoff after soldering the carrier.

A short passive PCIe slot riser carries slot 3.3 V, lane 0, reset and a continuously available reference clock. CLKREQ# is pulled up locally. Remove or install the module and drives with power off. A single cassette can be tested in one host PCIe slot before integrating the external backplane.

## Connect the four drives

| Connector | Connection |
|---|---|
| J1 | PCIe x1 card edge. Slot 3.3 V powers only the controller. |
| J2 | ASRock 3042 controller. Install at the socket's insertion angle, lower onto H5 and secure using an M2 screw. |
| J3 | Dedicated, externally protected, regulated **5 V** shelf feed. Pin 1 is +5 V. Pin 2 is common ground. A 12 V-only shelf requires a separate 5 V converter. |
| J4, J5, J6, J7 | Bottom through top drive power. Pin 1 supplies fused +5 V and pin 2 is ground. Each branch has a 2 A fast-acting fuse. |
| SATA3_1 through SATA3_4 on the ASRock module | Four separate, ordinary 7-pin SATA data leads, one per drive. Match port 1 to the bottom drive through port 4 to the top for easy troubleshooting. |

Each power harness uses a Molex 43645-0200 housing, two matching female terminals, and a 15-pin **drive-end** SATA power receptacle/pigtail. Wire by numbered contacts and continuity, independent of insulation color. Join the fused +5 V conductor to SATA P7–P9 and the return to P4–P6, P10 and P12. Leave P1–P3, P11 and P13–P15 unpowered. Check the drive manufacturer's connector definition, including P11, for the drives being fitted. Use 20 AWG branch wire compatible with the chosen terminals. Route the drives' cables underneath the raised rear deck and around its open sides. Connect the four upright module data plugs from above.

Size the supply, feed wiring and upstream protection for the actual drives. The prototype design target is up to 1.5 A per drive and 6 A total; a higher-current or higher-inrush drive needs its own validation. Feed J3 from a suitably protected shelf supply branch. The 2 A fuses provide fault protection. Establish a common return with the host and power down before plugging.

## Mechanical fit

Print the supplied cassette STL at 100%, flat as exported. The part measures 80.7 × 145.5 × 54 mm. Four 7 mm drives sit at 12 mm pitch. The board fits the four posts with M3 × 8 mm screws in 2.6 mm pilot holes. Tap or size the pilots for the printed material. Board coordinates measured from its front-left corner are (4,20), (68,20), (4,52) and (68,52) mm. H5 is the controller retention point. Use an M2 through-fastener and nominal 2.5 mm insulating spacer to support the controller level with the TE socket seating plane (2.48 mm reference). Keep underside hardware above the top drive within 3 mm of the PCB underside.

The board body is 72 × 58 mm. It sits 5 mm above the top drive with the rear edge fingers projecting about 10 mm past the cassette. This design keeps the footprint on the runners and needs extra installed height for upward-facing plugs and their cable bends. Check with the actual drives, riser and leads before stacking bays vertically. The editable SCAD includes a nominal assembly preview.

## First test

With the controller and drives removed and the host off, verify J3 polarity and continuity of the four harnesses. Energize J3 from a current-limited 5 V source and measure the 15-pin connectors at their drive ends. Confirm polarity, 5 V at P7–P9 and no voltage on the reserved or unused rails. Power down, install the module and one spare SSD, then cold boot. Check for the ASM1064 with `lspci -nnk` and identify the SSD by serial with `lsblk -d -o NAME,MODEL,SERIAL,SIZE`. Repeat for all ports and finally four drives at once. Measure the farthest drive's 5 V rail and connector temperatures under load; check kernel logs for SATA link resets or PCIe AER errors before assigning drives to an Unraid pool.

## Checks and provenance

The [review directory](review/) contains the KiCad 10.0.8 DRC, schematic parity and ERC reports. All three PCIe pairs have independent 0.05 mm skew rules. Pair lengths and the direct connector-to-connector pin checks are recorded in the [channel check](review/PCIe-channel-check.csv). The schematic uses passive pin symbols. ERC alone does not verify voltage suitability or port direction. The printed supports and nominal board do not intersect the four drive envelopes in the CAD check. First-article assembly, impedance coupon measurements, thermal loading, Unraid enumeration and physical cable fit remain untested.

The board uses KiCad library footprints (CC BY-SA with the KiCad library exception). The TE socket footprint is adapted from Will Whang's CM4-Nvme-NAS, distributed under the [included MIT notice](REFERENCE-LICENSE.txt). Connector drawing C-2199230 and the ASRock module guide were used for the carrier design.

- ASRock module, pinout and mechanical drawing: https://download.asrock.com/IPC/Manual/Jumper/M2-SATA-4P.pdf
- TE socket: https://www.te.com/en/product-1-2199230-6.html
- PCB stackup: https://jlcpcb.com/impedance (JLC06161H-3313A)
- Molex receptacle: https://www.molex.com/en-us/products/part-detail/0436450200
- Molex terminals: https://www.molex.com/en-us/products/part-detail/430300007
- SATA power reference: Seagate BarraCuda SATA SSD Product Manual, document 204960300, Table 9. Cross-check your drive model.
- Footprint sources: https://www.kicad.org/libraries/license/ and https://github.com/will127534/CM4-Nvme-NAS

Assembly house note: the position CSV uses KiCad footprint origins. In particular, J2's library origin is near the contact row. Use the assembly drawing, pin-1 location, and the part's actual pickup center for machine setup.
