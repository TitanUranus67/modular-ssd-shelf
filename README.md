# Modular SSD shelf

A 3D-printable drive bay for reusing small SSDs with an Unraid server. Each removable cassette holds four drives. The proposed 32-drive shelf combines eight cassettes and connects to the host through an external PCIe expansion link.

![Four SATA drives stacked in the printed cassette, with cables routed through the shared rear clamp](mechanical/sata-clamp-assembly.webp)

The original cabled SATA tray installed in the common bay. Drives, plugs and cable paths illustrate the intended routing.

**Prototype status.** Development stopped before fabrication. The quote for five bare NVMe blade PCBs was US$751.48 plus $26.55 shipping ($778.03 total). One four-drive NVMe cassette also needs a switch carrier, components and assembly. The CAD and fabrication files are published here for anyone who wants to inspect or adapt the work.

| Start here | What you'll find |
| --- | --- |
| [Printable parts](mechanical/) | Shared keyed bay, four-drive SATA and NVMe trays for individually cabled drives, removable rear cable clamp, editable OpenSCAD and STLs. |
| [SATA cassette PCB](hardware/sata/) | Six-layer board, socket for an ASRock M2-SATA-4P controller, fused 5 V distribution, and a printable frame for four stacked 7 mm 2.5-inch SSDs. |
| [NVMe carrier and blade PCBs](hardware/nvme/) | Eight-layer ASM1184e switch carrier and four six-layer blades. Each blade holds one M-key 2280 SSD. The four drives share a PCIe Gen2 ×1 uplink. |

For a mechanical test, start with the [shared bay](mechanical/sata-bay.stl) and the [stacked SATA tray](mechanical/sata-cassette.stl). Print at 100% in millimetres. The [PCB-equipped SATA frame](hardware/sata/mechanical/sata-pcb-cassette.stl) fits the same rails. The printable NVMe tray holds individually cabled extenders. The A1 switch carrier needs a different mount, which remains undesigned.

Each electronics directory includes editable KiCad projects, BOMs, Gerbers, drills and review reports. All three A1 boards passed KiCad design-rule and electrical-rule checks. Physical fit, cooling, link training, power delivery under load and Unraid drive detection remain untested. The full single-cable shelf also requires a separate switched backplane, matched host and target adapters, a cable and shelf power.

Upstream hardware and footprint attributions are recorded in the [NVMe design notes](hardware/nvme/README.md#design-lineage) and [SATA design notes](hardware/sata/README.md#checks-and-provenance).
