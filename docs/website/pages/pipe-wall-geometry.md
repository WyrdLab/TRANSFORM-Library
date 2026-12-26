---
title: Shape of a pipe with walls
class: TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.Pipe_Wall.StraightPipe
kind: component
summary: These parameter sets describe a flow path together with the one or two round walls around it, for the pipe models that include walls. They give the inner radius, the thickness and the radial nodes of each wall.
limit: The wall is always that of a round pipe with the same wetted perimeter as the flow path. For an annulus set the inner radius of the wall yourself.
scope:
  code: Radii, thicknesses and wall volumes, and the heat flow through one and two walls
  validation: Does not apply, the shape is given
not_applicable:
  calculation: The shapes are formulas. The page of the pipe with walls treats the number of nodes in the wall.
none:
  validation: A shape has no measurement of its own. No measurement of a pipe with walls has been compared here.
checks:
- kind: code
  what: "Inner radius of the wall, also around a bore of 20 and then 40 mm, and volumes and thicknesses of one and of two walls around a bore of 20 mm"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.Pipes.WallRadius_UnequalVolumes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[4]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: pipe-wall-geometry
- kind: code
  what: "Steady heat flow through one and through two walls around a bore of 20 mm"
  reference: Hand calculation of the thermal resistances in series
  test: TRANSFORMTest.Fluid.Pipes.WallRadius_UnequalVolumes
  vars: ["unitTests.x[3]", "unitTests.x[5]"]
  page: pipe-wall-geometry
- kind: code
  what: "Volume of a second wall of 3 mm around an inner one of 6 mm, in the part of a pipe where the inner wall is thicker than in the rest"
  reference: Volume of the ring, by hand
  test: TRANSFORMTest.Fluid.Pipes.TwoWalls_UnequalThickness
  result: "Within 10<sup>−6</sup> of its value"
  page: pipe-wall-geometry
- kind: code
  what: "Wetted wall divided over two transfer surfaces: inner radius for a round bore, for a slot and for a given radius, and the area at the wall"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.Pipes.WallRadius_SplitSurfaces
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: pipe-wall-geometry
- kind: code
  what: "Wall volume of a pipe of nominal size, NPS 2 schedule 80"
  reference: Hand calculation from the diameters of the standard [ASMEB36]
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_PipesAndRings
  vars: ["unitTests.x[4]"]
  page: flow-path-shapes
not_covered: |
  - The heat flow through a wall around a bore that changes along the pipe.
  - The conduction in a wall that is not round, compared with that in the round wall of the model.
  - Other pipe sizes than NPS 2 schedule 80.
references:
- {key: ASMEB36, text: "ASME B36.10M, *Welded and Seamless Wrought Steel Pipe*, and ASME B36.19M, *Stainless Steel Pipe*."}
---
## Choosing

| Pipe | Class |
| --- | --- |
| Straight, one wall | `Pipe_Wall.StraightPipe` |
| Straight, two walls, for example steel and insulation | `Pipe_Wallx2.StraightPipe` |
| Volumes that differ, one wall | `Pipe_Wall.GenericPipe` |
| Volumes that differ, two walls | `Pipe_Wallx2.GenericPipe` |
| Straight pipe of nominal size, one wall (under construction) | `Pipe_Wall.StandardPipe` |
| Base for a shape of your own | `PartialPipeWithWall` of either package |

The flow path itself has the same parameters as without a wall: see [shape of a pipe](../StraightPipe.html).

## Equations

The inner radius of the wall follows from the wetted perimeters $P_j$ and the lengths $\Delta l_j$ of the volumes:

$$r_{inner} = \frac{\sum_j P_j\, \Delta l_j}{2 \pi \sum_j \Delta l_j}$$

For a round bore of constant size this is the radius of the bore. The first wall reaches from there to $r_{inner}$ + `th_wall`, the second from there on by `th_wall_2`. With thicknesses that differ from volume to volume, the second wall begins where the first one ends in each volume. Each wall has `nR` (or `nR_2`) nodes along the radius and one along the pipe for each volume of the fluid. Pipes of nominal size take $r_{inner}$ and the thickness from the standard.

## Assumptions and limits

- **One inner radius** over the whole length, also where the bore changes. The heat flow between fluid and wall uses the area of transfer surface 1 in each volume.
- **Slot or duct:** the wall is round, with the inner surface of the real wall. Its outer surface is larger than that of a flat wall of the same thickness. The difference is small as long as the wall is thin against the radius.
- **Annulus:** the wetted perimeter counts both walls. The radius that follows belongs to neither of them.

## Use

{{figure pipe-wall-radius | The walls that belong to three flow paths. Dashed lines bound the radial nodes, evenly spaced here.}}

- **Outer wall of an annulus** with the radii $r_i$ and $r_o$: set `crossArea` to $\pi (r_o^2 - r_i^2)$, `perimeter` to $2 \pi (r_o + r_i)$, `r_inner` to $r_o$, and `surfaceArea` to the inner surface of that wall, $2 \pi r_o L$.
- **Thickness:** set `th_wall`; the default is 10 mm. The second wall takes the value of `th_wall` too, unless `th_wall_2` or `dr_2` is set, also where `dr` gives the thickness of the first. The general shapes take `ths_wall` and `ths_wall_2`, one value for each volume.
- **Heat to the outside:** set `use_HeatTransferOuter = true` in the pipe model and connect its `heatPorts`. Without it the outer face is insulated.
- **Number of nodes:** `nR` is 1 by default. A single node is right for a thin wall that conducts well. The page of the [pipe with walls](../../../../../Pipes/GenericPipe_withWall.html) shows when more are needed.
- **Nodes of unequal thickness:** give their thicknesses from the inside out in `dr`. In `StraightPipe` the wall is then as thick as their sum. In `StandardPipe` their sum must be the thickness of the pipe size. In `GenericPipe` give `drs` **and** `ths_wall`, because the one does not follow from the other.

## Example

A steel pipe of 10 m with 50 mm bore and 3 mm wall carries water at 90 °C. It has 40 mm of fiberglass around it, whose outer face is at 20 °C.

{{code pipe-wall-geometry.mo}}

After the wall has warmed up, the pipe loses 183 W. The calculation by hand, with the resistances of the two walls in series and the conductivity of the fiberglass at its mean temperature, gives 182 W.
