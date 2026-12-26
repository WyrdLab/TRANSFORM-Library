---
title: "Simple valves: linear, on-off and stop"
class: TRANSFORM.Fluid.Valves.ValveLinear
kind: component
summary: These models open and close a flow path without data of a real valve. The flow is in proportion to the pressure drop, or the path is open or closed for the whole run.
limit: Away from the rated pressure drop the flow is not that of a real valve. At a quarter of it `ValveLinear` passes a quarter of the flow, a real valve about half.
scope:
  code: Flow by hand, forward and reverse
not_applicable:
  calculation: The valves are formulas. Nothing is divided in space.
none:
  validation: The models are simplifications and not made to match a valve. Use a control valve with a flow coefficient where the flow matters.
checks:
- kind: code
  what: "Mass flow through `ValveLinear` that closes from 90 to 10 %: air, flow in both directions"
  reference: Conductance times opening times pressure drop, by hand
  test: TRANSFORMTest.Fluid.Valves.ValveLinear_Boundaries
  vars: ["unitTests.x[2]"]
  page: check-stop-valves
- kind: code
  what: "The same: trace substance in the air that passes"
  reference: Value at the side the air comes from
  test: TRANSFORMTest.Fluid.Valves.ValveLinear_Boundaries
  vars: ["unitTests.x[3]"]
  page: check-stop-valves
- kind: code
  what: "Mass flow of wet steam through a valve that closes in the same way, forward flow"
  reference: Conductance times opening times pressure drop, pressure from the steam tables IAPWS-IF97
  test: TRANSFORMTest.Fluid.Valves.ValveLinear_Boundaries
  vars: ["unitTests.x[5]"]
  page: check-stop-valves
- kind: code
  what: "Mass flow through `ValveDiscrete`, tight and with 5 % leakage, closed, open and closed again, flow in both directions"
  reference: Conductance times pressure drop, by hand
  test: TRANSFORMTest.Fluid.Valves.Characteristics_OnOff
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  unit: kg/s
  page: check-stop-valves
- kind: code
  what: "Mass flow through an open `StopValve` in series with a loss that grows with the square of the flow"
  reference: Loss of the resistance alone, by hand
  test: TRANSFORMTest.Fluid.Valves.CheckStopValve_Reversal
  vars: ["unitTests.x[3]"]
  page: check-stop-valves
- kind: code
  what: "Temperature where an open `StopValve` meets two sources, flow in both directions"
  reference: Mixing of the streams that enter, by hand
  test: TRANSFORMTest.Fluid.Valves.CheckStopValve_Reversal
  vars: ["unitTests.x[4]"]
  unit: K
  page: check-stop-valves
not_covered: |
  - `StopValve` with `stopValve = true`.
---
## Choosing

| Case | Class |
| --- | --- |
| Adjustable resistance, for example to test a controller | `ValveLinear` |
| Path that a signal opens and closes during the run | `ValveDiscrete` |
| Path that is open or closed for the whole run, to switch between variants of one model | `StopValve` |

A real valve with data needs one of the [control valves](ValveIncompressible.html).

## Equations

$\Delta p$ is the pressure at `port_a` minus that at `port_b`, and $\dot m_{nom}/\Delta p_{nom}$ the ratio of `m_flow_nominal` to `dp_nominal`.

- `ValveLinear`, with the opening $y$ from the input `opening`:

$$\dot m = y\, \frac{\dot m_{nom}}{\Delta p_{nom}}\, \Delta p$$

- `ValveDiscrete`: the same with $y = 1$ while the input `open` is true, and $y$ = `opening_min` (0 by default) otherwise.
- `StopValve`: $\dot m = 0$ with `stopValve = true`, and $\Delta p = 0$ with `stopValve = false`.

The fluid leaves with the enthalpy, the composition and the trace substances it had at the inlet.

## Assumptions and limits

- **No fluid property** enters the flow. The same valve passes the same mass flow of water and of air.
- **No choking.** The flow goes on rising with the pressure drop.
- **The opening is not limited.** An `opening` above 1 gives more flow than the open valve, and a negative one drives the flow against the pressure. Limit the output of a controller to 0 to 1.
- **`ValveDiscrete` switches at once.** The flow jumps when `open` changes. For a slow drive use `ValveLinear` with a ramp.

## Use

- **Rated point:** take `m_flow_nominal` and `dp_nominal` from the open valve, near the pressure drop you expect in operation. There the linear valve and a real one agree, as long as both are open.
- **`StopValve` is closed by default.** Set `stopValve = false` to open it.
- **A closed path needs a given pressure on both sides,** from a boundary, or from a volume if the density of the medium depends on the pressure. Otherwise the pressure of the part that is cut off has no solution. For `ValveDiscrete` a small `opening_min`, such as 0.001, avoids this.
- **An open `StopValve` joins two pressures.** Do not put it between two volumes or two boundaries; it needs a resistance on one side.
- **`allowFlowReversal = false` does not block reverse flow.** `ValveLinear` and `ValveDiscrete` stop the run with a message when the flow turns. To block it, use a [check valve](CheckValve.html).

## Example

Water flows from 3 to 1 bar through a linear valve that is open to 40 %. After 5 s an on-off valve opens a bypass.

{{code simple-valves.mo}}

The linear valve passes 1.60 kg/s: 40 % of its rated 2 kg/s, at twice the rated pressure drop. The bypass passes 0.01 kg/s while closed and 10.0 kg/s when open.
