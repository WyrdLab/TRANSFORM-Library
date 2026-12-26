---
title: Spacer grid of a rod bundle
class: TRANSFORM.Fluid.FittingsAndResistances.SpacerGrid
kind: correlation
summary: These classes calculate the pressure loss of one spacer grid in a bundle of rods with flow along the rods. The loss follows from the share of the flow area that the grid blocks and from the Reynolds number.
limit: The loss coefficient follows a fit to a chart and knows the grid only by its blockage. Mixing vanes, springs and the shape of the edges are not entered.
scope:
  code: Blockages of 0.2, 0.3 and 0.45 at Reynolds numbers of 10 000 to 100 000
  validation: No measurement compared yet
not_applicable:
  calculation: The model evaluates a formula. Nothing is divided in space or time.
none:
  validation: No measured loss of a grid has been compared yet beyond the measurements behind the chart. Grids of the same blockage can differ, so use the coefficient of your grid if you have one.
checks:
- kind: code
  what: "Loss coefficient at blockages of 0.2, 0.3 and 0.45, Reynolds numbers of 10 000 and 100 000. The last one starts at the limit of 2."
  reference: Published fit, by hand [Schikorr2010]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SpacerGrid_Blockage
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of water through the grid with a blockage of 0.45, same Reynolds numbers"
  reference: "$K\\,\\dot m^2/(2\\rho A^2)$ by hand"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SpacerGrid_Blockage
  vars: ["unitTests.x[4]"]
  page: fitting-losses
not_covered: |
  - Measurements of a grid.
  - The agreement of the fit with the chart of the source.
  - Reynolds numbers below 10 000 and above 100 000, and reversed flow.
references:
- {key: Rehme1973, text: "K. Rehme. *Pressure Drop Correlations for Fuel Element Spacers.* Nuclear Technology 17, 15-23, 1973."}
- {key: Schikorr2010, text: "M. Schikorr, E. Bubelis, L. Mansani, K. Litfin. *Proposal for pressure drop prediction for a fuel bundle with grid spacers using Rehme pressure drop correlations.* Nuclear Engineering and Design 240, 1830-1842, 2010."}
---
## Choosing

| Case | Class |
| --- | --- |
| A grid as a component with two fluid ports | `SpacerGrid` |
| The loss coefficient alone, for a pipe model of the bundle | `K_spacerGrid_Rehme` |

## Equations

The loss coefficient grows with the square of the blockage $\varepsilon$ (`epsilon`), the area of the grid seen along the flow over the free flow area $A$ of the bundle [Rehme1973]:

$$K = \min\left(C_v\, \varepsilon^2,\; 2\right)$$

The drag coefficient $C_v$ is the fit of [Schikorr2010] to the chart of [Rehme1973]:

$$C_v = 3.5 + \frac{73.14}{Re^{0.264}} + \frac{2.79 \cdot 10^{10}}{Re^{2.79}}, \qquad Re = \frac{|\dot m|\, D_h}{A\, \mu}$$

$D_h$ is the hydraulic diameter of the bundle (`dimension`), $\mu$ the viscosity and $\dot m$ the mass flow. The pressure drop from `port_a` to `port_b` is, with the density $\rho$,

$$\Delta p = K\, \frac{\dot m\, |\dot m|}{2\, \rho\, A^2}$$

$A$ is the flow area **between** the grids (`crossArea`), so $K$ refers to the velocity there.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Blockage $\varepsilon$ | About 0.15 to 0.5 | The formula goes on, without a warning. At 0 it divides by zero. |
| Loss coefficient | Up to 2 | Stays at 2, without a message. $C_v$ is then $2/\varepsilon^2$. |

- **Where the limit of 2 acts.** Below a Reynolds number of about 1900 for a blockage of 0.25, of 2500 for 0.3 and of 11 000 for 0.45. In slower flow the coefficient stays at 2, and the pressure drop falls with the square of the flow.
- **Friction of the rods is not included.** Neither is the friction on the part of the rods inside the grid.
- **One grid.** The effect of a second grid or of the end of the bundle close by is not calculated.

{{figure grid-loss | Loss coefficient of a grid. The figure uses the equations of the function.}}

## Use

- **Blockage.** Take the area of the grid seen along the flow, with straps and springs, and divide it by the free area **without** the grid. The default 0.3 is only an example, as are the defaults of `crossArea` and `dimension`: set all three.
- **Several grids.** Use one component for each grid, with the bundle as pipes between them.
- **In a pipe model of the bundle.** In the flow model of the [pipe](../Pipes/GenericPipe_MultiTransferSurface.html), set the inputs `Ks_ab` and `Ks_ba` to `K_spacerGrid_Rehme(epsilon, Re)` in the segments where the grids are, and to 0 in the others. With a fixed `Re` the coefficient holds at that flow only. If the flow changes much, use `SpacerGrid`.
- **A measured coefficient.** If you know the coefficient of your grid, enter it in the pipe model instead.

## Example

Water at 300 °C and 155 bar flows at 85 kg/s through a bundle of 17 x 17 rods of 9.5 mm with a pitch of 12.6 mm. The grid blocks a quarter of the free area.

{{code spacer-grid.mo}}

At a Reynolds number of 445 000 the coefficient is 0.366, and one grid loses 2823 Pa.

## Implementation

- **At rest.** The Reynolds number is taken as at least 1, so the coefficient has a value at zero flow.
- **Properties.** Density and viscosity are those of the fluid at the port with the higher pressure. Within `dp_smooth` around equal pressures the fluid states of the two sides are blended.
- **Reversal.** The sign of the loss changes without an event at zero flow.
