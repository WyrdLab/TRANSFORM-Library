---
title: Displays for the diagram
class: TRANSFORM.Utilities.Visualizers.DynamicGraph
kind: component
summary: These models show values of a run in the diagram of a model, as a graph, a bar, a number, a profile, a color or a dot on a picture. One of them is a field to type a number.
limit: The graph and the two maps with a trace make the solver stop at every point of their curve. That costs time and can change the results of the model slightly.
scope:
  code: Numbers that the pictures are drawn from
none:
not_applicable:
  calculation: The displays scale numbers. Nothing is divided in space or time.
  validation: The displays show numbers. There is nothing to measure.
checks:
- kind: code
  what: "Points of a graph that begins below its scale, and of one that begins at 0.3 s (`DynamicGraph`)"
  reference: Sum of the points, each times its place, by hand
  test: TRANSFORMTest.Utilities.Visualizers.Traces_Points
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: utilities-and-sensors
- kind: code
  what: "Points of the traces on maps with one dot and with two dots"
  reference: The same
  test: TRANSFORMTest.Utilities.Visualizers.Traces_Points
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  page: utilities-and-sensors
- kind: code
  what: "Position on the scale of bars, also with a value outside the scale and with a scale upside down"
  reference: By hand
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Values
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[10]"]
  page: utilities-and-sensors
- kind: code
  what: "Numbers of two fields (`displayReal`)"
  reference: By hand
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Values
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: utilities-and-sensors
- kind: code
  what: "Points of one and of two curves in a frame, also with axes upside down"
  reference: By hand
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Values
  vars: ["unitTests.x[5]", "unitTests.x[6]", "unitTests.x[12]", "unitTests.x[13]", "unitTests.x[14]", "unitTests.x[15]"]
  page: utilities-and-sensors
- kind: code
  what: "Sum of the grays of two values on a map of six colors, one of them above the range (`IconColorMap_1D`)"
  reference: By hand
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Values
  vars: ["unitTests.x[7]"]
  page: utilities-and-sensors
- kind: code
  what: "Horizontal position of one dot, and sum of both positions of a second dot with its own scale, on linear axes"
  reference: By hand
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Values
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  page: utilities-and-sensors
- kind: code
  what: "Dots on a map with logarithmic axes, as a fraction of the axis"
  reference: Logarithms by hand
  test: TRANSFORMTest.Utilities.UnitTests_PlotMap_Grashof
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]"]
  unit: "of the axis"
  page: utilities-and-sensors
- kind: code
  what: "Dots on logarithmic axes whose value falls to 0 on an axis that starts above 0, or below -1 on an x-axis that starts at 0"
  reference: "Logarithms by hand"
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Limits
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: utilities-and-sensors
- kind: code
  what: "Color of a value on a scale upside down, and on one with equal ends (`IconColorMap`)"
  reference: "Rows of the table, by hand"
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Limits
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  unit: " "
  page: utilities-and-sensors
not_covered: |
  - How the pictures look on the screen, in any tool.
  - `NumericInputIO` and the filter of `DynamicGraph`.
---
## Choosing

| Case | Class |
| --- | --- |
| One variable over time | `DynamicGraph` |
| Level, share or load | `Outputs.Bar` |
| A number with its unit | `displayReal` |
| Profile along a pipe or a wall | `Outputs.SpatialPlot` |
| Two profiles, such as both sides of a heat exchanger | `Outputs.SpatialPlot2` |
| State as a dot on a picture, such as a map of flow regimes | `PlotMap.PlotMap_2D`, for two dots `PlotMap_2D_2points` |
| The same with the path of the dot | `PlotMap_2D_withTrace`, `PlotMap_2D_2points_withTrace` |
| Color of a component of your own that follows a variable | `IconColorMap`, for an array `IconColorMap_1D` |
| Type a number while an interactive simulation runs | `Inputs.NumericInputIO` |

`PlotMap_2D_Example` and `PlotMap_2D_2points_Example` are maps with a picture of the library, to copy. `Outputs.PolyLine` is the bare curve of `SpatialPlot`. `Functions.scalarToColor` picks the color for `IconColorMap`.

## Equations

All displays place a value $u$ on a scale from $u_{min}$ to $u_{max}$ as the fraction

$$s = \frac{u - u_{min}}{u_{max} - u_{min}}$$

A map with `log_scale = {true, true}` uses the logarithm on both axes:

$$s = \frac{\log_{10}(u/u_{min})}{\log_{10}(u_{max}/u_{min})}$$

A logarithmic x-axis that starts at 0 uses $\log_{10}(u + 1)$ in place of $\log_{10} u$. The spacing is then close to a logarithmic one only for values far above 1.

The color is row $1 + \lfloor (n - 1)\, s \rfloor$ of a table with $n$ colors (`n_colors`).

{{figure rod-displays | The displays of the example below at any time of the run. The scales go from 300 to 400 K. The circle stands for an icon that uses the color. The figure uses the exact solution of the example and the equations of the classes.}}

## Assumptions and limits

| Case | What happens |
| --- | --- |
| Value outside the scale | Graph, bar and color stay at the end of the scale and do not show it. Points of `SpatialPlot` and dots of a map go outside the frame. |
| `min` larger than `max` | Bar and `SpatialPlot`: the picture is upside down. Color: the table runs from its last color to its first. `DynamicGraph` and the maps stop the run with a message. |
| Both ends equal | Bar, `SpatialPlot` and color count as at the low end. `DynamicGraph` and the maps stop the run with a message. |
| Logarithmic axis, value too small for a logarithm | The dot is far to the left of the picture, or far below it |
| Logarithmic y-axis that starts at 0, or x-axis that starts at -1 or below | The run stops with a message |
| Before the start of the graph | The curve is empty |

No equation of the model reads a display, so the others do not change a result. Whether a picture moves during a run, or only shows a result at a chosen time, depends on the tool.

## Use

- **The scale does not follow the values.** Set both ends of each axis.
- **Units:** the displays show the number as it is given, and a variable of a model is in SI units. For degrees Celsius subtract 273.15. A `unitLabel` is only text.
- **`SpatialPlot2`:** each curve has its own axes, written in its color. Set both pairs alike to compare the curves by eye.
- **Time in `DynamicGraph`:** set `t_end` to the end of the run. The default is 1 s. The curve has a point every `dt`, by default a hundredth of the time shown, and ends one interval before the present time.
- **`tau` of `DynamicGraph`** smooths the curve with a time constant of 0.01 s by default. This adds a state to the model. Set `tau = 0` for the variable itself.
- **Traces of the maps:** `plotControl` chooses between `f`, by default one point per second, and `dt`. The other of the two has no effect.
- **Results that count:** leave out the graph and the traces, or give them few points. The solver goes on stopping after `t_end`.
- **`Outputs.Bar`** has a connector `Value`. With `hideConnector = true` it shows `input_Value` in its place.
- **Map with your own picture:** extend `PlotMap_2D`, set `imageName`, the corners `lowerLeft` and `upperRight` of the axes in the picture (0 to 100 over its width and height) and the values `x_scale` and `y_scale` at these corners. The yellow dots then lie on the corners. Set `showAnchors = false` when they do.
- **`IconColorMap` changes nothing by itself.** Extend it in your component and use `dynColor` in the icon.
- **`NumericInputIO`:** write `Value(start = 5) = 5` for the same number in both tools. Dymola ignores a binding alone and keeps the start value. OpenModelica needs a binding or an equation.

## Example

A rod of 1 m warms up, most in the middle. Drag the displays to a free place in the diagram.

{{code visualizers.mo}}

At 100 s the middle has 379.5 K. The bar is filled to 79 % (`bar.unScaled`), the number is 106.3 degC, and the last point of the graph lies at 79 % of its height.
