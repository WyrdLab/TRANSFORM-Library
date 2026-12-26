---
title: Choosing a mathematical function or a tool
class: TRANSFORM.Math
kind: package
group: Tools
summary: This group holds functions for your own equations, and small components that check, display or convert values. Most readers need it only when they write a model of their own.
---
## Choosing

**Look in the Modelica Standard Library first.** It has sine, matrix functions and tables. The functions here fill gaps in it.

| Case | Take | Reason |
| --- | --- | --- |
| Change from one law to another | [`spliceTanh`](../Math/spliceTanh.html) | No jump for the solver |
| Larger or smaller one of two values | [`smoothMax_exponential`](../Math/spliceTanh.html) and others | No corner; near equal values slightly above the larger |
| Flow from a pressure difference around zero | [`regRoot_cinterp`](../Math/spliceTanh.html) | The slope of the root stays finite |
| Smooth step with a choice of shapes | [`Sine.easeInOut`](../Math/Easing/Sine/easeInOut.html) | Nine families of shapes |
| Smooth curve through data points | [`cspline`](../Math/cubicHermiteSpline.html) | Slopes from `splineDerivatives` |
| Table of two variables | [`interpolate2D`](../Math/cubicHermiteSpline.html) | Straight lines between the points |
| Start values along a pipe or wall | [`linspace_1D`](../Math/linspace_1D.html) | One value for each volume |
| Root of a cubic equation | [`cubicRoots_SingleReal`](../Math/cubicRoots_Real.html) | A formula, no iteration |
| Bessel or gamma function | [`besselJ`](../Math/besselJ.html) and others | For exact solutions |
| Reynolds number, time constant of a wall | [`ReynoldsNumber`](../Utilities/CharacteristicNumbers/ReynoldsNumber.html) and others | Definitions, without checks |
| Psi, °F or gpm | [Unit conversions](../Units/Conversions/Functions/Temperature_K/to_degC.html) | One package for each quantity |
| Molar mass from a formula | [`CalculateMolarMass`](../PeriodicTable/CalculateMolarMass.html) | For natural elements |
| Stop a run when two values differ | [`AssertEquality`](../Utilities/Diagnostics/AssertEquality.html) | `UnitTests` only records the errors of several values |
| Show a value in the diagram | [`displayReal`](../Utilities/Visualizers/DynamicGraph.html), `DynamicGraph` | A number; a graph costs run time |

### What fits together

- **Functions** go into an equation of your model with their full name, such as `TRANSFORM.Math.spliceTanh(...)`.
- **As a signal:** the blocks [`SmoothTransition`](../Blocks/SmoothTransition.html) and `Easing` do the same for a line in the diagram, and `Units.Conversions.Models.Conversion` converts a signal.
- **Display:** give `displayReal` the value and its unit as a text, for example `val = pipe.mediums[1].p/1e5` and `unitLabel = "bar"`.

### Not in this group

Correlations are with the [closure models](overview-closures.html) and the [heat transfer correlations](overview-correlations.html). Tables as components are among the [blocks](../Blocks/DataTable.html).
