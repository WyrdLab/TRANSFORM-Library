---
title: Bubbles, drops and the liquid surface in a volume
class: TRANSFORM.Fluid.ClosureRelations.MassTransfer.Models.Lumped.Evaporation_PhaseSeparation_Hypothesis
kind: correlation
summary: These models calculate how fast steam leaves a boiling liquid as bubbles, how fast drops fall out of wet steam, and what passes through the surface between liquid and vapor. They are building blocks for a vessel model of your own with a liquid and a vapor region.
limit: The rise velocity holds only for small bubbles, in water up to about 0.05 mm at 1 bar and 0.03 mm at 70 bar. The default diameter of 1 mm gives a velocity that is much too high, and a warning.
scope:
  code: Formulas for bubbles, drops and the surface
  calculation: Does not apply to formulas
  validation: No measurement compared yet
not_applicable:
  calculation: These are formulas. No calculation is divided into cells or steps.
none:
  validation: No measurement of a vessel has been compared with these formulas yet. The coefficients and time constants are input, so a measurement would first have to supply them.
checks:
- kind: code
  what: "Rise velocity of a steam bubble of 0.05 mm at 1 and 70 bar"
  reference: Stokes' law by hand, steam properties of another code
  test: TRANSFORMTest.Fluid.ClosureRelations.PhaseSeparation_BubblesAndDrops
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: phase-separation
- kind: code
  what: "Steam that leaves water at 70 bar through its surface, up to a void fraction of 0.74"
  reference: Formula of [Smith1986], p. 30, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.PhaseSeparation_BubbleRelease
  vars: ["unitTests.x[1]"]
  page: phase-separation
- kind: code
  what: "The same at 20 bar, up to a void fraction of 0.81"
  reference: Formula of [Smith1986], p. 30, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.PhaseSeparation_BubbleRelease
  vars: ["unitTests.x[2]"]
  page: phase-separation
- kind: code
  what: "Drops that fall out of wet steam, for two heights and two velocities"
  reference: Formula of [Smith1986], p. 28, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.PhaseSeparation_BubblesAndDrops
  vars: ["unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  page: phase-separation
- kind: code
  what: "Flow of bubbles and drops from a time constant"
  reference: Mass over time constant, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.BubbleTransport_TimeDelay
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: wall-heat-transfer-models
- kind: code
  what: "Heat and mass from given coefficients through the surface of water that warms under steam"
  reference: Formulas by hand
  test: TRANSFORMTest.Fluid.Volumes.PhaseInterface_GivenCoefficients
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: phase-separation
- kind: code
  what: "Mass from the pressure difference through the same surface"
  reference: Formula by hand, saturation pressure of IAPWS-IF97
  test: TRANSFORMTest.Fluid.Volumes.PhaseInterface_GivenCoefficients
  vars: ["unitTests.x[3]"]
  page: phase-separation
- kind: code
  what: "Mass through the surface and drops, models of `Fluid.ClosureRelations`"
  reference: Formulas by hand, steam properties of another code
  test: TRANSFORMTest.Fluid.ClosureRelations.PhaseInterface_Transfer
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: phase-separation
not_covered: |
  - The real velocity of bubbles outside the range of Stokes' law, among them the default of 1 mm. The checks compare the formula only, at 70 bar also outside its range.
  - The assumption about the void fraction at the surface.
references:
- {key: Smith1986, text: "O. L. Smith et al. *A PWR Hybrid Computer Model for Assessing the Safety Implications of Control Systems.* NUREG/CR-4449, ORNL/TM-9868, 1986. Pages 28 and 30. [Report](https://www.osti.gov/servlets/purl/5832266)"}
---
## Choosing

| What passes | How | Class |
| --- | --- | --- |
| Bubbles, liquid to vapor | From the bubble size and the surface | `Evaporation_PhaseSeparation_Hypothesis`, `PhaseSeparationHypothesis` |
| | From a time constant | `Evaporation.ConstantTimeDelay` |
| Drops, vapor to liquid | From the fall velocity and height | `Condensation_PhaseSeparation_TerminalVelocity`, `PhaseSeparation_TerminalVelocity` |
| | From a time constant | `Condensation.ConstantTimeDelay`, `Lumped.ConstantTimeDelay` |
| Mass at the surface | From a coefficient | `Interface_MassTransportCoefficient`, `ConstantMassTransportCoefficient` |
| | From the pressure difference | `Interface_GasKineticTheory`, `GasKineticTheory` |
| Heat at the surface | From a coefficient | `ConstantHeatTransferCoefficient` |

Most models exist twice, with the same equations: in `Fluid.ClosureRelations.MassTransfer` and in `Fluid.Volumes.ClosureModels.MassTransfer`. The functions `v_Stokes` (rise velocity) and `BubbleVelocity` (steam through the surface) can be called alone.

The [pressurizer](../../../../Volumes/Pressurizer.html) and the [boiler drum](../../../../Volumes/BoilerDrum.html) have their own models of this kind and do not take these.

## Equations

**Bubbles.** The rise velocity $v$ of a bubble of diameter $d$ follows from Stokes' law, with the densities $\rho$ and the viscosity $\mu_l$ of the saturated liquid (l) and vapor (v). The steam that leaves through the surface $A$ then depends on the mean void fraction $\alpha$ of the liquid [Smith1986]:

$$v = \frac{g\, d^2 (\rho_l - \rho_v)}{18\, \mu_l}, \qquad \dot m = v\, \rho_v A \cdot \min(1.9\, \alpha,\; 0.9 + 0.1\, \alpha)$$

**Drops** are spread evenly in the vapor region of volume $V$ and height $L$, and fall with the velocity $v_{drop}$. $x$ is the steam quality and $\rho$ the density of the region [Smith1986]:

$$\dot m = (1 - x)\, \rho V \frac{v_{drop}}{L}$$

**Time constant** $\tau$, for a region of mass $m$:

$$\dot m_{bubbles} = \frac{x\, m}{\tau}, \qquad \dot m_{drops} = \frac{(1 - x)\, m}{\tau}$$

**Surface** of area $A$, positive from vapor to liquid. $f$ is the fraction of the molecules that stay in the liquid, $M$ the molar mass, $R$ the gas constant and $p_{sat}(T_l)$ the saturation pressure at the liquid temperature:

$$\dot m = \alpha_M A (T_v - T_l), \qquad \dot m = f A \sqrt{\frac{M}{2 \pi R T_v}} \left(p_v - p_{sat}(T_l)\right), \qquad Q = \alpha_0 A (T_v - T_l)$$

## Assumptions and limits

{{figure bubble-rise | Stokes' law for a steam bubble in water at its boiling point. The dashed part of the line is outside its range.}}

| Quantity | Range | Outside |
| --- | --- | --- |
| Reynolds number of the bubble, $\rho_l v d / \mu_l$ | Below 1: in water up to 0.05 mm at 1 bar and 0.03 mm at 70 bar | The velocity is too high. The models give a warning, the function `v_Stokes` alone does not |
| Enthalpy of the liquid region | Between boiling liquid and dry steam | Below: no bubbles leave. Above: none from the bubble size, $m/\tau$ from the time constant. |
| Enthalpy of the vapor region | Below that of dry steam | No drops leave |
| Fraction `f` | 0 to 1 | The formula goes on, without a message |

- **Gravity** is the standard value, also when `systemTF` gives another one.
- **Defaults:** the heat and mass coefficients at the surface are 0 and the time constants are 1 000 000 s, so hardly anything passes until you set them.
- **`f` is 1 by default,** the upper bound, and gives a large flow. Already with `f = 0.04`, a pressure difference of 5.6 bar drives 48 kg/s through 2.5 m² for steam at 10 bar and 465 K.

## Use

- Put the model into your own vessel model. Give it the `state` of the region and its mass, volume or area; at the surface it needs the states of both regions and the area. Use its result `m_flow` or `Q_flow` in the balances of both regions.
- Steam bubbles carry the enthalpy of saturated steam, drops that of saturated liquid. The model gives the mass flow rate only; your balance has to add the enthalpy.
- **Larger bubbles:** the diameter `d_e` is then no more than a way to set the velocity. Choose it so that `v_bub` has the value that you expect, or use the time constant: the depth of the liquid over the rise velocity.
- **Drops:** `v_drop` is 0.79 m/s by default.

## Example

A pool of 2000 kg of water at 70 bar is at its boiling point and heated with 500 kW. The steam leaves as bubbles of 0.03 mm through a surface of 5 m². Copy the model into a new file and run it.

{{code phase-change-in-volumes.mo}}

At first the steam stays in the water. The void fraction rises until the steam that leaves carries the heat away: 0.338 kg/s at a void fraction of 0.258. By hand, 0.00378 m/s times 5 m² times 36.5 kg/m³ times 1.9 times 0.258 gives 0.338 kg/s.
