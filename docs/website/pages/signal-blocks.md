---
title: Signals and smooth steps
class: TRANSFORM.Blocks.SmoothTransition
kind: component
summary: These blocks make and change signals. They switch smoothly between two signals, make ramps and steps without corners, split a signal over an array and integrate with a reset.
limit: The corners of `EasingRamp` are circles in the plain numbers of output and seconds. For a height far above the duration they are sharp again.
scope:
  code: Formulas of all but two blocks
none:
not_applicable:
  calculation: Each block evaluates a formula. Only `IntegratorWithReset` has a state, which the solver integrates with its tolerance.
  validation: The blocks are formulas for signals. There is nothing to measure.
checks:
- kind: code
  what: "Transition from a falling line to a constant (`SmoothTransition`)"
  reference: Formula by hand
  test: TRANSFORMTest.Blocks.OffTimer_Transition
  vars: ["unitTests.x[3]"]
  page: blocks
- kind: code
  what: "Combination of two inputs with a factor that changes (`LinearDependency`)"
  reference: Formula by hand
  test: TRANSFORMTest.Blocks.OffTimer_Transition
  vars: ["unitTests.x[4]"]
  page: blocks
- kind: code
  what: "Rounded ramps of 2 to 10 s with heights from 1e-6 to 1e5, up and down, as a fraction of their height"
  reference: Arcs of circles and their common tangent, by hand
  test: TRANSFORMTest.Blocks.EasingRamp_Sizes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  unit: "of the height"
  page: blocks
- kind: code
  what: "Rounded ramps with `use_RampSlope = true`, one of them so round that only its two arcs remain"
  reference: The same
  test: TRANSFORMTest.Blocks.EasingRamp_Sizes
  vars: ["unitTests.x[7]", "unitTests.x[8]"]
  unit: " "
  page: blocks
- kind: code
  what: "Falling rounded ramps, and ramps of height 0 and of duration 0"
  reference: The same
  test: TRANSFORMTest.Blocks.ArrayToMatrix_Sources
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]"]
  unit: " "
  page: blocks
- kind: code
  what: "Positive half waves of a sine that starts at a phase of 60° (`PulseSine`)"
  reference: The sine
  test: TRANSFORMTest.Blocks.ArrayToMatrix_Sources
  vars: ["unitTests.x[8]"]
  unit: " "
  page: blocks
- kind: code
  what: "Decay from 5 to 1 that begins at 2.5 s (`ExponentialDecay`), also read through `RealExpression`"
  reference: Formula by hand
  test: TRANSFORMTest.Blocks.Hold_Decay
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  unit: " "
  page: blocks
- kind: code
  what: "Parts of a signal over 7, 14 and 4 elements, with shares that move (`ShapeFactor`)"
  reference: By hand
  test: TRANSFORMTest.Blocks.ShapeFactor_Sizes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: blocks
not_covered: |
  - `IntegratorWithReset` and `Sources.Easing`. The library has an example of each, without a reference from outside.
  - The messages of `ShapeFactor` and `EasingRamp` that stop a run.
---
## Choosing

| Case | Class |
| --- | --- |
| Pass from one signal to another while a third one moves | `SmoothTransition` |
| Ramp in time with rounded corners and a straight part | `Sources.EasingRamp` |
| Smooth step in time, with a choice of shapes | `Sources.Easing` |
| Exponential decay in time | `Sources.ExponentialDecay` |
| Half waves of a sine | `Sources.PulseSine` |
| Sum of two signals with factors | `LinearDependency` |
| One signal split over the elements of an array, for example a power profile | `ShapeFactor` |
| Integral that can be set back | `IntegratorWithReset` |
| Signal of a connector as a variable `y`, for use in expressions | `RealExpression` |

## Equations

**`SmoothTransition`** goes from $u_2$ to $u_1$ while $x$ goes from $-\Delta x$ to $\Delta x$ (`deltax`). Outside it gives exactly $u_2$ or $u_1$:

$$y = u_2 + (u_1 - u_2)\, \frac{1}{2} \left(1 + \tanh \tan \frac{\pi x}{2\, \Delta x}\right)$$

**`EasingRamp`** joins two arcs of a circle with their common tangent. Its radius $r$ follows from the height $h$, the duration $d$ and `curvature` $c$:

$$r = c\, \frac{d}{2} \quad (|h| > d), \qquad r = c \left(\frac{d^2}{4\, |h|} + \frac{|h|}{4}\right) \quad (|h| \le d)$$

{{figure easing-ramp | Ramp that begins at 0 s and has a duration of 10 s. Dashed: without rounding. The figure uses the equations of the class.}}

**The other blocks,** with the time $t_0$ (`startTime`) and the offset $y_0$ (`offset`):

| Block | Output |
| --- | --- |
| `Easing` | From $y_0$ + `neg` to $y_0$ + `pos`, between $t_0$ and $t_0$ + 2 `dt`, in the shape of the function `Easing` |
| `ExponentialDecay` | $y = y_0 \left(f + (1 - f)\, e^{-\lambda (t - t_0)}\right)$ from $t_0$ on, $y_0$ before; $f$ is `frac` |
| `PulseSine` | $y = y_0 + A \sin(2 \pi f_s (t - t_0) + \varphi)$ from $t_0$ on where the sine is positive, otherwise $y_0$; $f_s$ is `f`, $A$ is `amplitude`, $\varphi$ is `phase` |
| `LinearDependency` | $y = k_0 (k_1 u_1 + k_2 u_2)$ |
| `ShapeFactor` | $y_i = u\, (s_i + \Delta s_i)$ with the shares $s_i$ (`SF_start`) and their change $\Delta s_i$ (`dSF`) |
| `IntegratorWithReset` | $dy/dt = k\, u$, and $y$ = `y_reset` or the signal `y_reset_in` when `trigger` becomes true |

## Assumptions and limits

| Case | What happens |
| --- | --- |
| `ShapeFactor`: shares that do not add up to 1 within 1e-10 | The run stops with a message |
| `EasingRamp`: `curvature` of 1 or more | The run stops with a message, except with `use_RampSlope = true`, where the arcs then meet in the middle, or at exactly 1 with a height below the duration |
| `EasingRamp`: height of 0, or duration of 0 | A constant, or a step |
| `SmoothTransition`: `deltax` of 0 | The run fails |
| `Easing` with the shapes `Back` or `Elastic` | The signal goes beyond both end values. Do not use them for a value with a limit, such as a valve opening |
| `IntegratorWithReset`: `trigger` true at the start | No reset. It acts only when `trigger` changes to true |

## Use

- **Center the transition.** `SmoothTransition` switches around $x = 0$. To switch at 500 K with a half width of 10 K, connect the temperature minus 500 and set `deltax = 10`.
- **`dt` of `Easing` is half of the duration.** A step of 10 s needs `dt = 5`.
- **Large signals in `EasingRamp`.** For a power of 1e6 W in 10 s the corners are so sharp that they do not help the solver, and the straight part is $1/(1 - c)$ times as steep as $h/d$: twice with the default. Make a ramp of height 1 and multiply it, as in the example.
- **`use_RampSlope = true`** keeps the slope $h/d$. The rise then begins before `startTime` and ends later by the same time.
- **`offset` of `ExponentialDecay` is the start value,** not a value that is added. The half-life is $\ln 2/\lambda$.
- **Shares of `ShapeFactor`:** divide rounded numbers by their sum. The elements of `dSF` have to add up to 0.
- **Integrator:** `reset` selects where the new value comes from. The default is no reset, and then the block has no input `trigger`.

## Example

The power of a heater doubles smoothly between 10 and 70 s and is split over four volumes. At 70 s the count of the energy starts again.

{{code signal-blocks.mo}}

The outer volumes get 12.5 kW at first and 25 kW at the end, the inner ones three times as much. The energy reaches 10 MJ at 70 s and is 6 MJ at the end, 30 s at 200 kW.
