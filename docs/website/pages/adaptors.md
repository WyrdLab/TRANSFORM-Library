---
title: Changes of flow area
class: TRANSFORM.Fluid.FittingsAndResistances.SharpEdgedAdaptor
kind: correlation
summary: These classes calculate the pressure loss where a pipe becomes wider or narrower, either suddenly or in a cone. The loss depends on the two flow areas, the direction of the flow and the Reynolds number.
limit: The pressure difference between the ports is the loss alone. The change of static pressure that comes from the change of velocity is not included, and in a widening it can be larger than the loss.
scope:
  code: Sudden changes and cones, water in both directions
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate formulas and tables. Nothing is divided in space or time.
none:
  validation: No measured loss has been compared yet beyond the measurements behind the tables and formulas of the two handbooks. Compare the coefficient with data of your fitting if it makes up a large part of the pressure loss of your circuit.
checks:
- kind: code
  what: "Pressure drop from a slot of 100 x 2 mm into a square duct of 10 x 10 mm and back, Reynolds number 1000"
  reference: Table of the source, by hand [Idelchik2007]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SuddenChange_Limits
  vars: ["unitTests.x[1]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop between round pipes of 9.5 and 10 mm, both directions, where the area ratio is above the table"
  reference: Rule of the model, by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SuddenChange_Limits
  vars: ["unitTests.x[4]"]
  page: fitting-losses
- kind: code
  what: "Loss coefficients of a sudden expansion and a sudden contraction at an area ratio of 0.5, Reynolds numbers of 1 to 1000"
  reference: Table of the source, 30/Re and the join between them, by hand [Idelchik2007]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SuddenChange_Limits
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of a cone from 30 to 50 mm with a half angle of 6°, turbulent water in both directions"
  reference: Equations of the source, calculated outside Modelica [Rennels2012]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Cones_Plates
  vars: ["unitTests.x[6]"]
  page: fitting-losses
- kind: code
  what: "Loss coefficients of cones that widen to 2 and 9 times the area and that narrow to half the area, half angles of 5 to 85°, Reynolds number 50 000"
  reference: Equations of the source, calculated outside Modelica [Rennels2012]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Cones_Plates
  vars: ["unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: fitting-losses
- kind: code
  what: "Loss coefficients of a sudden expansion at area ratios of 0.3 and 0.6, Reynolds numbers of 2000 to 4000"
  reference: Table and equation of the source, and the rule of the model that the loss rises, by hand [Idelchik2007]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SuddenChange_Turbulent
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: fitting-losses
- kind: code
  what: "Loss coefficient of a sudden contraction at an area ratio of 0.1, Reynolds numbers of 6000, 7500 and 12 000"
  reference: Table and equation of the source, by hand [Idelchik2007]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SuddenChange_Turbulent
  vars: ["unitTests.x[3]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of a sudden change from 20 mm to 2.5 times the area, 0.6 kg/s of water in both directions"
  reference: Equations of the source, by hand [Idelchik2007]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.SuddenChange_Turbulent
  vars: ["unitTests.x[5]"]
  page: fitting-losses
not_covered: |
  - Measurements of an expansion or a contraction.
  - Data for area ratios above 0.6 at a sudden change.
  - Cones in laminar flow.
  - Two fittings close to each other.
references:
- {key: Idelchik2007, text: "I. E. Idelchik, A. S. Ginevskiy. *Handbook of Hydraulic Resistance.* Begell House, 2007. Diagrams 4.1, 4.9 and 4.10."}
- {key: Idelchik1966, text: "I. E. Idelchik. *Handbook of Hydraulic Resistance: Coefficients of Local Resistance and of Friction.* AEC-tr-6630, U.S. Atomic Energy Commission, 1966. Diagram 4-1."}
- {key: Rennels2012, text: "D. C. Rennels, H. M. Hudson. *Pipe Flow: A Practical and Comprehensive Guide.* Wiley, 2012. Conical diffuser and conical contraction."}
---
## Choosing

| Case | Class |
| --- | --- |
| Sudden change between two flow areas, round or not, as a component | `SharpEdgedAdaptor` |
| Cone between two round pipes, as a component | `SmoothAdaptor` |
| Coefficient of a sudden change alone, laminar to turbulent | `K_suddenExpansion`, `K_suddenContraction` |
| The same, turbulent flow only | `K_suddenExpansion_Turbulent`, `K_suddenContraction_Turbulent` |
| The same, laminar flow and transition only | `K_suddenExpansion_LaminarAndTransition`, `K_suddenContraction_LaminarAndTransition` |
| Coefficient of a cone alone | `K_conicalDiffuser` (wider), `K_conicalConfuser` (narrower) |

A pipe that opens into a large vessel is an [exit](Exit.html), and one that starts there is an [entrance](Entrance.html).

## Equations

All coefficients $K$ refer to the velocity in the **smaller** area $A_0$, whichever way the fluid flows. $\dot m$ is the mass flow and $\rho$ the density:

$$\Delta p = K\, \frac{\dot m\, |\dot m|}{2\, \rho\, A_0^2}$$

The two components choose expansion or contraction by the direction of the flow. The Reynolds number $Re$ is that in the smaller area. In the equation $K$ is positive; the variable `K` in the results carries the sign of the flow.

**Sudden change** to or from the larger area $A_1$, in turbulent flow [Idelchik2007]:

$$K_{expansion} = \left(1 - \frac{A_0}{A_1}\right)^2, \qquad K_{contraction} = 0.5 \left(1 - \frac{A_0}{A_1}\right)^{0.75}$$

At lower Reynolds numbers $K$ comes from tables over $A_0/A_1$ and $Re$, and below a Reynolds number of 10 it passes to $30/Re$ [Idelchik2007]. The table of the expansion is that of the edition of 1966 [Idelchik1966].

**Cone.** $\alpha$ is the total angle between the walls, twice the parameter `angle` of `SmoothAdaptor`. $\beta$ is the smaller diameter over the larger one, and $f$ the friction factor of the pipe at the narrow end [Rennels2012].

- Narrower:

$$K = \frac{f (1 - \beta^4)}{8 \sin(\alpha/2)} + 0.0696 \sin\frac{\alpha}{2}\, (1 - \beta^5)\, \lambda^2 + (\lambda - 1)^2$$

$$\lambda = 1 + 0.622 \left(\frac{\alpha}{\pi}\right)^{0.8} (1 - 0.215\, \beta^2 - 0.785\, \beta^5)$$

- Wider, $\alpha$ up to 20°:

$$K = 8.30 \tan^{1.75}\frac{\alpha}{2}\, (1 - \beta^2)^2 + \frac{f (1 - \beta^4)}{8 \sin(\alpha/2)}$$

- Wider, $\alpha$ from 20° to 60°, with $\theta = 180\, \alpha/\pi$, the same angle in degrees:

$$K = \left(1.366 \sqrt{\sin\frac{2 \pi (\theta - 15)}{180}} - 0.170 - B \sqrt{\frac{\theta - 20}{40}}\right) (1 - \beta^2)^2 + \frac{f (1 - \beta^4)}{8 \sin(\alpha/2)}$$

- Wider, $\alpha$ above 60°:

$$K = \left(1.205 - B - C \sqrt{\frac{\theta - 60}{120}}\right) (1 - \beta^2)^2$$

For $\beta$ below 0.5, $B = 3.28\, (0.0625 - \beta^4)$ and $C = 12.8\, \beta^6$. From 0.5 on, $B = 0$ and $C = 0.20$.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Area ratio $A_0/A_1$ in the tables of the sudden change | 0.1 to 0.6 | Below 0.1 the values for 0.1. Above 0.6 the values fall to zero at equal areas, an assumption without data. |
| Reynolds number, sudden change | All; the turbulent equation takes over at about 3500 in an expansion and at about 10 000 in a contraction | |
| Velocity in front of a sudden expansion | The same over the whole section | A developed profile, laminar above all, gives a larger loss. No warning. |
| Reynolds number, cones | Turbulent flow | The laminar friction factor goes into the same formula, without a warning. A widening with a half angle above 30° does not depend on the Reynolds number. |
| Shape of a cone | Round | Cannot be entered |

- **Static pressure.** In a real widening the fluid slows down, and its static pressure rises unless the loss is larger. The port pressures do not show this rise. Add it by hand where you compare with a pressure gauge, here for an even velocity in both pipes:

$$p_b - p_a = \frac{\dot m^2}{2 \rho} \left(\frac{1}{A_a^2} - \frac{1}{A_b^2}\right) - \Delta p$$

- **One fitting alone.** The effect of other fittings close by is not calculated.
- **Liquid and slow gas.** One density is used for the whole fitting, that of the fluid at the port with the higher pressure.

## Use

{{figure area-change | Cone (drawn to scale) and sudden change between the same round pipes, turbulent flow, smooth wall. The figure uses the equations of the functions.}}

- **Angle.** `angle` of `SmoothAdaptor` is the **half** angle, between axis and wall. The functions `K_conicalDiffuser` and `K_conicalConfuser` take the **total** angle. It must be above 0; at 0 the formula divides by zero.
- **When a cone is worth it.** At a diameter ratio of 0.67, a Reynolds number of 100 000 and a smooth wall, a widening has its lowest loss at a half angle of about 3.5°, and from 19° on it loses more than the sudden change. A narrowing has its lowest loss near 7°, and at 30° it still loses less than a third of the sudden change. The figure shows other cases.
- **Friction in the cone.** The coefficient of the cone holds it, so leave the cone out of the length of the neighboring pipes. Its length is $|d_b - d_a|/(2 \tan(\mathtt{angle}))$.
- **Sections that are not round.** In `SharpEdgedAdaptor` set `use_Dimension = false` and give `crossAreas_ab` and `perimeters_ab`. With `use_Dimension = true` the areas are those of circles, also when `dimensions_ab` holds hydraulic diameters of other shapes.
- **Direction.** Either port can be the larger one, and the flow can reverse. The coefficient changes between expansion and contraction with the direction.
- **Correction factors.** `CFs` of `SharpEdgedAdaptor` multiplies the coefficients in the order laminar expansion, turbulent expansion, laminar contraction, turbulent contraction. The table holds for the laminar ones. With a turbulent factor below the laminar one the loss does not drop at once: it rises slowly until it meets the turbulent equation. With 0.5 after 1 this takes from a Reynolds number of 3300 to about 5000 in an expansion, and from 9000 to 14 000 at most in a contraction.

## Example

Water of 20 °C flows at 1 kg/s from a pipe of 30 mm into one of 45 mm, once through a sudden change and once through a cone with a half angle of 4°, which is 107 mm long.

{{code adaptors.mo}}

The sudden change has a coefficient of 0.309 and loses 309 Pa. The cone has 0.055 and loses 55 Pa. In both cases the static pressure of the real flow would rise by 804 Pa minus the loss, because the water slows down from 1.42 to 0.63 m/s. The port pressures do not show this rise.

## Implementation

- **Change from the tables to the equations.** The two are blended at Reynolds numbers between 3300 and 3700 in a sudden expansion and between 9000 and 11 000 in a sudden contraction. They do not meet: at an area ratio of 0.5 the table of the contraction ends with 0.25, and the equation gives 0.297.
- **The loss rises with the flow.** Where the values of the table would let the loss of an expansion fall while the flow rises, the function departs from them. Between Reynolds numbers of 2000 and 3000 the coefficient is up to 11 % lower than a straight line between the values. At area ratios above 0.5 it is up to 16 % above the table at 3000, and meets the turbulent equation at about 3600.
- **Slow flow.** Below a Reynolds number of 5 the loss of a sudden change is proportional to the flow. Between 5 and 10 the coefficient of a contraction passes through a dip: at an area ratio of 0.5 it falls from 6 to 4.5 and rises again to 5.
- **Nearly equal areas.** Within 1 % of equal areas, expansion and contraction are blended, so the areas can change during a run.
