---
title: Smooth transitions, limits and powers
class: TRANSFORM.Math.spliceTanh
kind: function
summary: These functions replace a jump or a corner in an equation by a smooth curve. They change from one law to another, give a smooth maximum or minimum of two values, and keep the slope of a root finite at zero.
limit: Inside the transition the result is only a smooth join, not a physical law. Make the transition narrower than the range you care about.
scope:
  code: Steps, maximum and minimum, powers, curve between two points
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
  validation: The functions are mathematics. There is nothing to measure.
checks:
- kind: code
  what: "`spliceTanh` from one straight line to another, inside and outside the transition"
  reference: Equation of this page, calculated outside Modelica
  test: TRANSFORMTest.Math.Splice_Curves
  vars: ["unitTests.x[11]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "`smoothing_cosN` and `spliceCosN` with `n` from 1 to 4, inside and outside the step"
  reference: Numerical integral of the power of the cosine
  test: TRANSFORMTest.Math.Splice_Curves
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Derivative in time of `smoothing_cosN` with `n = 4` and of `spliceCosN` with `n = 1`"
  reference: Power of the cosine
  test: TRANSFORMTest.Math.Splice_Curves
  vars: ["unitTests.x[9]", "unitTests.x[10]"]
  unit: "1/s"
  page: mathematical-functions
- kind: code
  what: "Sum of `spliceSigmoid` and a falling `sigmoid`"
  reference: Logistic function, calculated outside Modelica
  test: TRANSFORMTest.Math.Splice_Curves
  vars: ["unitTests.x[12]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "`smoothMax_exponential` of two crossing lines, also with 2000 added to both"
  reference: Equation of this page, calculated outside Modelica
  test: TRANSFORMTest.Math.SmoothMinMax_Crossing
  vars: ["unitTests.x[1]", "unitTests.x[3]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "`smoothMax_exponential` without the 2000: derivative in time, with a width that grows"
  reference: Difference quotients of the reference values
  test: TRANSFORMTest.Math.SmoothMinMax_Crossing
  vars: ["unitTests.x[2]"]
  unit: "1/s"
  page: mathematical-functions
- kind: code
  what: "`smoothMax_splice` and the four forms of the smooth minimum for the same lines (the polynomial ones with twice the width, the exponential one with 2000 taken off), and `clamp`"
  reference: Equations of this page, calculated outside Modelica
  test: TRANSFORMTest.Math.SmoothMinMax_Crossing
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Powers 0.5, 0.7 and 2 of both signs, inside and outside the cubic (`regRoot_cinterp`, `regExponent_cinterp`)"
  reference: Power, and cubic from its end values and slopes
  test: TRANSFORMTest.Math.Interpolation_Regularization
  vars: ["unitTests.x[1]", "unitTests.x[3]", "unitTests.x[5]"]
  page: mathematical-functions
- kind: code
  what: "The same: derivative in time of the powers 0.5 and 0.7, also at zero"
  reference: Derivative of the power and of the cubic
  test: TRANSFORMTest.Math.Interpolation_Regularization
  vars: ["unitTests.x[2]", "unitTests.x[4]"]
  page: mathematical-functions
- kind: code
  what: "`regFun3` as one cubic, as two cubics with a line, and falling"
  reference: Cubics from their end values and slopes. The slope of the line follows the rule of the function.
  test: TRANSFORMTest.Math.RegFun3_PerformanceCurve
  vars: ["unitTests.x[1]", "unitTests.x[3]", "unitTests.x[6]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "`regFun3` with equal slopes at both points, flatter and steeper than the line between them, and with a slope that falls all the way"
  reference: "Cubics from their end values and slopes. The slope of the line follows the rule of the function."
  test: TRANSFORMTest.Math.RegFun3_Slopes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[5]", "unitTests.x[6]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Derivative in time of `sigmoid`, in the step"
  reference: "Derivative by hand"
  test: TRANSFORMTest.Math.Derivatives_Joints
  vars: ["unitTests.x[2]"]
  unit: "1/s"
  page: mathematical-functions
- kind: code
  what: "Derivative in time of the smooth maximum and minimum `quadratic` and `cubic`, from equal values on"
  reference: "Derivative by hand"
  test: TRANSFORMTest.Math.Derivatives_Joints
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  unit: "1/s"
  page: mathematical-functions
- kind: code
  what: "Power 4.5, also near zero (`regExponent_cinterp`)"
  reference: "By hand"
  test: TRANSFORMTest.Math.Derivatives_Joints
  vars: ["unitTests.x[7]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "The same: derivative in time"
  reference: "Derivative by hand"
  test: TRANSFORMTest.Math.Derivatives_Joints
  vars: ["unitTests.x[8]"]
  unit: "1/s"
  page: mathematical-functions
not_covered: |
  - `regStep`, and the values of `smoothMax_quadratic` and `smoothMax_cubic`.
  - The derivative of `spliceTanh`, and derivatives above the first.
  - The slope that `regFun3` chooses for its straight line: the source leaves it open, and the test only locks it against change.
references:
- {key: Richter2008, text: "C. Richter. *Proposal of New Object-Oriented Equation-Based Model Libraries for Thermodynamic Systems.* Dissertation, Technical University of Braunschweig, 2008."}
- {key: Gasparo1991, text: "M. G. Gasparo, R. Morandi. *Piecewise cubic monotone interpolation with assigned slopes.* Computing 46, 355-365, 1991."}
- {key: Quilez, text: "I. Quilez. *Smooth minimum.* [iquilezles.org](http://iquilezles.org/www/articles/smin/smin.htm)"}
---
## Choosing

| Case | Function |
| --- | --- |
| From one law to another within a given width | `spliceTanh`; `regStep` and `spliceCosN` do the same with other shapes |
| From one law to another with a given steepness | `spliceSigmoid` |
| Only the step itself | `sigmoid` from 0 to 1; `smoothing_cosN` from 1 to 0 |
| Larger or smaller one of two values | `smoothMax_...`, `smoothMin_...` with the endings `exponential`, `quadratic`, `cubic` and `splice` |
| Hard limits on a value, with corners | `clamp` |
| Flow from a pressure difference that changes its sign | `regRoot_cinterp` for the square root, `regExponent_cinterp` for another power above 0 |
| Curve between two points with given slopes that only rises or only falls | `regFun3` |

The functions that end in `_der` are derivatives. Tools use them by themselves.

## Equations

### Change from one law to another

$y$ goes from `neg` to `pos` with a step $\sigma$ from 0 to 1. `x` is 0 in the middle of the change.

$$y = y_{neg} + (y_{pos} - y_{neg})\, \sigma(x)$$

| Function | Step $\sigma$ | Width |
| --- | --- | --- |
| `spliceTanh` | $\frac12 \left(1 + \tanh \tan \frac{\pi x}{2 \Delta x}\right)$ | From $-\Delta x$ to $\Delta x$ |
| `regStep` | $\frac12 + \frac14 \left(3 s - s^3\right)$, $s = x/\Delta x$ | From $-\Delta x$ to $\Delta x$ |
| `spliceCosN` | Its slope follows $\cos^n(\pi x/\Delta x)$ [Richter2008] | From $-\Delta x/2$ to $\Delta x/2$ |
| `spliceSigmoid` | $1/(1 + e^{-k x})$ | Complete at $\pm 20.7/k$ |

$\Delta x$ is `deltax`.

### Maximum and minimum

With $h = \max(dx - \lvert x_1 - x_2 \rvert, 0)$ [Quilez]:

| Ending | Maximum | Above the larger value where both are equal |
| --- | --- | --- |
| `exponential` | $\frac{dx}{4} \ln\left(e^{4 x_1/dx} + e^{4 x_2/dx}\right)$ | $0.173\, dx$ |
| `quadratic` | $\max(x_1, x_2) + h^2/(4\, dx)$ | $dx/4$ |
| `cubic` | $\max(x_1, x_2) + h^3/(6\, dx^2)$ | $dx/6$ |
| `splice` | Change from $x_2$ to $x_1$ by `spliceTanh` | 0 |

The minimum is $-\max(-x_1, -x_2)$, so it lies below by the same amount.

### Power with a finite slope at zero

`regExponent_cinterp` is $\operatorname{sign}(x) \lvert x \rvert^z$ outside $\pm \Delta x$. Inside, for $z \le 3$, it is a cubic with the same value and slope at $\pm \Delta x$:

$$y = \left(\frac{3 - z}{2}\, \Delta x^{z - 1} + \frac{z - 1}{2}\, \Delta x^{z - 3}\, x^2\right) x$$

`regRoot_cinterp` is the case $z = 1/2$. Its slope at zero is $1.25/\sqrt{\Delta x}$. With $z > 3$ the power itself is flat enough at zero and is used everywhere.

### Curve between two points

`regFun3` is one cubic where this only rises or only falls and has no nearly flat part. Otherwise it is a cubic, a straight line and a second cubic [Gasparo1991]. [`cubicHermiteSpline`](cubicHermiteSpline.html) is always one cubic and can go beyond.

## Assumptions and limits

- **Both laws are calculated everywhere.** `neg` and `pos` need a finite value for every `x`, also far outside their own range.
- **Laws that are far apart** at the middle of the change can make the result fall and rise again, although each law alone only rises.
- **Widths must be greater than zero.** The functions do not check it. Only `regStep`, `spliceTanh` and the ending `splice` take 0. The first two then jump, the last is the plain maximum or minimum.
- **Constant inputs.** Keep `deltax` of the two powers and `z` constant in time: their derivatives leave them out.
- **`smoothMax_exponential` is never exact:** at a distance of `dx` it is still 0.5 % of `dx` too high. `smoothMax_splice` lies below the larger value beside the crossing. The minimum has the same errors with the opposite sign.
- **`spliceCosN` and `smoothing_cosN`** take `n` from 1 to 4; another value stops the run with a message. The first `n` derivatives are continuous.
- **`regFun3`** needs `x1 < x2` and an `x` between them. Two equal values give a constant, whatever the slopes. It stops the run with a message when the two slopes have opposite signs. With slopes that both point against the direction from the first point to the second the curve goes beyond the two values, without a message.

## Use

### Steps

{{figure smooth-steps | The four steps with the same width, and the input that gives this width. The figure uses the equations of the functions.}}

- **`x` is the distance from the middle** of the change, for example `Re - 3150`, and `deltax` has its unit. The default `deltax = 1` of `spliceTanh`, `1e-5` of `regStep` and `k = 100` of `spliceSigmoid` fit few cases: always set them.
- **`deltax` is half the width** in `spliceTanh` and `regStep`, and the whole width in `spliceCosN` and `smoothing_cosN`.

### Maximum

{{figure smooth-maximum | Smooth maximum of two crossing lines. The gray band is where the values are closer than dx. The figure uses the equations of the functions.}}

- **Limit that must not be passed:** a smooth maximum lies above both values, so it keeps a value above a lower limit. A smooth minimum keeps it below an upper limit. The ending `splice` does neither.

### Powers

- **Choose `deltax` well below the values that matter.** At half of `deltax` the cubic of the square root gives 0.84 of the root, at a tenth of it 0.39.

## Example

A friction factor changes from the laminar to the turbulent law between Reynolds numbers of 2300 and 4000. A second equation calculates a flow that stops and turns around.

{{code smooth-transitions.mo}}

At a Reynolds number of 3150, halfway, `f` is 0.0313, the mean of 0.0203 and 0.0422. The flow goes from 2 kg/s through zero to -2 kg/s.
