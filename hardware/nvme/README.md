# Four-drive NVMe cassette · A1

This archived KiCad 10 design uses a PCIe switch carrier and four removable M.2 blades. The electrical and clearance checks pass in CAD. The design has no physical validation.

| Board | Quantity per cassette | CAD files | Fabrication data |
| --- | ---: | --- | --- |
| Eight-layer carrier | 1 | [Carrier project](Carrier/Carrier.kicad_pro) | [Carrier Gerbers and drills](fabrication/Carrier-A1-fab.zip) |
| Six-layer blade | 4 | [Blade project](Blade/Blade.kicad_pro) | [Blade Gerbers and drills](fabrication/Blade-A1-fab.zip) |

Each board directory includes its schematic, layout, local symbol and footprint libraries, and a reference/value list. The fabrication packages include board-specific instructions, Gerbers, plated and nonplated Excellon drills, and IPC-D-356 netlists. For a bench test, a short PCIe slot riser and local 12 V at J21 connect one carrier to a host. A complete eight-cassette installation requires separate cabled PCIe expansion hardware.

## Revision A1 verification

The regulator-stage footprints were physically repositioned. The 14 A0 courtyard overlaps are resolved. Redundant vias and branches were removed, PCIe data and clock pairs tuned, and skew rules added to both projects. Both designs passed KiCad 10.0.8 DRC, ERC and PCB/schematic parity with zero messages and zero open connections. No DRC exclusions were added. There are 18 routed data/clock pairs plus five switch-side segments separated by AC-coupling capacitors. The maximum measured planar copper difference across those 23 comparisons is 0.009021 mm on carrier TX port 1. The KiCad skew limit is 0.05 mm per pair. The [pair measurements](review/pair-copper-lengths.csv) give per-net values and via counts. These checks cover board geometry. Impedance, propagation delay and operation with drives require the approved laminate construction and hardware measurements.

## One cassette

Four upright 92 × 34 mm daughterboards plug into a 68 mm-wide carrier at 16.3 mm centers. Each blade takes one 22 × 80 mm M-key PCIe SSD, a TE Connectivity 1-2199230-6 socket and a retention standoff. Four keyed Samtec HSEC8-113-01-L-DV-A-WT sockets take the blade edges. The board thickness and edge finish must agree with Samtec's mating-card drawing. The 01 connector targets a nominal 1.57 mm finished mating card. Match the M.2 retention hardware to the socket seating plane. Power off to install or remove either assembly.

The cassette electronics replace the individually cabled extenders. The carrier needs a new printable tray with standoffs at the four carrier holes. The existing loose-drive NVMe cassette STL has different mounting points. Maintain the outer rails. The distance from the front system PCB edge to the rear card fingers is about 124.4 mm. Allow room for the flexible slot riser, power wiring and blade insertion above the board. The PCB outlines and dimensions have been checked in CAD. A populated assembly has not been fit-tested.

## Electrical topology

Host → matched cabled PCIe host/target adapters → switched eight-slot PCIe expansion backplane → one short PCIe riser per cassette → carrier → four blades. Eight populated carriers give 32 NVMe endpoints. The commercial backplane, host and target adapters, cable, powered shelf, and printed tray are outside these two PCB projects. One single-cable reference configuration is an OSS-BP-416, two OSS-PCIe-HIB38-x4 adapters (one in host mode in the host, one in target mode in the backplane), and one PCIe External Cable 2.0 compliant x4 cable. The HIB38-x4 has an active end-of-life notice. This is a candidate integration, with no system-level hardware test. Its target slot requires a matching target adapter. Confirm single-cable operation of the chosen adapter pair, host slot availability, backplane power, riser lengths and BIOS support before committing to a shelf. A SATA/SAS HBA cannot terminate this link.

The ASM1184e uses one upstream PCIe Gen2 ×1 link shared by four SSDs. Budget roughly 500 MB/s per cassette in each direction before packet overhead; aggregate shelf throughput depends on the negotiated cable link and switch topology. Each SSD uses lane 0. The keyed blade interface is custom, with its contact map taken directly from the schematic in the [interface table](interface.csv). Host TX/RX naming in the schematics follows the reference design. CLKREQ# is pulled up on the blade and the design assumes the reference clock is supplied while the shelf operates. Review power management and reset behavior with the selected backplane.

J21 is the local 12 V input (pin 1 +12 V, pin 2 GND). Bulk power comes from the shelf PSU. Each SSD has a separate buck converter. The switch has independent 1.2 V and 3.3 V rails. Eight cassettes need separately protected branches sized using the cold-start and sustained loads of the actual SSDs. Provide a common grounding and power sequence with the host/target system. Validate regulator compensation, capacitor DC-bias ratings, inductor saturation current, rail ramp, PERST#, reference clocks and thermal rise on one cassette before scaling.

## Layout and validation scope

A1 is a prototype engineering design. ERC is a netlist-level check. The project symbols are physical pin maps with passive electrical typing; ERC does not independently check power sequencing, differential direction, drive strength or voltage compatibility. The PCB reports use the project design rules. Review the actual layer stack and high-speed routing against a fabricator's controlled-impedance offering. Check data and clock impedance targets with the component/connector specifications, intra-pair skew, return paths, reference-plane transitions, stubs and via geometry. The layout uses small through-vias, including some in component lands; agree on via filling/capping or revise escapes before assembly. Verify edge fingers, mask openings, plating and insertion bevels. No hardware, compliance test or physical order has been completed.

## Design lineage

The switch circuit, buck converter circuits, portions of local copper, and certain embedded footprints derive from Will Whang's MIT-licensed CM4-Nvme-NAS project. The CM4 and RP2040 are omitted. Upstream CEM interface, shelf power enable, blade interfaces, board shapes and modular layout are specific to this revision. See the [original license notice](REFERENCE-LICENSE.txt).

- Reference project: https://github.com/will127534/CM4-Nvme-NAS
- TE M-key socket: https://www.te.com/en/product-1-2199230-6.html
- Cabled-backplane candidate: https://onestopsystems.com/products/expansion-backplane-8-pcie-x4-slots-416
- Host/target adapter and cable connector specification: https://onestopsystems.com/products/switch-based-cable-adapter-pcie-x4-gen-3-host
- Additional footprint sources: KiCad Libraries, https://www.kicad.org/libraries/license/ (CC BY-SA 4.0 with KiCad library exception).

## High-speed review notes

The blade connects M.2 pins 41/43 to switch-side RX positive/negative and 47/49 to switch-side TX positive/negative. The two data pairs therefore use lane polarity inversion relative to the conventional negative/positive order at those contact numbers. Check receiver polarity handling in both directions during link training. Pins 53/55 carry REFCLK negative/positive with no reversal. The carrier's upstream edge takes host transmit on B14/B15 to switch receive and switch transmit through coupling capacitors to host receive on A16/A17.

The pair-copper-lengths.csv report totals track and arc lengths by named net and counts through-vias. Values exclude via barrels, connectors, package traces, and switch-side portions separated by series capacitors. They are layout diagnostics, not end-to-end delays. Use the fabricator-approved stackup to verify channel impedance, then validate the intended riser and backplane on hardware. The saved project DRC includes footprint courtyard overlap, missing courtyard and silkscreen checks. The A1 courtyard and silkscreen checks pass.

## First hardware test after layout sign-off

1. Check the drive labels. This retention layout is for 2280 M-key PCIe modules. A 2230, 2242 or 2260 module needs a matching retention point; M.2 SATA drives require a SATA controller.
2. With the host disconnected and all blades removed, power one carrier from a current-limited 12 V bench supply. Verify input polarity, ground continuity, the switch rails, and 3.3 V at all four blade sockets against interface.csv. Check rail startup with a scope before inserting a drive.
3. With power off, install one blade and a spare drive. Connect the test host, capture `lspci -tv` and `lspci -vv`, and verify the endpoint, negotiated link width/speed and repeated cold boots. Check kernel AER messages. Repeat for each port.
4. Load four spare drives together using read-only workloads. Check link error counters, power droop at the connectors, regulator and SSD temperatures, and drive serial numbers. Validate the final risers, cable, shelf cooling and all eight carriers with the intended host before assigning drives to any Unraid pool.
