---
title: PID controller
class: TRANSFORM.Controls.LimPID
kind: component
summary: These controllers move an output, such as a heater power or a valve opening, until a measurement reaches its set point. `LimPID` works as P, PI, PD or PID controller and keeps its output between two limits. It also has a feed forward input, an output bias and a reset.
limit: The defaults for `k`, `Ti` and `Td` fit no plant, so set them.
scope:
  code: Closed loop next to the controller of the Modelica Standard Library, start at a given output or integral
  calculation: No refinement of the time step recorded
  validation: Not applicable
none:
  calculation: No refinement of the time step has been recorded. The controller has no division in space, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare the output.
not_applicable:
  validation: A controller is a rule for a signal. There is nothing to measure. Measurements belong to the plant that it controls.
checks:
- kind: code
  what: "`LimPID` with a positive and a negative gain, the obsolete `LimPIDold` and the two controllers with hysteresis while on, each in a loop with a plant of second order, after a step of the set point and of the load. Sum of the squared differences of the measurements, integrated over 80 s"
  reference: The same loop with the PID controller of the Modelica Standard Library
  test: TRANSFORMTest.Controls.LimPID_DerivativeOfMeasurement
  vars: ["unitTests.x[6]"]
  unit: s
  page: pid-controllers
- kind: code
  what: "Output of `PID_Control2` that starts at a given value of 3, with a measurement that rises steadily, for 2 s. Derivative of the measurement. Deviation relative to the start value"
  reference: Solution of the equations by hand
  test: TRANSFORMTest.Controls.PI_PID_InitialOutput
  vars: ["unitTests.x[2]"]
  unit: "%"
  relative_to: 3
  page: pid-controllers
- kind: code
  what: "The same with the derivative of the control error and `directActing = false`"
  reference: Solution of the equations by hand
  test: TRANSFORMTest.Controls.PI_PID_InitialOutput
  vars: ["unitTests.x[3]"]
  unit: "%"
  relative_to: 3
  page: pid-controllers
- kind: code
  what: "Output of `PID_Control2` that starts at a given integral, with a constant control error and `directActing = false`, 200 s"
  reference: "Solution of the equations by hand"
  test: TRANSFORMTest.Controls.Integral_StartAndOff
  vars: ["unitTests.x[4]"]
  page: pid-controllers
- kind: code
  what: "Output of `LimPID` as PID and PD controller and without a derivative time, and of `PID_Control2`, with the default start: the measurement starts at 499 and rises steadily, for 3 s"
  reference: Solution of the equations by hand
  test: TRANSFORMTest.Controls.PID_DerivativeStart
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[4]", "unitTests.x[5]"]
  unit: "1"
  page: pid-controllers
- kind: code
  what: "The same with a given `xd_start`"
  reference: Solution of the equations by hand
  test: TRANSFORMTest.Controls.PID_DerivativeStart
  vars: ["unitTests.x[3]", "unitTests.x[6]"]
  unit: "1"
  page: pid-controllers
not_covered: |
  - `LimPID` that starts with `InitialOutput` or `SteadyState`.
  - The output at its limits, together with the default `derMeas = true`.
  - The value after a reset, and the feed forward input.
  - A PD controller in a closed loop.
references:
- {key: Astrom1995, text: "K. J. Åström, T. Hägglund. *PID Controllers: Theory, Design, and Tuning.* Instrument Society of America, 2nd edition, 1995. Chapter 3."}
---
## Choosing

| Case | Class |
| --- | --- |
| Any controller with a limited output, which is almost every real one | `LimPID` |
| A PID controller without limits, for studies of a linear loop | `PID_Control2` |

Controllers that also switch on and off are on the page [PID controller with hysteresis](LimPID_Hysteresis.html). P and PI controllers without limits are on the page [P and PI controllers](PI_Control.html).

## Equations

The set point $u_s$ and the measurement $u_m$ are multiplied by the factors $k_s$ and $k_m$ (`k_s`, `k_m`). The output $y$ is the sum of three parts, limited to the range from `yMin` to `yMax` [Astrom1995]:

$$y_{free} = k\,(P + I + D) + y_b + k_{ff}\, u_{ff}, \qquad y = \min\left(y_{max},\ \max\left(y_{min},\ y_{free}\right)\right)$$

$$P = w_p\, k_s u_s - k_m u_m$$

$$T_i \frac{d I}{d t} = k_s u_s - k_m u_m + \frac{y - y_{free}}{k\, N_i}$$

$$D = T_d \frac{d z}{d t}, \qquad z + \frac{T_d}{N_d} \frac{d z}{d t} = -k_m u_m$$

- $k$ is the gain, $T_i$ the integral time and $T_d$ the derivative time (`k`, `Ti`, `Td`).
- $y_b$ is a fixed bias (`yb`). $u_{ff}$ is a feed forward signal: an estimate of the output that you know in advance.
- $w_p$ is the weight of the set point (`wp`).
- The last term of $I$ acts only at a limit. It pulls the integral part back toward the value that belongs to the limit (anti-windup), with the time constant $N_i T_i$ (`Ni`).
- $z$ is the measurement behind a filter with the time constant $T_d/N_d$ (`Nd`). With `derMeas = false`, $w_d k_s u_s - k_m u_m$ takes the place of $-k_m u_m$.

`PID_Control2` has the same three parts without limits, without the weight $w_p$ and without feed forward. Its gain is `k`, or `-k` with `directActing = false`. With `derMeas = false` it uses the derivative of the control error.

## Assumptions and limits

- **Continuous in time.** The controller has no sampling time and no delay. Add them outside if the real controller has them.
- **No limit on the rate.** Only the value of the output is limited.
- **No limits by default.** `yMax` is infinite, and `yMin` is `-yMax`. For a heater, a valve or a pump, set both.
- **Limits in the wrong order** stop the run with a message. So does a start value `y_start` outside the limits with `InitialOutput`.
- **Gain of zero.** In `LimPID` with an integral part, `k = 0` stops the run with a division by zero.

## Use

### Choosing k, Ti and Td

{{figure pid-step | A LimPID with yMin = 0 on a plant with two time constants, 10 s and 2 s, and a gain of 1. At 0 s the set point rises from 0 to 1. From 50 s a load takes 0.5 away from the controller output. The thin gray line is the start setting of the figure.}}

- `controllerType` chooses the parts. The default is `PID`.

| `controllerType` | Effect |
| --- | --- |
| `P` | Leaves a remaining error. In the figure it is 9 % with `k = 10` before the load step. |
| `PI` | No remaining error, but more overshoot at the same gain. |
| `PD`, `PID` | The derivative part damps the loop, so a larger gain is possible. It also amplifies noise: a jump of the measurement gives this part a peak of `k*Nd` times its height. |

- Start with `P` and wide limits, and raise `k` until the answer gets no better. Change to `PI`, with `Ti` near the period of the swings that remain, and adjust both. Add `Td` only if the loop has to be faster. Then set the limits of the device and check the loop again. The help page of the block in the Modelica Standard Library describes these steps.
- **Set `Ti` for your plant.** The defaults, 0.5 s (1 s in `PID_Control2`) and 0.1 s for `Td`, are far too short for a plant with time constants of minutes, and the loop can swing without end.
- `k` has the unit of the output divided by the unit of the measurement, for example W/K. To work with relative values, set `k_s` and `k_m` to the same factor, 1 over the nominal value. The unit of `k` is then that of the output. With two different factors a controller with an integral part settles at $u_m = u_s k_s/k_m$.
- Where a larger output lowers the measurement, as with a cooling flow, `k` must be negative. With the wrong sign the output runs to a limit and stays there.
- `wp` below 1 makes the answer to a set point step softer and leaves the answer to a load as it is. Without an integral part it changes the remaining error.
- With `derMeas = false` also set `wd = 1` for the derivative of the control error. With the default `wd = 0` the set point has no part in the derivative.

### Start of a run

| `initType` | Start |
| --- | --- |
| `NoInit` (default) | $I$ starts from `xi_start` if nothing else fixes it. The derivative part is 0, unless you give an `xd_start` other than 0. |
| `InitialState` | $I$ is `xi_start`, and $z$ belongs to `xd_start`. |
| `InitialOutput` | The output is `y_start`, and the derivative part is 0. Choose a value between the limits; at a limit the integral part is not determined. Needs an integral part, otherwise the run does not start. |
| `SteadyState` | No part of the controller changes. With an integral part, and away from the limits, the control error is then 0, and the plant must leave a state free for this. |

`xd_start` is a value of the input of the derivative part: of $k_m u_m$ with `derMeas = true`; with `derMeas = false` of $w_d k_s u_s - k_m u_m$ in `LimPID` and of the control error in `PID_Control2`. A value that does not belong to the first measurement makes the output jump by up to $k N_d$ times the difference. With limits the jump also shifts the integral part, and that error goes away only slowly.

### Feed forward and reset

- `with_FF = true` adds the input `u_ff`. The controller then has to correct only the error of the estimate. Pump speeds and valve openings can be calculated with the [feed forward models](FeedForward/getRPM_centrifugalPump.html).
- `reset` adds the input `trigger`. When it becomes true, the integral part is set so that $k (P + I + D)$ takes the value `y_reset`, or that of the input `y_reset_in`. Bias and feed forward are added to it. A controller without an integral part ignores the reset.

## Example

An electric heater holds the temperature of the water that leaves a tank. At 100 s the set point rises from 60 to 70 °C. At 1500 s the water that enters gets 5 K colder.

{{code pid-controller.mo}}

The heater runs at its limit of 150 kW from 100 s to 242 s. The temperature rises to 71.1 °C and then settles at 70 °C with 104.5 kW. After the change at the inlet it falls to 69.6 °C and returns to 70 °C with 114.95 kW. Both powers are the flow times the heat capacity times the temperature rise.

## Implementation

- **Limits.** The solver stops at an event each time the output reaches or leaves a limit. `strict = true` avoids these events.
- **Structure.** `controllerType`, `derMeas`, `with_FF`, `initType` and `reset` change the equations, so they cannot be changed after translation.
