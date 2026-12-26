---
title: P and PI controllers without limits, and on-off control of a tank
class: TRANSFORM.Controls.PI_Control
kind: component
summary: These controllers calculate an output from the difference of a set point and a measurement, with a proportional part alone or with an integral part. Their output has no limits. A separate model opens and closes the drain of a tank between two levels.
limit: No limit on the output. If the device behind a PI controller reaches its limit, the integral part goes on growing and the measurement overshoots. Use `LimPID` there.
scope:
  code: Exact solutions for ramps, start at a given output or integral, cycles of a tank
  calculation: No refinement of the time step recorded
  validation: Not applicable
none:
  calculation: No refinement of the time step has been recorded. The controllers have no division in space, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare the output.
not_applicable:
  validation: A controller is a rule for a signal. There is nothing to measure. Measurements belong to the plant that it controls.
checks:
- kind: code
  what: "Output of `P_Control` and `P_Control2`, set point and measurement that change steadily, factors on both, `directActing = false`, 120 s"
  reference: Exact solution by hand
  test: TRANSFORMTest.Controls.P_PI_TankLevel
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: pid-controllers
- kind: code
  what: "Output of `PI_Control` with the same signals: started at a given output, and at a given integral with `directActing = false`"
  reference: Exact solution by hand, a parabola
  test: TRANSFORMTest.Controls.P_PI_TankLevel
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: pid-controllers
- kind: code
  what: "Output of `PI_Control2` that starts at a given value of 3, with a measurement that rises steadily, for 2 s. Deviation relative to the start value"
  reference: Solution of the equations by hand
  test: TRANSFORMTest.Controls.PI_PID_InitialOutput
  vars: ["unitTests.x[1]"]
  unit: "%"
  relative_to: 3
  page: pid-controllers
- kind: code
  what: "Output of `PI_Control2` that starts at a given integral, with a constant control error, 200 s"
  reference: "Solution of the equations by hand"
  test: TRANSFORMTest.Controls.Integral_StartAndOff
  vars: ["unitTests.x[3]"]
  page: pid-controllers
- kind: code
  what: "Level of a tank with `TankLevelControl` and constant inflow, and flow out of it, 120 s"
  reference: Straight lines between the two levels by hand
  test: TRANSFORMTest.Controls.P_PI_TankLevel
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: pid-controllers
not_covered: |
  - A steady state start of `PI_Control` and `PI_Control2`.
  - A closed loop: in the checks of the P and PI controllers the measurement does not depend on the output.
---
## Choosing

| Case | Class |
| --- | --- |
| Output that follows the control error, with a remaining error | `P_Control`, or `P_Control2` built from blocks |
| No remaining error, device far from its limits | `PI_Control`, or `PI_Control2` built from blocks |
| Drain of a tank that is only open or closed | `TankLevelControl` |
| Output with limits, or a derivative part | [`LimPID`](LimPID.html) |

The two classes of a pair give the same output. The two PI controllers count their integral part in different units, which matters for its start value.

## Equations

With the set point $u_s$, the measurement $u_m$ and their factors $k_s$ and $k_m$ (`k_s`, `k_m`), the control error is

$$e = k_s u_s - k_m u_m$$

The gain $K_c$ is `k`, or `-k` with `directActing = false`. $y_b$ is the bias `yb` and $T_i$ the integral time `Ti`.

| Class | Output |
| --- | --- |
| `P_Control`, `P_Control2` | $y = y_b + K_c\, e$ |
| `PI_Control` | $y = y_b + K_c\, e + \dfrac{K_c}{T_i}\, x, \qquad \dfrac{dx}{dt} = e$ |
| `PI_Control2` | $y = y_b + K_c\, (e + I), \qquad \dfrac{dI}{dt} = \dfrac{e}{T_i}$ |

`TankLevelControl` gives `drainRate_active` from the time the level rises above `level_max` until it falls below `level_min`, and `drainRate_nonActive` otherwise.

## Assumptions and limits

- **No limits and no anti-windup.** The output can take any value, also a negative one for a device that has none.
- **Remaining error of a P controller.** If the plant needs the output $y$, the loop settles at the error $(y - y_b)/K_c$. It is 0 only where the bias alone is the right output.
- **Tank between its two levels at the start.** The drain of `TankLevelControl` is then not active.

## Use

### Limits of the device

{{figure integral-windup | A pump with a largest flow fills a tank of 2 m² from which 0.02 m³/s flows out. At 0 s the set point of the level rises. Both are PI controllers with k = 0.04 m²/s and Ti = 200 s.}}

### Settings

- `directActing = true` (default): with a positive `k` the output rises when the measurement is below the set point. Use it for a device that raises the measurement. Set `false` for one that lowers it, such as a cooling flow or a drain.
- `k` has the unit of the output divided by the unit of the measurement. To work with relative values, set `k_s` and `k_m` to the same factor, 1 over the nominal value; `k` then has the unit of the output.
- `Ti` is 1 s by default. Set it for your plant.

### Start of a run

- With the default `NoInit`, `PI_Control` and `PI_Control2` start from the integral `x_start` or `xi_start`, 0 by default, if nothing else fixes it. The first output is then $y_b + K_c\,e$. If the run starts at the set point, set `yb` to the output that is needed there. Otherwise use the next option.
- `initType = InitialOutput` starts at `y_start`, and the integral part follows from it. Needs a gain other than 0.
- `initType = InitialState` starts from a given integral: `x_start` is $x$ in `PI_Control`, and `xi_start` is $I = x/T_i$ in `PI_Control2`.
- `initType = SteadyState` asks for a control error of 0 at the start. The plant must leave a state free for this.

### Drain of a tank

Give `TankLevelControl` the level, the two limits and the output of the open drain. `level_min` must be smaller than `level_max`, otherwise the run stops with a message. The output has no unit. A [mass flow source](../Fluid/BoundaryConditions/MassFlowSource_T.html) with `use_m_flow_in = true` can take it, in kg/s and with a negative sign, because a positive flow would fill the tank.

## Example

A pump holds the level of a tank at 3 m. At 100 s the flow out of the tank doubles from 0.02 to 0.04 m³/s.

{{code pi-and-p-controllers.mo}}

The level falls to 2.632 m at 200 s and returns to 3 m, and the pump then gives 0.04 m³/s. By hand: with $T_i = 4 A/k$ for a cross section $A$, the loop returns without swinging, and the largest error is $\Delta \dot V\, T_i/(2 A \mathrm{e}) = 0.368$ m at $T_i/2$ after the change.
