---
title: PID controller with hysteresis
class: TRANSFORM.Controls.LimPID_Hysteresis
kind: component
summary: This controller drives a device that has a lowest output, such as a burner that runs between 30 and 100 % or not at all. It is a `LimPID` that switches on at one control error and off at another, so that it does not switch back and forth. A second model also keeps the device off for a minimum time.
limit: The thresholds `eOn` and `eOff` are in the unit of the measurement. The factors `k_s` and `k_m` do not act on them, so a relative value such as 0.05 can make the device switch all the time.
scope:
  code: Outputs, their integrals and temperatures of on-off loops
  calculation: No refinement of the time step recorded
  validation: Not applicable
none:
  calculation: No refinement of the time step has been recorded. The solver finds each switching time as an event. Repeat your run with a tenfold smaller solver tolerance and compare the number of starts.
not_applicable:
  validation: A controller is a rule for a signal. There is nothing to measure. Measurements belong to the plant that it controls.
checks:
- kind: code
  what: "Output of `LimPID_Hysteresis`, integrated over 25 s, while the measurement swings around the set point. P controller for a cooler, `directActing = false`"
  reference: Switching times and integrals of the sine by hand
  test: TRANSFORMTest.Controls.LimPID_Hysteresis_Direction
  vars: ["unitTests.x[1]"]
  page: pid-controllers
- kind: code
  what: "The same for a heater, `directActing = true`"
  reference: Switching times and integrals of the sine by hand
  test: TRANSFORMTest.Controls.LimPID_Hysteresis_Direction
  vars: ["unitTests.x[3]"]
  page: pid-controllers
- kind: code
  what: "The same with `LimPID_HysteresisTimer` for a cooler and a minimum time off of 5.4 s: output and its integral"
  reference: Switching times and integrals of the sine by hand
  test: TRANSFORMTest.Controls.LimPID_Hysteresis_Direction
  vars: ["unitTests.x[2]", "unitTests.x[4]"]
  page: pid-controllers
- kind: code
  what: "Absolute temperature of a heated volume in a loop with each of the two models, 6000 s, surroundings that change twice"
  reference: Heat balance integrated outside Modelica
  test: TRANSFORMTest.Controls.LimPID_Hysteresis_NegativeOutput
  vars: ["unitTests.x[1]", "unitTests.x[3]"]
  page: pid-controllers
- kind: code
  what: "The same: output of the two controllers, with a negative gain and a limit of the output"
  reference: Heat balance integrated outside Modelica
  test: TRANSFORMTest.Controls.LimPID_Hysteresis_NegativeOutput
  vars: ["unitTests.x[2]", "unitTests.x[4]"]
  page: pid-controllers
- kind: code
  what: "Output of `LimPID_Hysteresis` and `LimPID_HysteresisTimer` as PI controllers with different factors `k_s` and `k_m`: off for 100 s, then on for 100 s"
  reference: "Integral that waits while off, by hand"
  test: TRANSFORMTest.Controls.Integral_StartAndOff
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: pid-controllers
not_covered: |
  - Switching with a derivative part, and a second start of a PI controller.
  - The outputs `tOn`, `tOff` and `on`.
  - `derMeas = false`.
---
## Choosing

| Case | Class |
| --- | --- |
| Device that switches off below a lowest output | `LimPID_Hysteresis` |
| The same, and it must stay off for a minimum time, such as a compressor | `LimPID_HysteresisTimer` |

A controller that never switches off is the [PID controller](LimPID.html). For a drain that is only open or closed, use `TankLevelControl` on the page [P and PI controllers](PI_Control.html).

## Equations

The control error for the switching is the plain difference of set point and measurement:

$$e = u_s - u_m \quad (\texttt{directActing = true}), \qquad e = u_m - u_s \quad (\texttt{directActing = false})$$

- The controller turns on when $e$ rises above `eOn`, and off when $e$ falls below `eOff`. Between the two it keeps its state.
- While on, the output is that of a [`LimPID`](LimPID.html) with the same parameters. Its gain is `k`, or `-k` with `directActing = false`.
- While off, the output is 0, also when `yMin` is larger. The `LimPID` inside then gets a scaled control error, $k_s u_s - k_m u_m$, of 0.
- `LimPID_HysteresisTimer` also waits: the output stays 0 until `minOffTime` has passed since $e$ last asked it to turn off. Its outputs `on`, `tOn` and `tOff` give the state and the time since it began.

## Assumptions and limits

- **`eOff` must be smaller than `eOn`**, otherwise the run stops with a message.
- **No minimum time on.** The controller turns off as soon as $e$ falls below `eOff`.
- **The start of the run counts as a switch off** in `LimPID_HysteresisTimer`: it cannot turn on during the first `minOffTime`, 600 s by default, also with `pre_y_start = true`.

## Use

### Thresholds

{{figure on-off-tank | The tank of the example with a constant load. The burner gives 20 kW at an output of 1, and the lowest output while on is 0.3.}}

- `eOn` is 1 by default and `eOff` is `-eOn`, in the unit of the measurement. A wider band gives fewer starts and a larger swing.
- Set `yMin` to the lowest output of the device and `yMax` to the highest. By default there are no limits.
- `pre_y_start = true` starts the run with the controller on, if $e$ lies between the thresholds. `LimPID_HysteresisTimer` still waits for `minOffTime`.

### Direction

| Device | `directActing` | `k` | Turns on |
| --- | --- | --- | --- |
| Raises the measurement, such as a heater | `true` | Positive | Below the set point |
| Lowers the measurement, such as a cooler | `false` | Positive | Above the set point |
| Heater whose heat counts as negative | `true` | Negative, with `yMin` below 0 and `yMax = 0` | Below the set point |

For a cooler do not use a negative `k` with `directActing = true`: the controller then turns on when it is too cold.

### Integral part

Switching off does not reset the integral part. While the controller is off, the integral part only moves until the hidden output lies within the limits, so in the example it rises to about `yMin/k`. The next start adds the proportional part to what is there. In the example the first start gives 0.51 and not 0.3. For the lowest output at each start, use a P controller with a small `k`.

The start values work as in [`LimPID`](LimPID.html), and a controller with a derivative part needs them. With `InitialOutput`, `y_start` must lie between `yMin` and `yMax`, although the output is 0 while the controller is off.

## Example

A burner that runs at 30 to 100 % of 20 kW, or not at all, keeps a tank of 500 kg of water near 60 °C. The load is 3 kW, and 12 kW after 24000 s.

{{code pid-hysteresis.mo}}

With 3 kW the burner switches. The temperature swings between 57 and 63 °C, and after the first start the burner is off for 4180 s each time. This is the time in which 3 kW cools the tank by 6 K. With 12 kW the burner keeps running and the temperature settles at 60 °C with an output of 0.6.
