---
title: Boundaries for trace substances
class: TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Mass.Concentration
kind: component
summary: These components set the concentration or the molar flow of trace substances at a mole port, and join mole ports in another number or order.
limit: The ports carry no names. The first substance here meets the first one in the connected component, whatever it is.
scope:
  code: Several ports, two substances, parallel parts, order
not_applicable:
  calculation: Each component is a balance. Nothing is divided in space or time.
  validation: The values are given by the user. There is nothing to measure.
checks:
- kind: code
  what: "Concentration of each of two substances at a source with three ports, `MassFlow_multi`, `ParallelFlow` and `CounterFlow` in reversed order"
  reference: Resistance of each path, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.BoundaryConditions.ParallelCounter_HeatAndMass
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: parallel-components
- kind: code
  what: "In the same model, molar flow of one part into the sink, `Concentration_multi` with input signals"
  reference: Balance, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.BoundaryConditions.ParallelCounter_HeatAndMass
  vars: ["unitTests.x[3]"]
  page: parallel-components
- kind: code
  what: "Values given as parameters, order kept: sum of two concentrations and a molar flow, with different weights"
  reference: The given values
  test: TRANSFORMTest.HeatAndMassTransfer.BoundaryConditions.ParallelCounter_HeatAndMass
  vars: ["unitTests.x[4]"]
  page: parallel-components
- kind: code
  what: "Concentration of two substances in four parallel volumes fed by `MassFlow`"
  reference: Mole balance, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.LumpedWall_GivenProperties
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  page: lumped-solids
- kind: code
  what: "Concentration behind a resistance that ends at a closed port, `AdiabaticMass_multi` and `Concentration`"
  reference: Concentration of the other side
  test: TRANSFORMTest.HeatAndMassTransfer.Resistances.Convection_GivenCoefficients
  vars: ["unitTests.x[3]"]
  page: given-coefficients
not_covered: |
  - `MassFlow` with an input signal, and `AdiabaticMass` with one port.
---
## Choosing

| Case | Class |
| --- | --- |
| Fixed concentration, constant or from a signal | `Concentration`, `Concentration_multi` |
| Given molar flow, constant or from a signal | `MassFlow`, `MassFlow_multi` |
| Closed surface | `AdiabaticMass`, `AdiabaticMass_multi` |
| A row of ports to another row, in the same or the reversed order | `CounterFlow` |
| One modeled part out of $N$ equal ones | `ParallelFlow` |

The classes with `_multi` have `nPorts` ports, each with its own values. The components for heat work in the same way; the page of the [heat boundaries](../Heat/Temperature.html) shows the reversed order in a figure.

## Equations

For each substance, $C$ is the concentration in mol/m³ and $J$ the molar flow into the component at a port, in mol/s:

| Class | Equations |
| --- | --- |
| `Concentration` | $C = C_{set}$ |
| `MassFlow` | $J = -J_{set}$ |
| `AdiabaticMass` | $J = 0$ |
| `ParallelFlow` | $J_1 + N\, J_n = 0$, $C_1 = C_n$ |

`CounterFlow` joins `port_a[i]` to `port_b[i]`, or to `port_b[n+1-i]` when `counterCurrent = true`. The order of the substances stays.

## Assumptions and limits

- **Unit.** Despite the name, `MassFlow` takes mol/s, not kg/s. Divide a mass flow by the molar mass.
- **Sign.** A positive `n_flow` or `n_flow_ext` flows **into the connected component**. In the result, `port.n_flow` of the boundary then is negative.
- **No limit on the amount.** `MassFlow` with a negative value takes a substance out even when none is left; the concentration of a volume then goes below zero and the run goes on.
- **Which material the concentration belongs to.** A concentration of a gas at the port of a solid is taken as that in the solid. Place a [SolubilityInterface](../../Resistances/Mass/Plane.html) between them.
- **Trace substances only.** For the fluid itself use the boundaries of `TRANSFORM.Fluid`.

## Use

- **`nC`** has to be the number of substances of the connected component. The default is 1. In `CounterFlow` set both `n`, the number of ports, and `nC`; the defaults are 1 and 2.
- With `use_port = true` the values come from `C_ext` or `n_flow_ext`, one for each substance, and the parameter is ignored.
- In the classes with `_multi` the row of the values is the port and the column the substance: `C = {{1,2},{3,4}}` gives port 1 the concentrations 1 and 2.
- A perfect sink, such as a vacuum or a fast purge gas, is `Concentration` with its default of 0.
- **`Concentration` directly at a volume:** with a fixed start concentration of the volume the run does not start. Put a resistance between them.
- **`ParallelFlow`:** `port_1` has the flow of all parts and `port_n` that of one. Components with their own `nParallel` carry the flow of all at their ports: connect them to each other directly, and to a part that stands for one through `ParallelFlow`.

## Example

A layer of 1 liter takes up two substances from a source and loses them through a film to a purge gas. The gas already holds some of the second substance. The concentration of the gas and the coefficient are given on the side of the layer, so no `SolubilityInterface` is needed. Copy the model into a new file and run it.

{{code mass-boundaries.mo}}

After 100 s the layer holds 1.264·10⁻⁴ and 0.2594 mol/m³. By hand: the first substance has a time constant of 0.001/(10⁻⁴ · 0.1) = 100 s and ends at 2·10⁻⁴ mol/m³, the second has 50 s and ends at 0.3 mol/m³. This gives 2·10⁻⁴ · (1 − 1/e) and 0.3 · (1 − 1/e²).
