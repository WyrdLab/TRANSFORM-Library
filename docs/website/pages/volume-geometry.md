---
title: Shape of a mixed volume
class: TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.Cylinder
kind: component
summary: These parameter sets give a mixed volume its size and the height between its two ports. A second group, for volume and pipe models of your own, describes paths, plates and shells that are divided into nodes.
limit: For a mixed volume the shape sets only the volume and the height. Friction and the areas of walls are not part of it.
scope:
  code: Volume, height, diameters and areas of eight shapes
  validation: Does not apply, the shape is given
not_applicable:
  calculation: The shapes are formulas. Nothing is divided in space or time.
none:
  validation: A shape has no measurement of its own.
checks:
- kind: code
  what: "Volume between two walls whose length grows: volume and height"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.Volumes.Annulus_Volume
  vars: ["unitTests.x[1]", "unitTests.x[3]"]
  page: lumped-volume-annulus
- kind: code
  what: "Temperature of the mixed water in a volume of 2 m between two walls, at 300 K, into which water of 350 K flows"
  reference: Exact solution for a mixed volume
  test: TRANSFORMTest.Fluid.Volumes.Annulus_Volume
  vars: ["unitTests.x[2]"]
  unit: K
  page: lumped-volume-annulus
- kind: code
  what: "Cylinder given by its diameter, inclined by 30°: sum of volume and height"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_FlowPaths
  vars: ["unitTests.x[9]"]
  page: flow-path-shapes
- kind: code
  what: "Shapes divided into nodes, paths and volumes: hydraulic diameter, flow area, height, volume and wall area"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.Volumes.Geometry_Nodes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]"]
  page: flow-path-shapes
- kind: code
  what: "Gaps between plates, divided into nodes: hydraulic diameter and heated area"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.Volumes.Geometry_Nodes
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  page: flow-path-shapes
not_covered: |
  - The shell side divided into nodes, `Volume.ShellSide_STHX`.
references: []
---
## Choosing

For the volume models of the library, such as `SimpleVolume` and `MixingVolume`, from `ClosureRelations.Geometry.Models.LumpedVolume`:

| Volume | Class |
| --- | --- |
| Any shape, volume and height known | `GenericVolume`, the default |
| Same section over the length, area known | `Cylinder` |
| Round, diameter known | `Cylinder_specifyDiameter` |
| Between two walls, such as a downcomer | `Annulus` |

For **models of your own** that divide a flow path into nodes, from `Volumes.ClosureModels.Geometry.Models`. No current component of the library takes them.

| Flow path | Class |
| --- | --- |
| Sections given at the ends of the nodes | `Flow.StraightPipe`, `Flow.Generic` |
| Sections given for each node | `Volume.StraightPipe`, `Volume.Generic` |
| Gaps between flat plates | `Volume.PlateHX` |
| Around the tubes in a shell | `Volume.ShellSide_STHX` |

A pipe model takes yet other shapes: see [shape of a pipe](../DistributedVolume_1D/StraightPipe.html).

## Equations

With the flow area $A$, the length $L$ and the angle $\alpha$ from the horizontal, the volume and the height from `port_a` to `port_b` are

$$V = A\, L, \qquad \Delta z = L \sin\alpha$$

For `Annulus`, $A$ is `crossArea_outer` minus `crossArea_inner`. The pressure $p$ of the volume is that at half the height, and the ports see

$$p_a = p + \rho g\, \frac{\Delta z}{2}, \qquad p_b = p - \rho g\, \frac{\Delta z}{2}$$

## Assumptions and limits

- **Mixed:** the whole volume has one temperature and one composition, whatever its shape. Divide a tall vessel with layers into several volumes.
- **Full:** the volume has no liquid level. For a vessel with a level see [shape of a vessel with a level](../TwoVolume_withLevel/Cylinder.html).
- **Size of the volume:** a negative volume stops the run with a message. A volume of zero stores neither mass nor energy, and a warning says so.

## Use

{{figure volume-heights | A volume with its axis inclined. The ports lie at the two ends of the axis. The pressures are those of water at 20 °C, 995.6 kg/m³.}}

- **Set the size.** The flow area, or the diameter of `Cylinder_specifyDiameter`, has the default zero.
- **`Cylinder` need not be round:** any flow area that is constant over the length will do.
- **A positive `angle`** places `port_b` higher. A given `dheight` replaces the height from length and angle.
- **`GenericVolume` has no length,** so `angle` alone does nothing there. Give `dheight`.
- **Several ports:** `MixingVolume` has all ports of one side at the same height.
- **Shapes divided into nodes:** for a section that is not round, set `use_Dimension = false` in `StraightPipe`, or `use_Dimensions = false` in `Generic`, and give the area and the perimeter. `Flow.Generic` takes `nNodes + 1` sections, `Volume.Generic` takes `nNodes`. `nParallel` is part of these shapes: results whose names end in `_total` or `_parallel` are for all paths together.
- **Plates:** the heated area is $L\, W\, (2\, nParallel - nAreas\_NoHT)$. `nAreas_NoHT` is 0 by default; it counts the plate faces of this fluid that pass no heat, 2 if both outer gaps of the stack hold this fluid and 1 if one does.

## Example

A full vessel of 0.2 m² and 3 m height holds water at 20 °C. Water at 60 °C enters at the bottom with 2 kg/s.

{{code volume-geometry.mo}}

The volume is 0.6 m³. The pressure at the lower port is 29.3 kPa above that at the upper one, the weight of 3 m of water. The temperature rises with the time constant $\rho V/\dot{m}$ = 299 s: after 300 s it is 318.50 K, as in the calculation by hand.
