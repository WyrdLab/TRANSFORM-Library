---
title: Curves and tables through given points
class: TRANSFORM.Math.cubicHermiteSpline
kind: function
summary: These functions read a value from a few given points. They join the points with straight lines, with a smooth curve or with a parabola, and one reads a table of two variables.
limit: Outside the points most of these functions go on along a straight line, without a message.
scope:
  code: Smooth curves, parabola, table of two variables, pump curve
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
  validation: The functions are mathematics. There is nothing to measure.
checks:
- kind: code
  what: "Value of a cubic between two points with given slopes, points given from right to left (`cubicHermiteSpline`)"
  reference: Cubic from its end values and slopes, calculated outside Modelica
  test: TRANSFORMTest.Math.Interpolation_Regularization
  vars: ["unitTests.x[6]"]
  page: mathematical-functions
- kind: code
  what: "Value of a smooth curve through four points with given slopes, and beyond both ends (`cspline`)"
  reference: The same for each interval, straight lines outside
  test: TRANSFORMTest.Math.Interpolation_Regularization
  vars: ["unitTests.x[7]"]
  page: mathematical-functions
- kind: code
  what: "The same: derivative in time"
  reference: The same
  test: TRANSFORMTest.Math.Interpolation_Regularization
  vars: ["unitTests.x[8]"]
  page: mathematical-functions
- kind: code
  what: "Flow and head of a pump curve through three points, with slopes from `splineDerivatives`"
  reference: Cubic and affinity laws by hand
  test: TRANSFORMTest.Fluid.Machines.PumpCurve_SplineExample
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: pump-flow-curve-check-valve
- kind: code
  what: "Value from a table of three rows and four columns, inside and outside, with both settings of `useBound` (`interpolate2D`)"
  reference: Straight lines in both directions, by hand
  test: TRANSFORMTest.Math.Tables_Selection
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Places of eight values in an increasing list, written as the digits of two numbers (`findPlace`)"
  reference: Counted by hand
  test: TRANSFORMTest.Math.Tables_Selection
  vars: ["unitTests.x[3]", "unitTests.x[9]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Linear coefficient of the parabola through three points in mixed order (`quadraticCoefficients`)"
  reference: By hand
  test: TRANSFORMTest.Math.Arrays_Sequences
  vars: ["unitTests.x[5]"]
  page: mathematical-functions
- kind: code
  what: "Highest value of a parabola with its vertex between the points, on a point, beyond the last one, and opening upward (`quadraticCurveMaximum`)"
  reference: Vertex of the parabola, by hand
  test: TRANSFORMTest.Fluid.Machines.QuadraticCurve_Maximum
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: pump-efficiency-curves
- kind: code
  what: "Value of a curve of three points while the relative speed goes from 0.9 to -0.2 (`PerformanceCurve`)"
  reference: Cubics and scaled abscissa, calculated outside Modelica
  test: TRANSFORMTest.Math.RegFun3_PerformanceCurve
  vars: ["unitTests.x[8]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "The same: derivative in time"
  reference: Difference quotients of the reference values
  test: TRANSFORMTest.Math.RegFun3_PerformanceCurve
  vars: ["unitTests.x[9]"]
  unit: "1/s"
  page: mathematical-functions
- kind: code
  what: "Parabola with its points in falling order, up to and above the largest abscissa: one that opens upward and is kept at 0 or above, and one that opens downward (`quadraticCurve`)"
  reference: "Parabola and its tangent, by hand"
  test: TRANSFORMTest.Math.Parabola_BesselHighOrder
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "The same function: derivative in time beyond both ends. In OpenModelica only: Dymola does not differentiate the function."
  only: OpenModelica
  reference: "Derivative of the parabola and of its tangents, calculated outside Modelica"
  test: TRANSFORMTest.Math.Parabola_Derivative
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: mathematical-functions
- kind: code
  what: "The same where the value is kept at 0, in OpenModelica"
  only: OpenModelica
  reference: "Zero"
  test: TRANSFORMTest.Math.Parabola_Derivative
  vars: ["unitTests.x[4]"]
  unit: "1/s"
  page: mathematical-functions
not_covered: |
  - `splineDerivatives` where it has to reduce the slopes.
  - `csplineIntegral` by itself.
  - `isMonotonic`, and the messages for points that are not in order.
references:
- {key: Fritsch1980, text: "F. N. Fritsch, R. E. Carlson. *Monotone piecewise cubic interpolation.* SIAM Journal on Numerical Analysis 17, 238-246, 1980. [doi:10.1137/0717021](https://doi.org/10.1137/0717021)"}
---
## Choosing

| Case | Function |
| --- | --- |
| Straight lines between points | `interpolate_wLimit` |
| Table of two variables, straight lines | `interpolate2D` |
| Smooth curve through two or more points | `cspline`, with slopes from `splineDerivatives`; its integral from the first point, `csplineIntegral` |
| Smooth curve between two points with known slopes | `cubicHermiteSpline`; with straight lines outside, `cubicHermiteSplineLinearExtrapolation` |
| Parabola through three points | `quadraticCurve`; its coefficients, `quadraticCoefficients`; its highest value, `quadraticCurveMaximum` |
| Curve of a pump at another speed | `PerformanceCurve`. Tools use `PerformanceCurve_der`, its derivative in time, by themselves. |
| Is a list only rising or only falling? | `isMonotonic` |
| Between which points does a value lie? | `findPlace` |

## Equations

### Cubic between two points

With the values $y_1$, $y_2$ and the slopes $d_1$, $d_2$ at $x_1$ and $x_2$, and $h = x_2 - x_1$, $t = (x - x_1)/h$:

$$y = (2t^3 - 3t^2 + 1)\, y_1 + (t^3 - 2t^2 + t)\, h\, d_1 + (3t^2 - 2t^3)\, y_2 + (t^3 - t^2)\, h\, d_2$$

`cspline` uses this cubic in every interval.

### Slopes from the points

`splineDerivatives` takes the mean of the slopes of the two neighboring intervals, and at the first and the last point the slope of the only interval. With `ensureMonotonicity = true` it then reduces the slopes in an interval of slope $\delta$ where $\sqrt{d_i^2 + d_{i+1}^2} > 3 \lvert \delta \rvert$, so that the curve only rises or only falls [Fritsch1980]. In a flat interval both slopes become zero. It is `true` by default where the values only rise or only fall, and `false` for other values. For those, `true` stops the run with a message.

### Curve at another speed

$$y = f\!\left(\frac{x}{r}\right)$$

$f$ is the curve through the points and $r$ the relative speed `r_N`. Below `delta` $r$ is replaced by $\frac{\delta}{2}(1 + r^2/\delta^2)$, and for a negative speed by $\delta/2$, with $\delta$ = `delta`, so that a stopped pump causes no division by zero.

## Assumptions and limits

| Function | Outside the points |
| --- | --- |
| `cubicHermiteSpline` | The cubic goes on and soon leaves the range of the values |
| `cubicHermiteSplineLinearExtrapolation`, `cspline`, `PerformanceCurve` | Straight line with the slope at the end |
| `interpolate_wLimit`, `interpolate2D` | Straight line of the last interval; with `useBound = true` the value at the edge |
| `quadraticCurve` | Straight line with the slope of the parabola at the end |

- **Order of the points.** The abscissa must increase strictly. `splineDerivatives` checks it. `cubicHermiteSpline` also takes its two points from right to left. `cspline`, `findPlace`, and `PerformanceCurve` with given slopes do not, and give a wrong result. The three functions for a parabola take the points in any order, but no two with the same abscissa.
- **`quadraticCurve` is not less than 0** where the parabola opens upward. It is made for efficiency and power.
- **`PerformanceCurve` scales the abscissa only.** Multiply a head over the flow rate by $r^2$ and a power over the flow rate by $r^3$. This holds for a relative speed from `delta` upward. The function does not describe a pump that turns backward.
- **Constant data.** Keep the points, `d` and `delta` constant in time, and `delta` above zero. The derivatives take only the place to read and the speed as variable.

## Use

{{figure table-curves | Six points and three ways to join them. The figure uses the equations of the functions.}}

- **Smooth or straight?** Between the points, straight lines never leave the range of the values, but their slope jumps at each point. The solver can need more steps at such a corner.
- **Calculate the slopes once,** as a `final parameter`, and hand them to `cspline` or `PerformanceCurve`. Without `d`, `PerformanceCurve` calculates them in every call.
- **Values that rise and fall** get no protection against overshoot, as the figure shows above 1. Add points near the peak if this matters.
- **Order of the inputs:** `cspline` and `PerformanceCurve` take the place to read first, `interpolate_wLimit` and `interpolate2D` after the table.
- **Table of two variables:** `interpolate2D(x, y, data, xi, yi, useBound)`. A row of `data` belongs to one value of `x`, a column to one of `y`.

## Example

A heat transfer coefficient is known at five mass flow rates.

{{code interpolation.mo}}

At 3 kg/s the smooth curve gives 1987.5 W/(m²·K) and the straight line 1950 W/(m²·K). At 8 kg/s, beyond the last point, `alpha` is 3600 and `alpha_line` stays at 3000.
