---
title: Vapor flow to and from a liquid surface
class: TRANSFORM.Fluid.FittingsAndResistances.GasKineticTheory
kind: correlation
summary: These models calculate the mass flow of vapor between a vapor space and a liquid surface, for condensation and evaporation. One uses the pressure difference and the kinetic theory of gases, the other a coefficient and the temperature difference.
limit: "The first model needs the saturation pressure of the liquid at the port on the liquid side. It does not calculate that pressure. The pressure of the liquid itself gives a wrong flow without a message."
scope:
  code: Steam in both directions, and a flow by coefficient
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate a formula. Nothing is divided in space or time.
none:
  validation: No measured condensation or evaporation has been compared yet. The fraction and the coefficient are inputs, so the result is as good as the values you choose.
checks:
- kind: code
  what: "Steam flow through 0.3 m² with a fraction of 0.04, from 0.3 bar in one direction to 0.3 bar in the other (`GasKineticTheory`)"
  reference: Formula by hand, with steam temperatures of IAPWS-IF97
  test: TRANSFORMTest.Fluid.FittingsAndResistances.VaporFlux_MinorLoss
  vars: ["unitTests.x[1]"]
  page: fitting-losses
- kind: code
  what: "Mass flow for a temperature difference from 40 to -40 K (`MassTranportCoefficient`)"
  reference: Coefficient times area times temperature difference, by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.MassTransportCoefficient_Directions
  vars: ["unitTests.x[1]"]
  page: fitting-losses
- kind: code
  what: "The same: enthalpy flow rate"
  reference: Mass flow times the specific enthalpy of the side the fluid comes from, by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.MassTransportCoefficient_Directions
  vars: ["unitTests.x[2]"]
  page: fitting-losses
not_covered: |
  - Measurements of condensation or evaporation, and which fraction or coefficient suits a surface.
  - A surface between vapor and liquid: the tests have steam on both sides, or liquid water on both sides.
  - Mixtures, such as steam with air.
---
## Choosing

| Case | Class |
| --- | --- |
| Flow from the difference between the vapor pressure and the saturation pressure of the liquid | `GasKineticTheory` |
| Flow from the temperature difference and a coefficient of your own | `MassTranportCoefficient` |

Volumes with two regions, such as the pressurizer, have their own models for this exchange. Use these classes to join two separate components.

## Equations

**Kinetic theory of gases.** Molecules of a vapor at pressure $p$ and temperature $T$ strike a surface at a known rate. A fraction $f$ of them passes. The net flow is the difference between the two sides:

$$\dot m = f\, S\, \sqrt{\frac{M}{2 \pi R\, T}}\; (p_a - p_b)$$

$S$ is the surface (`surfaceArea`), $M$ the molar mass of the fluid, $R$ the gas constant, and $p_a$ and $p_b$ the pressures at the two ports. $T$ is the temperature of the fluid that passes, at the pressure of `port_a`.

**Coefficient.** With `alphaM0`, the mass flow for each square meter and kelvin,

$$\dot m = \alpha_{M0}\, S\, (T_a - T_b)$$

$T_a$ and $T_b$ are the temperatures of the fluid that waits at the two ports. A positive flow goes from `port_a` to `port_b` in both models.

## Assumptions and limits

- **Saturation pressure.** `GasKineticTheory` compares two port pressures. For a surface at the temperature $T_l$, the pressure on the liquid side must be $p_{sat}(T_l)$. The class does not check it.
- **Evaporation carries the enthalpy of the liquid side.** The fluid passes with the enthalpy that the component at its origin gives. If that is the enthalpy of the liquid, liquid arrives on the vapor side, and the heat of evaporation is missing there. Water of 95 °C that evaporates into steam arrives with 398 kJ/kg instead of about 2670 kJ/kg. Condensation is not affected: the vapor arrives with its own enthalpy.
- **The flow is large.** At 100 °C and with $f = 1$, a difference of 1 kPa gives about 1 kg/(m²·s). Its condensation releases about 2.2 MW/m². The models do not check whether so much heat can leave the surface.
- **One pure fluid.** $M$ is the molar mass of the first substance of the medium, and the pressures are total pressures. For a mixture such as steam with air the result is wrong, without a message.
- **Coefficient.** `MassTranportCoefficient` does not know the saturation temperature, and the pressures do not drive it. A flow goes on whatever they are.

## Use

- **Fraction** `f`. It lies between 0 and 1. The default 1 is the upper limit in theory, and the model does not check the range. Take a value from a source for your fluid and surface. The value 0.04 in the example is only an illustration.
- **Coefficient** `alphaM0`. The default 0 gives no flow.
- **Ports.** Connect the vapor to `port_a`. Condensation is then positive.
- **Pressure of the liquid side** in `GasKineticTheory`. Use a boundary at the saturation pressure, as in the example. `Medium.saturationPressure(T)` of a two-phase medium gives it. The example is for condensation only: its boundary has the enthalpy of the liquid.
- **Small steps of the solver.** With a small vapor volume, a large `f` and a large surface, the pressure follows the saturation pressure within a fraction of a second. If a run is slow, check whether you need this detail.

## Example

Steam at 1.02 bar and 112 °C stands over 0.5 m² of water at 95 °C, whose saturation pressure is 0.846 bar. The fraction is 0.04.

{{code vapor-surface-exchange.mo}}

The steam condenses with 0.329 kg/s.
