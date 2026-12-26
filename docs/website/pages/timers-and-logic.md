---
title: Timers and hold blocks
class: TRANSFORM.Blocks.OffTimer
kind: component
summary: These blocks measure how long a condition has been true or false, and keep a state or a value after an event. They are the usual parts of trips, interlocks and operating counters.
limit: A latch has no reset, and the time of an `OffTimer` counts from the start of the run until its input becomes false for the first time.
scope:
  code: Times, held values and resets
none:
not_applicable:
  calculation: The blocks act at events. Nothing is divided in space or time.
  validation: The blocks are logic. There is nothing to measure.
checks:
- kind: code
  what: "Time since a condition became false while a signal rises, and while it falls (`OffTimer_DerivativeInformed`), at ten times in 16 s"
  reference: By hand, from the times of the five resets
  test: TRANSFORMTest.Blocks.OffTimer_Transition
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: blocks
- kind: code
  what: "Total time for which a signal has been true, which it is at the start and twice more (`TimerTotal`)"
  reference: By hand
  test: TRANSFORMTest.Blocks.Hold_Decay
  vars: ["unitTests.x[4]"]
  unit: "s"
  page: blocks
- kind: code
  what: "Output that stays true after the first of two pulses (`Latch`)"
  reference: By hand
  test: TRANSFORMTest.Blocks.Hold_Decay
  vars: ["unitTests.x[1]"]
  unit: " "
  page: blocks
- kind: code
  what: "Signal held during two pulses (`LatchHold`), and value of one of two signals taken at each change (`SwitchHold`)"
  reference: By hand
  test: TRANSFORMTest.Blocks.Hold_Decay
  vars: ["unitTests.x[2]", "unitTests.x[3]"]
  unit: " "
  page: blocks
not_covered: |
  - `OffTimer` itself. Its timer is the same as that of `OffTimer_DerivativeInformed`, without the condition on the slope.
  - `LatchHold` with a trigger that is true at the start.
  - A run that does not start at time 0.
  - A signal that jumps at the same instant as the event.
---
## Choosing

| Case | Class |
| --- | --- |
| Time since a condition ended, for example since a pump stopped | `OffTimer` |
| Time since a condition was last false and a signal began to rise, or to fall, whichever came later | `OffTimer_DerivativeInformed` |
| Total time for which a condition has been true, for example operating hours | `TimerTotal` |
| Time since a condition began, zero when it ends | `Timer` of `Modelica.Blocks.Logical` |
| A trip that stays | `Logical.Latch` |
| A signal that is frozen while a condition is true | `Logical.LatchHold` |
| The value of one of two signals at the last change of a condition | `Logical.SwitchHold` |

## Equations

{{figure timers | An input and the outputs of five blocks. The dashed lines are the signals that the two hold blocks receive: a sine, and for SwitchHold also the constant 1.}}

| Block | Output |
| --- | --- |
| `OffTimer` | $y = t - t_{off}$ with the time $t_{off}$ of the last change of `u` from true to false |
| `OffTimer_DerivativeInformed` | The same with the last time at which "`u` is false and `s` rises" became true; with `positiveDerivative = false`, "and `s` falls" |
| `TimerTotal` | $y$ grows with the time $t$ while `u` is true, and stays while it is false |
| `Latch` | True from the first time that `u` is true |
| `LatchHold` | `u` while `trigger` is false; the value just before the event while it is true |
| `SwitchHold` | `u1` at the last change of `u2` to true, or `u3` at the last change to false, whichever came later |

## Assumptions and limits

- **Before the first event** the two `OffTimer` blocks give the time since the start of the run, whether the input is true or false. `SwitchHold` holds the start value of `u1` or `u3`, and `LatchHold` that of `u` if the trigger is true at the start.
- **`Latch` has no reset.** For one with a reset use `RSFlipFlop` of `Modelica.Blocks.Logical`.
- **The value just before the event.** If a signal jumps at the same instant at which `LatchHold` or `SwitchHold` acts, the block holds the value before the jump.
- **`OffTimer_DerivativeInformed` needs a slope.** The tool must be able to differentiate `s`. A slope of exactly zero counts as neither rising nor falling. While `u` stays false, the time is set to zero again each time `s` begins to rise, or to fall.

## Use

- **Time since a trip:** the input of `OffTimer` has to become *false* at the trip. Connect `not trip`, as in the example.
- **The timer runs on.** `OffTimer` keeps counting when its input becomes true again. If the time should count only while the input is false, combine it with the input.
- **Noise around a limit.** A condition such as `T > 100` can become true and false many times when `T` stays near the limit. Each change is an event, and each change to false sets an `OffTimer` to zero. Use `Hysteresis` of `Modelica.Blocks.Logical` in front.
- **Feedback.** If an output acts back at once on the condition that causes it, the tool may report a loop that it cannot solve. A state in the loop, such as the temperature of a body that stores heat, breaks it.

## Example

The power of a heater rises slowly. When the body reaches 100 °C, the heater trips and its power decays with a time constant of 60 s. The latch keeps it off when the body cools down.

{{code timers-and-logic.mo}}

The trip comes after 1599 s at a power of 108.0 kW. At the end, 1401 s later, the body is at 41.4 °C. It has been above 90 °C for 576 s in total.
