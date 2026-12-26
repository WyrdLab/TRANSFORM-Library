---
title: Resistances from given data
class: TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance
kind: component
summary: These models give a pressure drop without any geometry. You enter a resistance, one known operating point, or the pressure drop itself. Use them for parts whose shape does not matter for your question.
limit: "They repeat the data you enter. Away from the point where the data hold, the result is as good as the law you choose: proportional to the flow, to its square, or constant."
scope:
  code: The linear and the quadratic law, both directions of flow
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate a formula. Nothing is divided in space or time.
none:
  validation: No measurement has been compared. The pressure drop follows from data that you give.
checks:
- kind: code
  what: "Flow through a given resistance, for a pressure difference from 30 kPa to -30 kPa (`SpecifiedResistance`)"
  reference: Pressure difference over resistance, by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[2]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop for a flow that rises from zero to half the rated flow, and its rate of change (`NominalLoss`)"
  reference: Square law and the cubic that replaces it near zero, solved outside Modelica
  test: TRANSFORMTest.Fluid.FittingsAndResistances.NominalLoss_FromRest
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: nominal-loss
- kind: code
  what: "Pressure drop for a given flow and flow for a given pressure difference, both through zero, water lighter than at the nominal point (`NominalLoss` with `from_dp = false`)"
  reference: Square law, evaluated in the test
  test: TRANSFORMTest.Fluid.FittingsAndResistances.NominalLoss_Reversal
  result: "Below 10<sup>−9</sup> of the nominal value. The limit of the test is 10<sup>−6</sup>."
  page: nominal-loss
- kind: code
  what: "Pressure loss from a coefficient of 2.5, a density of 900 kg/m³ and a velocity from 3 to -3 m/s (`MinorLossEstimate`)"
  reference: Formula by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.VaporFlux_MinorLoss
  vars: ["unitTests.x[2]"]
  page: fitting-losses
- kind: code
  what: "Flow of water of 440 K for a pressure difference from 5 bar to -5 bar, with the density of the water that arrives (`NominalLoss`)"
  reference: "Square law with the density of IAPWS-IF97, by hand"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.StaticHead_Reversal
  vars: ["unitTests.x[4]"]
  page: fitting-losses
- kind: code
  what: "Flow through a resistance in series with a height of 5 m, water of 300 K below water of 350 K, through zero and back (`NominalLoss` and `SpecifiedResistance`)"
  reference: "Weight of the arriving water and the law of each resistance, by hand"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.StaticHead_ZeroFlow
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: kg/s
  page: fitting-losses
not_covered: |
  - `PressureLoss` has no check of its own.
  - `NominalLoss` in two-phase flow, and with gas and a large pressure drop.
---
## Choosing

| What you know | Class | Pressure drop |
| --- | --- | --- |
| One operating point of a part with turbulent flow, such as a heat exchanger, a filter housing or a valve from a data sheet | `NominalLoss` | Grows with the square of the flow |
| A resistance, or a part with laminar flow, such as a porous bed | `SpecifiedResistance` | Proportional to the flow |
| The pressure drop itself | `PressureLoss` | Does not depend on the flow |
| Loss coefficient, density and velocity, for a calculation beside the model | `MinorLossEstimate` | A result only. The class has no ports. |

If you know the shape of the part, use a class that calculates the loss from it, such as an [orifice](Orifice.html) or a [bend](Elbow.html).

## Equations

$\Delta p$ is the pressure at `port_a` minus that at `port_b`, and $\dot m$ the mass flow from `port_a` to `port_b`.

| Class | Equation |
| --- | --- |
| `SpecifiedResistance` | $\Delta p = R\, \dot m$ |
| `NominalLoss` | $\Delta p = \Delta p_{nom}\, \frac{\dot m\, \lvert\dot m\rvert}{\dot m_{nom}^2}\, \frac{\rho_{nom}}{\rho}$ |
| `PressureLoss` | $\Delta p = \Delta p_0$ |
| `MinorLossEstimate` | $\Delta p = K \rho v^2/2$ |

- $R$ is the resistance `R` in Pa·s/kg.
- $\Delta p_{nom}$ and $\dot m_{nom}$ are the known operating point, `dp_nominal` and `m_flow_nominal`.
- $\rho$ is the density of the fluid that flows in, and $\rho_{nom}$ that at the known point, `d_nominal`. It follows from `p_nominal` and `T_nominal`.
- $\Delta p_0$ is the given drop `dp0`.
- $K$, $\rho$ and $v$ of `MinorLossEstimate` are the loss coefficient, the density and the velocity that you enter. The result has the same sign in both directions.

{{figure loss-laws | The three laws, set to the same rated point. Move the flow away from 1 to see how far they part. The figure uses the equations of the classes.}}

## Assumptions and limits

- **Gas.** One density is used for the whole part. The laws do not hold for a gas whose pressure drop is a large part of its pressure.
- **No volume, no heat, no height.** The fluid passes with the same enthalpy.

## Use

- **Nominal state of** `NominalLoss`. The defaults are 1 bar and 25 °C. For any other fluid state, set `p_nominal` and `T_nominal` to the state in which the operating point was measured. With the defaults and steam of 300 °C at 10 bar, the nominal density is that of cold water. At the nominal pressure drop the flow is then 21 times too small. While you use the defaults, a warning at the start says when the density at `port_a` is more than 5 times larger or smaller than the nominal one.
- **Resistance from one point.** For `SpecifiedResistance`, `R` is the pressure drop over the mass flow at that point. In turbulent flow, half the flow then has twice the real pressure drop.
- **Changes during a run.** `R` and `dp0` can be expressions. A large `R` throttles the flow but does not stop it; use a valve for that. `R = 0` joins the two pressures.
- **`PressureLoss` does not set the flow.** Another component of the same path must. Two given pressures with only a `PressureLoss` between them do not determine a flow. The drop also stays when the flow stops or turns around. It then drives the flow, so use the class only where the flow keeps its direction.

## Example

Water flows from 1.2 bar to 1.0 bar through three parts. A valve with a spring takes 5 kPa at any flow, a cooler loses 10 kPa at 2 kg/s, and a filter has a resistance of 5000 Pa·s/kg.

{{code simple-resistances.mo}}

The flow is 1.646 kg/s. The cooler takes 6771 Pa and the filter 8229 Pa.

## Implementation

- **`NominalLoss` near zero flow.** With `from_dp = true`, the default, the flow follows from the pressure drop. Below 10 % of the nominal flow, with the default `deltax` = 0.01, a cubic replaces the root, so that its slope stays finite. At 5 % of the nominal flow and the nominal density, the pressure drop is 0.41 % of the nominal one instead of 0.25 %.
- **`from_dp = false`** has the exact square law. Choose it where small flows matter and the flow is given. Its slope is zero at rest, so a solver that has to find the flow from the pressures can fail there.
