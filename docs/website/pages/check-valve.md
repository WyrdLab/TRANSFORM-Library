---
title: Check valve
class: TRANSFORM.Fluid.Valves.CheckValve
kind: component
summary: This model lets fluid pass from `port_a` to `port_b` and stops all flow the other way. While open, it has a loss in proportion to the flow.
limit: The valve closes at once when the flow would turn. The slam of a real valve that closes late, and the pressure surge that follows, are not calculated.
scope:
  code: Flow by hand, open and blocked
not_applicable:
  calculation: The valve is a formula. Nothing is divided in space.
none:
  validation: No measurement of a check valve has been compared. The model has no moving parts and says nothing about how fast a real valve closes.
checks:
- kind: code
  what: "Mass flow through the valve in series with a loss that grows with the square of the flow, water, 1 bar over both, forward and backward"
  reference: No flow, and the sum of the two losses, by hand
  test: TRANSFORMTest.Fluid.Valves.CheckStopValve_Reversal
  vars: ["unitTests.x[2]"]
  page: check-stop-valves
- kind: code
  what: "The same with `checkValve = false`, flow in both directions"
  reference: Sum of the two losses, by hand
  test: TRANSFORMTest.Fluid.Valves.CheckStopValve_Reversal
  vars: ["unitTests.x[1]"]
  page: check-stop-valves
- kind: code
  what: "Temperature where a valve with `checkValve = false` meets two sources, flow in both directions"
  reference: Mixing of the streams that enter, by hand
  test: TRANSFORMTest.Fluid.Valves.CheckStopValve_Reversal
  vars: ["unitTests.x[5]"]
  unit: K
  page: check-stop-valves
- kind: code
  what: "Mass flow through a valve with the default resistance in front of a linear resistance, while the pressure difference over both swings between 80 and -80 kPa"
  reference: "Pressure difference over the resistance, or no flow, by hand"
  test: TRANSFORMTest.Fluid.Valves.CheckValve_SmallResistance
  vars: ["unitTests.x[1]"]
  page: check-stop-valves
- kind: code
  what: "Mass of water that passed this valve, closed at the start, and a second one with the opposite swing, open at the start, in 1.5 s"
  reference: "The same flow, integrated by hand"
  test: TRANSFORMTest.Fluid.Valves.CheckValve_SmallResistance
  vars: ["unitTests.x[2]", "unitTests.x[3]"]
  page: check-stop-valves
not_covered: |
  - Two check valves in one circuit.
---
## Equations

$\Delta p$ is the pressure at `port_a` minus that at `port_b`, $R$ the resistance (`R`) and $\dot m$ the mass flow:

$$\dot m = \max\left(\frac{\Delta p}{R},\ 0\right)$$

With `checkValve = false` the valve is a plain resistance for both directions, $\dot m = \Delta p/R$. The fluid leaves with the enthalpy, the composition and the trace substances it had at the inlet.

## Assumptions and limits

- **No spring.** The valve opens as soon as the pressure at `port_a` is higher.
- **No leakage** when closed.
- **Linear loss.** A real open valve loses pressure with the square of the flow.
- **No volume and no height.**

## Use

- **Set `R`.** The default is practically zero. That is fine where a pipe or another resistance in the same path limits the flow. Between two given pressures the flow would be absurd: 1 bar gives more than 10²⁰ kg/s. A value that loses a few percent of the pressure drop of the path at normal flow is a good start.
- **Start:** the valve can start open or closed. If the solver has trouble at the start, set `m_flow_start` to the expected flow, or to a negative number for a closed valve. It is a first guess and does not fix the flow.
- **Closed valve:** both sides need a pressure of their own, from a boundary, or from a volume if the density of the medium depends on the pressure.
- **With a real loss:** the [control valves](ValveIncompressible.html) with a flow coefficient have the same option, `checkValve = true`. The [four-quadrant pump](../Machines/Pump_FourQuadrant.html) has it too, so a pump needs no separate valve.

## Example

Water flows from a supply at 2 bar through a check valve and a line into a header. The pressure of the header rises from 1 to 3 bar in 20 s.

{{code check-valve.mo}}

At the start the flow is 3.11 kg/s, and the valve takes 3.1 kPa of the pressure drop of 1 bar. The flow reaches zero after 10 s, when the header is at 2 bar. From then on nothing flows back, and at the end the valve holds a pressure difference of 1 bar.

## Implementation

The valve opens and closes without an event, so the solver is not stopped at each change of direction.
