---
title: Pipe bends
class: TRANSFORM.Fluid.FittingsAndResistances.Elbow
kind: correlation
summary: These classes calculate the pressure loss of a round pipe that changes its direction, either in a smooth bend or at one sharp joint. They take the angle, the flow and, for the smooth bend, its radius and roughness.
limit: For developed turbulent flow. In laminar flow, below a Reynolds number of about 2300, the models still give a loss, without a warning.
scope:
  code: Two smooth bends and two miter joints, turbulent water
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate a formula. Nothing is divided in space or time.
none:
  validation: No measured loss of a bend has been compared yet. Compare the coefficient with data of your fitting if the bends make up a large part of the pressure loss of your circuit.
checks:
- kind: code
  what: "Pressure drop of a smooth bend of 75° with a radius of 2.5 diameters and a relative roughness of 0.001, water forward and backward, Reynolds numbers of 10 000 to 92 000"
  reference: Equation of the source, calculated outside Modelica [Rennels2012]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Cones_Plates
  vars: ["unitTests.x[1]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of a miter joint of 60°, same flows"
  reference: Equation of the source, calculated outside Modelica [Rennels2012]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Cones_Plates
  vars: ["unitTests.x[2]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of a miter joint of 0.7 rad that is entered with a negative angle, water of 320 K forward and 290 K backward"
  reference: Equation of the source, by hand [Rennels2012]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Wye_Angles
  vars: ["unitTests.x[1]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of a smooth bend of 1.3 rad with a negative angle, a radius of 2 diameters and a rough wall, same flows, `Re_lam` equal to `Re_turb`"
  reference: Equation of the source, by hand [Rennels2012]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Wye_Angles
  vars: ["unitTests.x[2]"]
  page: fitting-losses
not_covered: |
  - Measurements of a bend.
  - Other angles than those listed, smooth bends with another radius or roughness, laminar flow, and the change from laminar to turbulent flow.
  - Two fittings close to each other.
references:
- {key: Rennels2012, text: "D. C. Rennels, H. M. Hudson. *Pipe Flow: A Practical and Comprehensive Guide.* Wiley, 2012. Smooth pipe bends and miter bends."}
- {key: Swamee1976, text: "P. K. Swamee, A. K. Jain. *Explicit equations for pipe-flow problems.* Journal of the Hydraulics Division, ASCE 102(5), 657-664, 1976."}
---
## Choosing

| Case | Class |
| --- | --- |
| Smooth bend or elbow as a component with two fluid ports | `Elbow` |
| Two straight pipes that meet at one sharp joint, as a component | `MiterBend` |
| The coefficient of a smooth bend alone, for a pipe model or a model of your own | `K_smoothBend` |
| The coefficient of a sharp joint alone | `K_miterBend` |

## Equations

Both components use the velocity in the pipe. $\dot m$ is the mass flow, $\rho$ the density of the fluid and $A$ the cross section of the pipe:

$$\Delta p = K\, \frac{\dot m\, |\dot m|}{2\, \rho\, A^2}$$

**Smooth bend.** $\alpha$ is the angle by which the flow turns (`angle` without its sign), $R$ the radius of the center line (`radius`), $D$ the inner diameter (`dimension`) and $f$ the friction factor of the pipe [Rennels2012]:

$$K = f\, \alpha\, \frac{R}{D} + (0.10 + 2.4\, f)\, \sin\frac{\alpha}{2} + \frac{6.6\, f \left( \sqrt{\sin(\alpha/2)} + \sin(\alpha/2) \right)}{(R/D)^{4 \alpha/\pi}}$$

The three terms stand for the friction along the arc, the turning of the flow and the secondary flow across the pipe. $\alpha$ is in radians. $f$ follows from the Reynolds number $4 |\dot m|/(\pi D \mu)$, with the viscosity $\mu$, and from `roughness` by the equation of [Swamee1976]. Below `Re_lam` it is $64/Re$; between `Re_lam` and `Re_turb` it passes smoothly from one to the other.

**Miter joint** [Rennels2012]:

$$K = 0.42 \sin\frac{\alpha}{2} + 2.56 \sin^3\frac{\alpha}{2}$$

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Flow | Turbulent | The smooth bend takes the laminar friction factor in the same formula. The miter joint keeps its coefficient. No warning. |
| Angle of a miter joint | Up to about 150° | The formula goes on, without a warning |
| Radius of a smooth bend | At least half the diameter; a smaller one has no geometry | The formula goes on, without a warning |
| Cross section | Round and constant | Other shapes cannot be entered in `Elbow` and `MiterBend` |

- **Tight bends at low Reynolds numbers.** At a Reynolds number of 5000 and a radius of half the diameter, the formula gives 1.71 for a smooth bend of 90°. That is more than the 1.20 of a sharp joint. Compare such a result with data before you use it.
- **One fitting alone.** The effect of another bend, a valve or a pump close by is not calculated.
- **No height.** A bend that goes up or down has no change of pressure by gravity. Put its height into a neighboring pipe.
- **No volume and no heat.** The fluid passes with the same enthalpy.

## Use

{{figure bend-loss | Smooth bend (drawn to scale) and miter joint of the same angle, for a smooth wall. The figure uses the equations of the two functions.}}

- **Length of the bend.** The coefficient of the smooth bend holds the friction along the arc. Leave the arc out of the length of the neighboring pipes, or it counts twice. A miter joint has no length: count the pipes up to the joint.
- **Angle.** `angle` is the change of direction: 90° for a right angle, 0 for a straight pipe. The sign does not matter. Enter it in radians, or with `Modelica.Units.Conversions.from_deg(90)`.
- **Roughness.** The default 0 is a smooth wall. For a 90° bend with a radius of 1.5 diameters at a Reynolds number of 100 000, a roughness of 0.05 mm in a pipe of 50 mm raises the coefficient from 0.224 to 0.263.
- **In a pipe model.** The loss coefficients `Ks_ab` and `Ks_ba` of the pipe can take the value of `K_smoothBend` or `K_miterBend`. They are arrays along the pipe: set one element for each bend, or the loss counts several times. For `K_smoothBend`, set `Re` to the Reynolds number at your operating point.
- **Direction of flow.** Both components work in both directions with the same coefficient.

## Example

Water of 20 °C flows at 2 kg/s through a pipe of 50 mm, first through a smooth bend of 90° and then through a sharp joint of 90°.

{{code bends.mo}}

The smooth bend has a coefficient of 0.248 and loses 129 Pa. The sharp joint has a coefficient of 1.20 and loses 625 Pa.

## Implementation

- **Properties.** Density and viscosity are those of the fluid at the port with the higher pressure. Within `dp_smooth` around equal pressures the two sides are blended.
- **Reversal.** The sign of the loss changes without an event at zero flow.
