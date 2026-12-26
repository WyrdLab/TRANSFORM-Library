---
title: Pipe friction without a volume
class: TRANSFORM.Fluid.FittingsAndResistances.PipeLoss
kind: component
summary: This model calculates the friction and the loss of fittings of a straight pipe with a round or another cross section, without a fluid volume. The class is under construction; any release may change or remove it.
limit: "The weight of the fluid column is not included. A vertical pipe has the same pressure drop as a level one, except for a small term from the density difference between its ends."
scope:
  code: Laminar friction in four sections, turbulent friction in two, losses of fittings
  validation: No measurement compared yet
not_applicable:
  calculation: The model has one friction factor for the whole pipe. It is not divided in space.
none:
  validation: No measured pressure drop has been compared yet. The friction factor of the turbulent flow is a fit to a published formula.
checks:
- kind: code
  what: "Laminar pressure drop in a slot of 20 x 2 mm"
  reference: Exact solution of the flow in the section
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_Shapes
  vars: ["unitTests.x[4]"]
  page: fitting-losses
- kind: code
  what: "Laminar pressure drop in a sector of a circle of 60°, forward and backward"
  reference: Exact solution of the flow in the section
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_OtherShapes
  vars: ["unitTests.x[5]"]
  page: fitting-losses
- kind: code
  what: "Laminar pressure drop in an ellipse of 8 x 20 mm and in a section with all sizes and factors given, forward and backward"
  reference: "Exact solution of the flow in the ellipse; for the given section the formula with its given factor"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_OtherShapes
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: fitting-losses
- kind: code
  what: "Turbulent pressure drop in a round pipe of 20 mm with a correction factor of 2, both directions"
  reference: Twice the friction with the factor of Colebrook, calculated outside Modelica
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_Shapes
  vars: ["unitTests.x[7]"]
  page: fitting-losses
- kind: code
  what: "Turbulent pressure drop in the slot of 20 x 2 mm"
  reference: Friction factor of Colebrook times the factor of the shape from the table
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_Shapes
  vars: ["unitTests.x[6]"]
  page: fitting-losses
- kind: code
  what: "Loss of a fitting with different coefficients for the two directions, water at 1 kg/s through 50 mm"
  reference: "$K\\,\\dot m^2/(2\\rho A^2)$ by hand"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.PipeLoss_MinorLoss
  vars: ["unitTests.x[1]"]
  page: fitting-losses
not_covered: |
  - Measurements of a pressure drop.
  - The turbulent factors of the shapes: they come from one handbook table without a second source.
  - The flow between laminar and turbulent, two-phase flow, and gas with a large pressure drop.
  - The term with the density difference in a whole circuit. A test checks only its formula.
references:
- {key: Swamee1976, text: "P. K. Swamee, A. K. Jain. *Explicit equations for pipe-flow problems.* Journal of the Hydraulics Division, ASCE 102(5), 657-664, 1976."}
- {key: Idelchik2007, text: "I. E. Idelchik, A. S. Ginevskiy. *Handbook of Hydraulic Resistance.* Begell House, 2007. Diagrams 2.6 and 2.8."}
---
## Equations

The pressure at `port_a` minus that at `port_b` is

$$\Delta p = \Delta p_f + \Delta p_K - g_n\, \Delta z\, (\rho_b - \rho_a)$$

Friction, with the mass flow $\dot m$, the length $L$ (`dlength`), the flow area $A$ and the hydraulic diameter $D = 4A/P$ from the wetted perimeter $P$:

$$\Delta p_f = c\, k\, f\, \frac{L}{D}\, \frac{\dot m\, |\dot m|}{2\, \rho\, A^2}, \qquad Re = \frac{|\dot m|\, D}{A\, \mu}$$

- $f$ is the friction factor of a round pipe: $64/Re$ below `Re_lam` and the equation of [Swamee1976] above `Re_turb`. Between them, the laminar and the turbulent friction, each with its own $k$ and $c$, pass smoothly from one to the other.
- $k$ corrects for the shape of the section, with one value for laminar and one for turbulent flow. It is 1 for a round pipe.
- $c$ is your own correction factor `CFs`, also with a laminar and a turbulent value.
- $\rho$ and $\mu$ are density and viscosity of the fluid.

Loss of fittings, with `K_ab` for flow from `port_a` to `port_b` and `K_ba` for flow back:

$$\Delta p_K = \pm K\, \frac{\dot m^2}{2\, \rho\, A^2}$$

The last term holds the height $\Delta z$ of `port_b` above `port_a`, gravity $g_n$, and the densities $\rho_a$ and $\rho_b$ of the fluid that waits at the two ports.

## Assumptions and limits

- **No weight of the fluid.** For cold water that flows 10 m up, the model gives only the friction. The real pressure drop is 97 900 Pa larger.
- **Density term.** It drives a flow from a warm lower vessel to a cold upper one, for port pressures that are given without the weight of the fluid. In a closed loop with a rising and a falling `PipeLoss` it acts in both, and the loop gets twice the real driving pressure. Between water of 80 and 40 °C with a height of 5 m, that is 2002 Pa instead of 1001 Pa.
- **Developed flow.** The larger friction near the entrance is not included.
- **Constant properties along the pipe.** Density and viscosity are those of the fluid at the port with the higher pressure. Use a pipe with volumes for a gas with a large pressure drop.
- **No heat.** The fluid passes with the same enthalpy.

## Use

- **Another class for a vertical path.** Use the [pipe](../Pipes/GenericPipe_MultiTransferSurface.html), which includes the weight of the fluid and is not under construction. Or keep `PipeLoss` level (height change `dheight` of its geometry 0, the default) and put an [elevation change](ElevationChange.html) in series.
- **Shape.** Choose `Geometry`, and give its sizes there: circle, ring, rectangle, triangle, trapezoid, ellipse, sector of a circle, or a section with all values given (`Generic`). For `Generic`, enter `dimension` = 4 `crossArea`/`perimeter` yourself. The factors of the rectangle and the triangle are those of [Idelchik2007].
- **Length.** The default of `dlength` is 1 m and that of the diameter 10 mm. Set both.
- **Roughness** is part of the geometry too. Its default is 0.025 mm.

## Example

Oil flows at 0.5 kg/s through a level tube of 25 mm and 3 m. The coefficients of the two fittings at its ends, 0.5 and 1.0, add up to 1.5.

{{code pipe-loss.mo}}

The friction takes 1690 Pa and the fittings 780 Pa, together 2470 Pa, at a Reynolds number of 24 400.

## Implementation

- **At rest.** Friction is calculated with $f\,Re^2$, which has a value at zero flow.
- **Reversal.** The sign of the losses changes without an event.
