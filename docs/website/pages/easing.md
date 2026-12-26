---
title: Smooth steps of different shapes (easing)
class: TRANSFORM.Math.Easing.Sine.easeInOut
kind: function
summary: These 27 functions change a value from `neg` to `pos` within a given width. Nine families of shapes each come in three kinds, gentle at the start, at the end, or at both.
limit: The families Back and Elastic go beyond the two values. Do not use them for a quantity with a limit, such as a valve opening.
scope:
  code: All 27 functions, three to four places in each step
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
  validation: The functions are shapes. There is nothing to measure.
checks:
- kind: code
  what: "Sum of three steps from -3 to 2 that follow one another, `easeIn`, `easeOut` and `easeInOut`, at ten times: Sine, Quad, Cubic, Quart, Quint and Circ"
  reference: Published curves [Easings], calculated outside Modelica
  test: TRANSFORMTest.Math.Easing_Curves
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[7]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "The same for Expo, Back and Elastic"
  reference: Equations of this page, which differ from the published curves, calculated outside Modelica
  test: TRANSFORMTest.Math.Easing_Curves
  vars: ["unitTests.x[6]", "unitTests.x[8]", "unitTests.x[9]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Close to the steep end of Circ, `easeIn` and `easeOut`: distance from the end value at 5·10⁻¹⁰ of half the width from it"
  reference: Equation of a circle, by hand
  test: TRANSFORMTest.Math.Easing_CircleEnds
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  scale: 1.0e-5
  unit: " "
  page: mathematical-functions
not_covered: |
  - Derivatives of the functions. The ends of a step, except for Circ.
references:
- {key: Easings, text: "A. Sitnik, I. Solovev. *Easing Functions Cheat Sheet.* [easings.net](https://easings.net)"}
---
## Choosing

| Case | Function |
| --- | --- |
| A valve, a speed or a flow moves from one value to another | `Sine.easeInOut` |
| Starts gently, ends at full slope | `easeIn` |
| Starts at full slope, ends gently | `easeOut` |
| Gentle at both ends | `easeInOut` |
| Longer rest at the ends and a steeper middle | `Quad`, `Cubic`, `Quart`, `Quint`, in this order. `Expo` is steeper still, but leaves the ends sooner than `Quint`. |
| Circular arc | `Circ`. Its slope has no limit at the steepest place. |
| Runs past the end and comes back | `Back` |
| Swings before it settles | `Elastic` |
| As a signal that starts at a given time | The block `TRANSFORM.Blocks.Sources.Easing`, which takes one of these functions |

To join two laws inside an equation, see also the [smooth transitions](../../spliceTanh.html).

## Equations

The progress $s$ goes from 0 to 1 while `x` goes from $-\Delta x$ to $\Delta x$ (`deltax`). Outside, the result is constant.

$$s = \frac12 \left(\frac{x}{\Delta x} + 1\right), \qquad y = y_{neg} + (y_{pos} - y_{neg})\, e(s)$$

Each family has a shape $f$ with $f(0) = 0$ and $f(1) = 1$:

| Kind | $e(s)$ |
| --- | --- |
| `easeIn` | $f(s)$ |
| `easeOut` | $1 - f(1 - s)$ |
| `easeInOut` | $\frac12 f(2 s)$ up to $s = \frac12$, then $1 - \frac12 f(2 - 2 s)$ |

| Family | $f(s)$ | Goes beyond `neg` or `pos`: `easeIn` and `easeOut`; `easeInOut` |
| --- | --- | --- |
| Sine | $1 - \cos(\pi s/2)$ | No |
| Quad, Cubic, Quart, Quint | $s^2$, $s^3$, $s^4$, $s^5$ | No |
| Expo | $2^{10 s - 10} - c(s)$ | No |
| Circ | $1 - \sqrt{1 - s^2}$ | No |
| Back | $4 s^3 - 3 s^2$ | 25 %; 12.5 % of the step |
| Elastic | $-2^{10 s - 10} \sin\left((10 s - b)\, 2 \pi/p\right) - c(s)$ | 37 %; 12 % of the step |

For Elastic $b$ is 10.75 and $p$ is 3, in `easeInOut` 11.125 and 4.5. The shapes are those of [Easings], with two differences. The published Expo and Elastic begin with a small jump; the cubic $c(s)$ takes it off, so that value and slope are zero at the gentle end. With $g(s)$ for the first term:

$$c(s) = (1 - s)^2 \left(g(0) + \left(g'(0) + 2 g(0)\right) s\right)$$

Back has the factors 4 and 3 in place of 2.70158 and 1.70158, so it runs further past the end.

## Assumptions and limits

- **Corner at one end.** `easeIn` has a jump in the slope at `x = deltax`, `easeOut` at `x = -deltax`. `easeInOut` has none at its ends.
- **`deltax` is half the width** of the step and must be greater than zero. It is not checked.

## Use

{{figure easing-shapes | Shapes of the 27 functions. The figure uses the equations of the functions.}}

- **`x` is the distance from the middle of the step.** For a change that begins at the time `t_begin` and takes `duration`, set `x = time - t_begin - duration/2` and `deltax = duration/2`, as in the example.
- **Steepest slope.** With `Sine.easeInOut` it is $\frac{\pi}{4}$ times the step over `deltax`, reached in the middle. Compare it with what a pump or a valve can do.
- **As a function that the user can choose,** extend or constrain by `TRANSFORM.Math.Easing.PartialEasing`; all 27 functions have the same inputs.

## Example

A mass flow rate is reduced from 10 to 4 kg/s between 20 and 40 s.

{{code easing.mo}}

After 25 s the flow is 9.12 kg/s and after 30 s 7 kg/s. The steepest slope, at 30 s, is -0.471 kg/s².
