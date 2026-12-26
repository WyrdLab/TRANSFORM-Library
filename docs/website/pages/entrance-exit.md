---
title: Pipe entrance and pipe exit
class: TRANSFORM.Fluid.FittingsAndResistances.Entrance
kind: component
summary: These two models calculate the pressure loss where a pipe starts at a large vessel and where it ends in one. You give the loss coefficient and the diameter of the pipe.
limit: The same coefficient holds for both directions of flow. At reversed flow an entrance becomes an exit, which has a larger loss. The models do not change the coefficient by themselves.
scope:
  code: Loss at 1 kg/s of water in both directions
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate a formula. Nothing is divided in space or time.
none:
  validation: No measured loss has been compared yet. The coefficient is an input, so the result is as good as the value you choose for your geometry.
checks:
- kind: code
  what: "Pressure drop of an entrance with a coefficient of 1, water at 1 kg/s forward and backward through 50 mm"
  reference: "$\\pm K\\,\\dot m^2/(2\\rho A^2)$ by hand"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_MinorLoss
  vars: ["unitTests.x[4]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of an exit with a coefficient of 2, same flow and diameter"
  reference: "$\\pm K\\,\\dot m^2/(2\\rho A^2)$ by hand"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_MinorLoss
  vars: ["unitTests.x[3]"]
  page: fitting-losses
not_covered: |
  - The loss coefficients themselves: neither the default values nor the typical ones listed below.
  - A coefficient that depends on the direction of flow.
references:
- {key: Rennels2012, text: "D. C. Rennels, H. M. Hudson. *Pipe Flow: A Practical and Comprehensive Guide.* Wiley, 2012."}
- {key: Idelchik, text: "I. E. Idelchik. *Handbook of Hydraulic Resistance.* Begell House."}
---
## Choosing

| Case | Class |
| --- | --- |
| Fluid enters a pipe from a large vessel | `Entrance` |
| Fluid leaves a pipe into a large vessel | `Exit` |

If the vessel is not much wider than the pipe, use the [change of flow area](SharpEdgedAdaptor.html). It calculates the coefficient from both areas.

The two models have the same equations. They differ in the default coefficient and in the symbol.

## Equations

$$\Delta p = K\, \frac{\dot m\, |\dot m|}{2\, \rho\, A^2}, \qquad A = \frac{\pi}{4} D^2$$

$\Delta p$ is the pressure at `port_a` minus the pressure at `port_b`, $\dot m$ the mass flow from `port_a` to `port_b`, $K$ the loss coefficient `K`, $\rho$ the density of the fluid that flows in, and $D$ the inner diameter of the pipe, `dimension`. $K$ refers to the velocity in the **pipe**.

## Assumptions and limits

- **Constant coefficient.** `K` does not follow the Reynolds number by itself. At slow laminar flow the real coefficient differs.
- **The port pressure is not the static pressure.** The models subtract only the loss. The fluid also speeds up at the entrance. For an even velocity $v$ in the pipe this lowers the static pressure there, which a gauge in the wall reads, by another $\rho v^2/2$. In the exit this part is lost, so $K = 1$.

{{figure duct-pressure | Water flows through a short duct of 50 mm between two vessels that differ by 1500 Pa. Friction is left out, and the exit has a coefficient of 1.}}

- **Large vessel.** The velocity in the vessel is taken as zero.
- **No volume, no heat, no height.** The fluid passes with the same enthalpy. Put a difference in height into a pipe.

## Use

- **Ports.** For `Entrance`, connect `port_a` to the vessel. For `Exit`, connect `port_a` to the pipe.
- **Coefficient of the entrance.** The default 0.5 is that of a sharp edge, flush with the wall. The other rows are usual values; take the value for your geometry from a handbook.

| Edge of the entrance | `K` |
| --- | --- |
| Sharp, flush with the wall | 0.5 [Idelchik], 0.57 [Rennels2012] |
| Slightly rounded | 0.2 to 0.25 |
| Well rounded, or a bellmouth | 0.03 to 0.05 |
| Beveled at 45° | 0.2 to 0.3 |
| Pipe reaches into the vessel | 0.78 to 1.0 |

- **Coefficient of the exit.** The default 1 means that all kinetic energy of an even flow is lost. A turbulent velocity profile makes it slightly larger, and a developed laminar profile makes it 2.
- **Flow in both directions.** Let the coefficient follow the direction of the flow. For a component with the name `entrance`, write `K = if entrance.m_flow >= 0 then 0.5 else 1.0`, and for `exit` at the other end `K = if exit.m_flow >= 0 then 1.0 else 0.5`. Put the value for your edge in place of 0.5.

- **Do not count a loss twice.** A pipe model can hold the loss of its ends in its own coefficients (`Ks_ab` and `Ks_ba` of the [pipe](../Pipes/GenericPipe_MultiTransferSurface.html)). Use these or the separate models. They are arrays along the pipe: set the first and the last element, not all.
- **Not a check valve.** `allowFlowReversal = false` tells the solver that the flow does not reverse. It does not stop a reversed flow.

## Example

Two vessels at 2.015 and 2.000 bar are joined by a duct of 50 mm. It is so short that its friction is left out.

{{code entrance-exit.mo}}

The flow is 2.77 kg/s with 1.42 m/s in the duct. The entrance loses 500 Pa and the exit 1000 Pa.

## Implementation

- **Properties.** The density is that of the fluid at the port with the higher pressure. Within `dp_smooth` around equal pressures the two sides are blended.
- **Reversal.** The sign of the loss changes without an event at zero flow. A coefficient with `if`, as shown above, adds an event.
