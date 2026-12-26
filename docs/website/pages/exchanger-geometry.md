---
title: Shape of a heat exchanger
class: TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.HeatExchanger.StraightPipeHX
kind: component
summary: These parameter sets describe both sides of a heat exchanger and the wall between them. There are shapes for tubes in a shell, a tube in a tube, flat plates and printed circuits, and general ones for any other design.
limit: The flow on the shell side is taken along the tubes. For a shell with baffles choose friction and heat transfer models that know the baffles.
scope:
  code: Areas and diameters of the tube shapes, heat flow and laminar pressure loss of plates and printed circuits
  validation: Does not apply, the shape is given
not_applicable:
  calculation: The shapes are formulas. Nothing is divided in space or time.
none:
  validation: A shape has no measurement of its own. The page of the heat exchanger model says what has been compared with measurements there.
checks:
- kind: code
  what: "Shell side with a core and 40 tubes that become longer than the shell, `ShellSide_STHX`: flow area, and the sum of perimeter and tube area"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_FlowPaths
  vars: ["unitTests.x[7]", "unitTests.x[8]"]
  page: flow-path-shapes
- kind: code
  what: "Tube in a tube: hydraulic diameter and flow area of the ring, area of the inner tube"
  reference: Hand calculation
  test: TRANSFORMTest.Fluid.ClosureRelations.Geometry_PipesAndRings
  vars: ["unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: flow-path-shapes
- kind: code
  what: "Flat plates in three orders of the channels: heat flow of a heat exchanger with equal capacity flows"
  reference: Exact effectiveness of each arrangement
  test: TRANSFORMTest.HeatExchangers.PlateChannels_Layouts
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: plate-heat-exchanger-channels
- kind: code
  what: "Printed circuit in two orders of the channels: heat flow of a heat exchanger with equal capacity flows"
  reference: Exact effectiveness of each arrangement
  test: TRANSFORMTest.HeatExchangers.PrintedCircuit_Layouts
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: plate-heat-exchanger-channels
- kind: code
  what: "Laminar pressure loss in the channels of flat plates"
  reference: Hand calculation of the laminar friction
  test: TRANSFORMTest.HeatExchangers.PlateChannels_Layouts
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]"]
  page: plate-heat-exchanger-channels
- kind: code
  what: "Laminar pressure loss in the channels of a printed circuit"
  reference: Hand calculation of the laminar friction
  test: TRANSFORMTest.HeatExchangers.PrintedCircuit_Layouts
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: plate-heat-exchanger-channels
- kind: code
  what: "Printed circuit: heat flow through the metal between the channels, plates of 3.2 mm, pitch of 2.5 mm, 10 000 W/(m²·K)"
  reference: Conduction calculated in two dimensions, outside Modelica
  test: TRANSFORMTest.HeatExchangers.PrintedCircuit_Wall
  vars: ["unitTests.x[1]"]
  page: plate-heat-exchanger-channels
- kind: code
  what: "Ten tubes in two volumes, 1 m of 20 mm and 3 m of 28 mm (`GenericHX`): heat flow in counter flow and in parallel flow, and temperatures of first volumes"
  reference: Steady heat balances of the two pairs of volumes, calculated outside Modelica
  test: TRANSFORMTest.HeatExchangers.UnequalVolumes_Areas
  result: "Within 0.02 %"
  page: flow-path-shapes
not_covered: |
  - Printed circuits with channels that nearly touch, or with plates of different thickness on the two sides, against a calculation of the conduction.
  - Plates with chevrons or other patterns.
references: []
---
## Choosing

| Heat exchanger | Class |
| --- | --- |
| Tubes in a shell | `ShellAndTubeHX` |
| One tube inside another | `ConcentricTubeHX` |
| Stack of flat plates | `CompactPlateHX` |
| Plates with half-round channels (printed circuit) | `PrintedCircuitHX` |
| Another design, sections constant along the flow | `StraightPipeHX`, the default |
| Another design, volumes that differ | `GenericHX` |
| The shell side alone, for a single pipe model | `ShellSide_STHX` |

## Equations

$N$ tubes (`nTubes`) with the outer diameter $d_o$, in a shell with the inner diameter $D_s$ (`D_o_shell`), leave this flow area and wetted perimeter on the shell side:

$$A_{shell} = \frac{\pi}{4} D_s^2 - N \frac{\pi}{4} d_o^2\, \frac{L_{tube}}{L_{shell}}, \qquad P_{shell} = \pi D_s + N \pi d_o\, \frac{L_{tube}}{L_{shell}}$$

The ratio of the lengths is there for tubes that are longer than the shell. With a core of the diameter $D_i$ (`D_i_shell`) in the shell, $D_s^2 - D_i^2$ stands for $D_s^2$ and $D_s + D_i$ for $D_s$. The hydraulic diameter is $4 A/P$. The tube in a tube always has $N = 1$ and equal lengths.

A flat plate channel has the area width times height, and the perimeter $2 (\text{width} + \text{height})$. Only the broad faces next to a channel of the other fluid transfer heat. A printed circuit channel is a half circle of radius $r$:

$$A = \frac{\pi}{2} r^2, \qquad P = (\pi + 2)\, r$$

## Assumptions and limits

- **Flow along the tubes.** The shell side is one channel with the area above. Across the tubes the velocity is another one: see [shell with baffles](../../BaffledShell_Sizes.html).
- **One pass:** longer tubes add area and take space, but the two directions of flow in a U-tube are not told apart.
- **Units of plates:** the shape describes one unit, a group of neighboring channels. No heat passes through its outer faces. The number of units is `nParallel` of the heat exchanger.
- **Printed circuit:** the whole wall of a channel transfers heat, and the wall between the sides is a flat plate of average thickness. For channels of 1 mm radius at a pitch of 2.5 mm in stainless steel, the heat flow is 0.98 to 1.01 times that of a calculation in two dimensions with the order `Tube-Shell`, and 1.01 to 1.11 times with units of three channels. With channels that touch, it is up to 1.41 times. These numbers are for coefficients of 300 to 10 000 W/(m²·K), equal on both sides, and a conductivity of 16 W/(m·K). `CF_th_wall` corrects the thickness of the wall.
- **Heat stored in the plates:** the outer plates of a flat unit are left out, and one of the three plates of a printed circuit unit of three channels.
- Plates are flat. A pattern that enlarges the area is not included.

## Use

{{figure exchanger-sections | Sections across the flow. Red walls transfer heat between the sides.}}

- **Tube side and shell side** are names. Either fluid may be the hot one. In `StraightPipeHX` and `GenericHX` the tube values are those of **one** tube, the shell values those of the whole shell with the tubes in place.
- **Volumes that differ,** in `GenericHX`: number the shell volumes from `port_a_shell` on. In counter flow the first one lies next to the last tube volume. The default of `surfaceAreas_shell` follows this; give your own values in the same order.
- **Shell and tube:** give `D_o_shell`, `nTubes`, the inner diameter `dimension_tube`, the thickness `th_wall` and both lengths. `th_wall` is 1 mm by default.
- **Tube in a tube:** only the wall of the inner tube is part of the heat exchanger. The outer tube slows the flow but stores no heat.
- **Stack of plates:** the order `Tube-Shell` with `nPairs` pairs in one unit stands for a stack of $2\,nPairs$ channels. Heat passes through all $2\,nPairs - 1$ plates between them.
- **Set the width of the plates:** `width` is 0 by default.
- **Printed circuit:** set the pitches, the plate thicknesses `th_tube` and `th_shell`, and the radii `r_tube` and `r_shell`. By default a radius is half the plate thickness and the pitch twice the radius, so that neighboring channels touch.
- `nR` nodes divide the wall across its thickness.

## Example

Hot water flows through 40 steel tubes of 16 mm inner and 20 mm outer diameter, in a shell of 200 mm. Cold water flows along the tubes in the other direction. Both sides are 3 m long, with given heat transfer coefficients.

{{code exchanger-geometry.mo}}

The shell side has a flow area of 0.01885 m² and a hydraulic diameter of 24 mm. The hot water leaves at 335.51 K, the cold water at 310.79 K. By hand, the three thermal resistances in series give a conductance of 7.11 kW/K; for 20 mixed volumes on each side the outlet temperatures are 335.52 K and 310.78 K. A counterflow heat exchanger without this division would cool the hot water to 335.25 K.
