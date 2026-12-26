---
title: Geometry of a coolant channel between fuel rods
class: TRANSFORM.Nuclear.ClosureRelations.Geometry.Models.CoreSubchannels.Assembly
kind: component
summary: These parameter sets give a core channel its flow area, wetted perimeter and heated surface, and the dimensions of the fuel rods in it. There is one for a whole bundle in a duct, one for a single channel of a square lattice and one for values of your own.
limit: A channel has one average flow. In `Assembly` the flow between the rods mixes with the flow along the wall, and the hottest rod is not calculated.
scope:
  code: Areas, perimeters and heated surfaces of ducts and lattice channels
  validation: Does not apply, the shape is given
not_applicable:
  calculation: The shapes are formulas. Nothing is divided in space or time.
  validation: A shape has no measurement of its own. The pages of the friction and heat transfer models show how well those that use the shape meet measurements.
checks:
- kind: code
  what: "Square duct with 60 fuel rods and 4 others, duct of 110 to 130 mm: flow area, wetted perimeter, hydraulic diameter, heated surface"
  reference: Hand calculation
  test: TRANSFORMTest.Nuclear.Assembly_PowerProfile
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: reactor-kinetics
- kind: code
  what: "Hexagonal duct of 75 mm, 61 fuel rods with a wire of 1.1 mm and 6.5 others without, rods of 6 to 7 mm in diameter: flow area, wetted perimeter, heated surface"
  reference: Hand calculation
  test: TRANSFORMTest.Nuclear.Assembly_PowerProfile
  vars: ["unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]"]
  page: reactor-kinetics
- kind: code
  what: "Channel at the center, edge and corner of a square lattice, pitch 12 to 15 mm: flow area and hydraulic diameter, and the heated surface at edge and corner"
  reference: Hand calculation
  test: TRANSFORMTest.Nuclear.CoreSubchannels.SquareLattice_Channels
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  page: reactor-kinetics
not_covered: |
  - `Generic` by itself. It is part of the tests of the [core channel](../../../../CoreSubchannels/Regions_3.html).
  - The errors that follow from the use of a hydraulic diameter for the space between rods.
---
## Choosing

| Channel | Class |
| --- | --- |
| All rods in a square or hexagonal duct as one channel | `Assembly` |
| One channel between rods in a square lattice, for example of a water reactor | `SquareSubChannel` |
| Any other shape, such as a triangular lattice without a duct | `Generic`, with your own flow area and perimeter |

Choose the class as `Geometry` of a [core channel](../../../../CoreSubchannels/Regions_3.html).

## Equations

From the flow area $A$ and the wetted perimeter $P$ follows the hydraulic diameter $D_h$ (`dimension`). $r$ is the outer radius of the rods, the last value of `rs_outer`, $L$ the length and $n$ the number of heated rods of the channel (`nPins`). $S$ (`surfaceArea`) is the heated surface:

$$D_h = \frac{4 A}{P}, \qquad S = 2 \pi r L\, n$$

`Assembly`, with the inner width $w$ of the duct from wall to wall, $m$ rods without heat (`nPins_nonFuel`) and a wire of the diameter $d$ around each heated rod:

| Duct | Flow area $A$ | Wetted perimeter $P$ |
| --- | --- | --- |
| Square | $w^2 - \pi r^2 (n + m) - \frac{\pi}{4} d^2 n$ | $4 w + 2 \pi r (n + m) + \pi d\, n$ |
| Hexagonal | $\frac{\sqrt 3}{2} w^2 - \pi r^2 (n + m) - \frac{\pi}{4} d^2 n$ | $2 \sqrt 3\, w + 2 \pi r (n + m) + \pi d\, n$ |

`SquareSubChannel`, with the pitch $p$ and the distance $g$ from the center of the outer rods to the wall (`gap_PW`):

| Channel | Flow area $A$ | Wetted perimeter $P$ | $n$ |
| --- | --- | --- | --- |
| Center | $p^2 - \pi r^2$ | $2 \pi r$ | 1 |
| Edge | $p\, g - \pi r^2/2$ | $p + \pi r$ | 1/2 |
| Corner | $g^2 - \pi r^2/4$ | $2 g + \pi r/2$ | 1/4 |

{{figure lattice-channels | Corner of a box with rods in a square lattice. The shaded area is one channel, the solid line the wall.}}

## Assumptions and limits

- **Impossible shapes.** Rods that leave no flow area stop the run with a message. In `SquareSubChannel`, so do rods that overlap or reach into the wall. `Assembly` does not know the places of the rods: check yourself that they fit into the duct.
- **One average flow.** `Assembly` mixes the flow between the rods with the flow along the wall. The peak of the temperature at a single rod is not calculated.
- **No mixing between channels.** The core channels do not exchange coolant.
- **Wire.** It is taken as straight along the rod. The longer way of its turns is left out.
- **Rods without heat** have the same radius as the fuel rods.

## Use

- **Numbers for one channel:** `nPins` and `nPins_nonFuel` count the rods of one duct. The number of ducts is `nParallel` of the core channel.
- **Lattice:** `nPins` of `SquareSubChannel` is fixed by `channelType`. For a core of rods without ducts, take `Center` and set `nParallel` to the number of heated rods. This leaves out the flow along the edge of the core and around rods without heat; `nPins_nonFuel` has no effect here.
- **`Generic`:** give `crossArea` with `perimeter`, or `crossArea` with `dimension`. With `dimension` and `perimeter` alone the flow area is that of a circle, and a warning says so when the two differ from a circle by more than 1 %. The perimeter contains all wetted walls, also those without heat.
- **Rod:** `rs_outer` holds the outer radius of each layer from the center out, for example of fuel, gap and cladding. `nRs` holds the number of nodes along the radius of each layer. More nodes in the fuel give a better average temperature, see [core channel](../../../../CoreSubchannels/Regions_3.html).
- **Along the channel:** `nV` volumes, at least 2, share `length` equally. `angle` is 0, a horizontal channel, by default.
- Keep `nSurfaces = 1`. The core channels heat only the first surface.
- The default sizes belong to no reactor. Set all of them.

## Example

A box holds 17 by 17 rods. The same box is calculated as one bundle and as the sum of its 256 center, 64 edge and 4 corner channels.

{{code subchannel-geometry.mo}}

Both flow areas are 0.025826 m². The bundle has a hydraulic diameter of 10.89 mm, a center channel 11.78 mm. By hand: 0.2152² m² less 289 times 70.88 mm² is 0.025826 m².
