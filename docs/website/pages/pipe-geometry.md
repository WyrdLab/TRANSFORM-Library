---
title: Shape of a pipe, annulus or duct
class: TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe
kind: component
summary: These parameter sets give a pipe model its shape, cross section, length, wall area and rise. There is one for a straight pipe, one each for an annulus, a duct and a pipe of nominal size, and three for flow paths that change along their length.
limit: The pipe models take a section that is not round as a round one with the same hydraulic diameter. Laminar friction between two parallel plates is then a third too low.
scope:
  code: Areas, diameters, volumes and heights of five of the seven shapes
  validation: Does not apply, the shape is given
not_applicable:
  calculation: The shapes are formulas. Nothing is divided in space or time.
none:
  validation: A shape has no measurement of its own. The pages of the friction and heat transfer models show how well those that use the shape meet measurements.
checks:
- kind: code
  what: "Annulus whose volumes differ: fluid volume, hydraulic diameter, wall area"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_FlowPaths
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: flow-path-shapes
- kind: code
  what: "Straight annulus: hydraulic diameter and wall area"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_PipesAndRings
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: flow-path-shapes
- kind: code
  what: "Ducts with a solid core: hydraulic diameter, and two sums in which volume, wall area, flow area and height are added up"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_FlowPaths
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: flow-path-shapes
- kind: code
  what: "Pipe of nominal size, NPS 4 schedule 40: fluid volume, wall area and height"
  reference: Hand calculation from the diameters of the standard [ASMEB36]
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_PipesAndRings
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: flow-path-shapes
- kind: code
  what: "Inner diameter of NPS 8 schedule 30, and its sum with that of NPS 12 schedule 40"
  reference: Diameters of the standard [ASMEB36]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeSections_Factors
  vars: ["unitTests.x[6]"]
  page: fitting-losses
not_covered: |
  - `StraightPipe` and `GenericPipe` by themselves. They are part of the tests of the pipe models.
  - The other pipe sizes. NPS 2 schedule 80 is on the page of pipes with walls.
  - The errors that follow from the use of a hydraulic diameter for a section that is not round.
references:
- {key: ASMEB36, text: "ASME B36.10M, *Welded and Seamless Wrought Steel Pipe*, and ASME B36.19M, *Stainless Steel Pipe*."}
- {key: Idelchik2007, text: "I. E. Idelchik, A. S. Ginevskii. *Handbook of Hydraulic Resistance.* Begell House, 2007. Diagram 2.6."}
---
## Choosing

| Flow path | Class |
| --- | --- |
| Straight, round or any other section | `StraightPipe`, the default of the pipe models |
| Straight, between two round walls | `StraightAnnulus` |
| Straight rectangle, with or without a solid core | `StraightDuct` |
| Straight pipe of nominal size, NPS 1/8 to 12 (under construction) | `StandardPipe` |
| Section, slope or length of the volumes changes along the path | `GenericPipe`, `GenericAnnulus`, `GenericDuct` |

## Equations

All shapes give, for each of the `nV` volumes, a flow area $A$, a wetted perimeter $P$, a length $\Delta l$ and a rise $\Delta z$. From these follow the hydraulic diameter $D_h$, the fluid volume $V$ and the area $S$ of the wetted wall:

$$D_h = \frac{4 A}{P}, \qquad V = A\, \Delta l, \qquad S = P\, \Delta l$$

| Shape | Flow area | Perimeter |
| --- | --- | --- |
| Annulus | $\pi (r_o^2 - r_i^2)$ | $2 \pi (r_o + r_i)$ |
| Duct with a core | $w_o h_o - w_i h_i$ | $2 (w_o + h_o + w_i + h_i)$ |

Here $r$ is a radius, $w$ a width and $h$ a height, with $o$ for the outer and $i$ for the inner wall. In a straight shape with the length $L$ (`length`) and the angle $\alpha$ (`angle`) from the horizontal, $\Delta l = L / nV$ and $\Delta z = L \sin\alpha / nV$.

## Assumptions and limits

- **A section that is not round** has its own flow area and velocity, but friction and heat transfer are calculated with the equations of a round pipe of the diameter $D_h$. In laminar flow the factor on the friction of the round pipe is 0.89 for a square and 1.5 between parallel plates [Idelchik2007]; the pipe models use 1. In turbulent flow the factor of a rectangle lies between 1 and 1.1.
- **The section is constant within a volume.** With `GenericPipe` it changes in steps from volume to volume. The page of the [pipe](../../../../Pipes/GenericPipe_MultiTransferSurface.html) says what this does to the pressure.
- A hydraulic diameter that is not positive stops the run. So does a volume that rises or falls by more than its length.
- **`StandardPipe` may change without notice** while it is under construction.

## Use

{{figure pipe-sections | The sizes of the straight shapes, with the names of the parameters. All of them have the side view on the right.}}

- **One pipe:** all values are those of one pipe. The number of equal pipes in parallel is `nParallel` of the pipe model.
- **Whole length:** `length`, `surfaceArea` and `dheight` of a straight shape are those of the whole pipe. Each volume gets an equal share.
- **Round pipe:** give `dimension` alone.
- **Another section:** give `crossArea` with `perimeter`, or `crossArea` with `dimension`. With `dimension` and `perimeter` alone the flow area is that of a circle. A warning says so when the two differ from a circle by more than 1 %.
- **Volumes that differ:** the general shapes take one value for each volume: `dlengths`, `crossAreas`, `perimeters` or `dimensions`, and `surfaceAreas[i,j]` for volume `i` and surface `j`. The length is 1 m **for each volume** by default.
- **Heated part of the wall:** `surfaceArea` is by default the whole wetted wall. In an annulus that is both walls, in a duct all walls. Give the area that transfers heat if it is less. The perimeter stays: friction acts on the whole wall.
- **Several heated surfaces:** set `nSurfaces` in the shape, and one area for each in `surfaceArea`. Only the first has an area by default. With a heat transfer coefficient no heat passes through a surface without area, and the pipe gives a warning.
- **Rise:** a positive `angle` means that `port_b` lies higher than `port_a`. A given `dheight` replaces the rise from length and angle, for example for a coil.
- **Nominal size:** in `StandardPipe` choose `NPS` by its metric name, such as `NPS_100` for NPS 4. `schedule` is the **position** in the list of that size, not the schedule number: position 4 is schedule 40 for NPS 4, but schedule 30 for NPS 8. The default, 1, is the thinnest wall. It is a parameter of the size: `redeclare model NPS = TRANSFORM.Fluid.ClosureRelations.Geometry.NPS.NPS_100(schedule=4)`.
- `roughness` is 0.025 mm by default.

## Example

A flat channel of 40 by 10 mm rises over 4 m at 30°. A hot plate at 80 °C forms one of its broad sides. Water enters with 0.5 kg/s at 20 °C.

{{code pipe-geometry.mo}}

The hydraulic diameter is 16 mm and the channel holds 1.6 L. The water leaves at 311.92 K (38.8 °C). The pressure at the inlet is 25.2 kPa above that at the outlet, of which 19.5 kPa is the weight of the water over 2 m.
