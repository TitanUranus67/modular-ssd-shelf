# Printed bay and cable-mounted drive trays

The keyed bay accepts one tray at a time. Use millimetres and print the STL files at 100% in the supplied orientations.

| STL | Use | Printed dimensions (X × Y × Z) |
| --- | --- | --- |
| [sata-bay.stl](sata-bay.stl) | Shared rail base with a rear stop | 88.7 × 150 × 15 mm |
| [sata-cassette.stl](sata-cassette.stl) | Four 7 mm, 2.5-inch SATA drives stacked on ledges at 12 mm pitch, with separate data and power cables | 80.7 × 145.5 × 52 mm |
| [nvme-cassette.stl](nvme-cassette.stl) | Early tray for four upright M.2 2280 drives on 18 mm centers, each with an individual extender | 80.7 × 145.5 × 21 mm |
| [bay-cable-clamp.stl](bay-cable-clamp.stl) | Removable saddle for securing cables to the rear of the bay | 14 × 26.3 × 36 mm in print orientation |

The PCB-equipped SATA cassette uses its own raised tray in [hardware/sata/mechanical](../hardware/sata/mechanical/). It reuses this bay. The [A1 NVMe carrier](../hardware/nvme/) uses different blade spacing and needs its own PCB mounting tray. The 18 mm-pitch NVMe STL above is for the earlier individual-extender configuration.

## Rear cable routing

![SATA tray, common bay and clamp with four stacked drives and their cables](sata-clamp-assembly.webp)

![NVMe extender tray installed in the same bay with four cables at the rear clamp](nvme-clamp-assembly.webp)

Both views use the printable bay, tray and clamp geometry. The drives, connectors and cable bends illustrate the intended routing. Check clearance with the actual leads.

## Editable files

Open [rail-bay-and-sata-tray.scad](rail-bay-and-sata-tray.scad) in OpenSCAD and set `part` to `"bay"` or `"cassette"` to export the corresponding model. [nvme-cassette.scad](nvme-cassette.scad) exports the extender tray. [bay-cable-clamp.scad](bay-cable-clamp.scad) exports the clamp in print orientation by default. Set `installed = true` to view the clamp in the bay's installed coordinates.

All four STLs were regenerated from the included source and compared triangle by triangle with the published meshes. Each is a closed manifold. CAD interference checks cleared the two cabled trays against the bay and rear clamp just short of the rear stop. Cable fit, retention and operating temperatures still need physical testing with the actual drives and leads.
