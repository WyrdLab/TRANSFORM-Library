---
title: Sherwood numbers and mass transfer coefficients
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.MassTransfer.Functions.SinglePhase.InternalFlow.Sh_Turbulent_Local_Developed_Circular_DittusBoelter
kind: correlation
summary: Functions for the Sherwood number, which describes how fast a substance passes between a flowing fluid and a surface, in round pipes and in beds of spheres. Models that use them give the mass transfer coefficient of a convection resistance.
limit: The equation for a bed of spheres has its own Reynolds and Sherwood numbers. With the diameter of the sphere alone the coefficient is wrong, without a message.
scope:
  code: Pipe in all regimes, bed of spheres, given coefficients
  validation: No measurement compared yet
not_applicable:
  calculation: Each segment is a formula. Nothing is divided in time, and the segments do not act on each other.
none:
  validation: No measured mass transfer has been compared yet. The equations are those for heat transfer with the Schmidt number in place of the Prandtl number.
checks:
- kind: code
  what: "Coefficient of `Shs_SinglePhase_Overall`, two substances in water, laminar and turbulent flow, forward and backward"
  reference: The equations below, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_Regions
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[4]", "unitTests.x[8]", "unitTests.x[9]"]
  page: wall-mass-transfer
- kind: code
  what: "Coefficient and molar flow with given Sherwood numbers and a given length, `Shs`"
  reference: Sherwood number times diffusion coefficient over length, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_Regions
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: wall-mass-transfer
- kind: code
  what: "Laminar Sherwood number of long pipes, by the function and in the model, and a molar flow, forward, at rest and backward"
  reference: "Equation of Sieder and Tate, and 3.66 where it gives less, by hand"
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_LongPipe
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[8]"]
  page: wall-mass-transfer
- kind: code
  what: "The same where the two laws meet"
  reference: "The larger of the two, by hand"
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_LongPipe
  vars: ["unitTests.x[9]"]
  page: wall-mass-transfer
- kind: code
  what: "Bed of 4 mm spheres in water: Sherwood number for the Schmidt numbers 500 and 1, coefficient for 500, Reynolds number 33 to 6667"
  reference: Equation of Whitaker, calculated outside Modelica [Sassanis2021]
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_BedAndTransition
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: wall-mass-transfer
- kind: code
  what: "`Sh_Transition_Local_Developed_Circular_Whitaker`, Reynolds number 2100 to 10 000, Schmidt numbers 500 and 2"
  reference: The equation as written here, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_BedAndTransition
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: wall-mass-transfer
- kind: code
  what: "Molar flow and Sherwood number of one substance with given coefficients, `AlphasM`"
  reference: "Coefficient times area times difference of concentrations; coefficient times diameter over diffusion coefficient; by hand"
  test: TRANSFORMTest.HeatAndMassTransfer.Resistances.Convection_GivenCoefficients
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: given-coefficients
not_covered: |
  - Measurements.
  - The coefficients 0.015, 0.83 and 0.42 of the transition equation against the original paper.
  - The join between laminar and turbulent flow.
  - The model `Ideal`.
references:
- {key: Stempien2015, text: "J. D. Stempien. *Tritium Transport, Corrosion, and Fuel Performance Modeling in the Fluoride Salt-Cooled High-Temperature Reactor (FHR).* PhD thesis, Massachusetts Institute of Technology, 2015, pages 149-157. [hdl.handle.net/1721.1/103727](http://hdl.handle.net/1721.1/103727)"}
- {key: Whitaker1972, text: "S. Whitaker. *Forced convection heat transfer correlations for flow in pipes, past flat plates, single cylinders, single spheres, and for flow in packed beds and tube bundles.* AIChE Journal 18, 361-371, 1972. [doi:10.1002/aic.690180219](https://doi.org/10.1002/aic.690180219)"}
- {key: Sassanis2021, text: "V. Sassanis, L. Gamet, M. Rolland, R. Ma, V. Pozzobon. *Numerical determination of the volumetric heat transfer coefficient in fixed beds of wood chips.* Chemical Engineering Journal 417, 128009, 2021. Table 3. [doi:10.1016/j.cej.2020.128009](https://doi.org/10.1016/j.cej.2020.128009)"}
- {key: Incropera2007, text: "F. P. Incropera, D. P. DeWitt, T. L. Bergman, A. S. Lavine. *Fundamentals of Heat and Mass Transfer*, 6th edition, 2007, chapter 8."}
---
## Choosing

Functions:

| Case | Class |
| --- | --- |
| Pipe, turbulent flow | `Sh_Turbulent_Local_Developed_Circular_DittusBoelter` |
| Pipe, between laminar and turbulent flow | `Sh_Transition_Local_Developed_Circular_Whitaker` |
| Pipe, laminar flow, mean over its length | `Sh_Laminar_Local_Developed_Circular_SiederTate` |
| Bed of spheres | `Sh_Overall_Local_Developed_Sphere_Stempien` |

Models, the choices of `MassTransferCoeff` in the convection resistance for mass, `Resistances.Mass.ConvectionMedia`:

| Case | Class |
| --- | --- |
| Pipe, coefficient from the flow | `Shs_SinglePhase_Overall` |
| The Sherwood number is known | `Shs` |
| The coefficient is known | `AlphasM` |
| No resistance: both sides have the same concentration. This is the default | `Ideal` |

A pipe model has its [own set](../../../../../../Fluid/ClosureRelations/MassTransfer/Models/DistributedPipe_TraceMass_1D_MultiTransferSurface/Shs_SinglePhase_2Region.html).

## Equations

Molar flow of a substance from the area $A$ of the surface into the fluid, and the coefficient:

$$\dot n = \alpha_M\, A\, (C_{surface} - C_{fluid}), \qquad \alpha_M = Sh\, \frac{D_{ab}}{D}, \qquad Sc = \frac{\mu}{\rho\, D_{ab}}$$

$C$ is a concentration in mol/m³, $D_{ab}$ the diffusion coefficient in the fluid and $D$ the diameter. With the Reynolds number $Re$, the Schmidt number $Sc$ and the pipe length $L$ [Stempien2015]:

$$Sh_{laminar} = \max\left(1.86\left(Re\, Sc\, \frac{D}{L}\right)^{1/3},\ 3.66\right)$$

$$Sh_{transition} = 0.015\, Re^{0.83} Sc^{0.42}, \qquad Sh_{turbulent} = 0.023\, Re^{0.8} Sc^{0.4}$$

`Shs_SinglePhase_Overall` uses the laminar equation up to $Re$ 2300 and the turbulent one from 4000 on, with a smooth curve in between. It does not use the transition equation. The laminar equation takes the size of $Re$, and its maximum is rounded where the two values are closer than 0.02, which adds at most 0.0034.

**Bed of spheres** with the diameter $d$, the void fraction $\varepsilon$ and the velocity $v$ that the fluid would have without the spheres. The equation is that of [Whitaker1972] for heat, with the definitions given by [Sassanis2021]:

$$Sh = \left(0.5\, Re^{1/2} + 0.2\, Re^{2/3}\right) Sc^{1/3}, \qquad Re = \frac{\rho\, v\, d}{\mu\, (1 - \varepsilon)}, \qquad \alpha_M = Sh\, \frac{D_{ab}}{d}\, \frac{1 - \varepsilon}{\varepsilon}$$

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| $Re$, laminar equation | 13 to 2030 [Stempien2015] | Used without a warning up to 2300 in the model. The lower limit 3.66 is that of a long pipe with one concentration at the wall [Incropera2007] |
| $Re$, transition equation | 2030 to 10 000 [Stempien2015] | The formula goes on, without a warning |
| $Re$, turbulent equation | Above 10 000 [Stempien2015] | Used from 4000 on in the model, without a warning |
| $Re$, bed of spheres | 22 to 8000 [Whitaker1972] | The formula goes on, without a warning. At zero flow the result is 0, although diffusion remains |

- **The three equations for pipes do not meet** at the ends of their ranges. A model that changes from one to the other needs a smooth join.
- **Mean value:** the laminar equation is the mean over the whole pipe. In `Shs_SinglePhase_Overall` the first segments do not get a higher value.
- **Small amounts:** the substance changes neither the mass nor the properties of the fluid.
- **Reversed flow:** the laminar function and the models take the size of $Re$. The other functions stop the run at a negative $Re$.
- **`Shs` and `AlphasM`** do not follow the flow. `Shs` has the default 7.54, for developed laminar flow between wide parallel plates.

## Use

{{figure sherwood-functions | Sherwood number in a pipe, by the model `Shs_SinglePhase_Overall` and by the transition equation. The gray band is the joining curve of the model. The figure uses the equations of the classes.}}

- **Set `Ds_ab`,** one value for each segment and substance, in the choice of the model. The medium does not have it.
- **Set the flow in the resistance:** `states`, `Ts_wall`, `m_flows` and the geometry. The ports carry only the substances. The default mass flow is 0, which gives the value for a fluid at rest.
- **`Ideal`** cannot stand between two given concentrations: it makes both equal.
- **`AlphasM`** passes nothing until you set `alphaM0`, or `alphasM0` for each segment. Both are 0 by default.
- **`Shs` divides by the diameter** of the resistance. For a Sherwood number with another length, set `use_DefaultDimension = false` and `dimension0`.
- **Another equation in the model:** set `Shs_lam` or `Shs_turb`. They can use `Res[i]` and `Scs[i,j]`.
- **Bed of spheres,** with the definitions above:

```modelica
Re = rho*abs(v)*d/(mu*(1 - eps));
Sh = Sh_Overall_Local_Developed_Sphere_Stempien(Re, mu/(rho*D_ab));
alphaM = Sh*D_ab/d*(1 - eps)/eps;
```

- **Concentration at the surface** is that in the fluid touching it. If the wall holds the substance at another concentration, for example by its solubility, put that relation between the wall and the resistance.

## Example

A substance dissolves from the wall of a tube of 20 mm and 1 m into water at 0.3 kg/s. Its concentration is 1 mol/m³ at the wall and 0 in the water, in both segments.

{{code sherwood.mo}}

The Reynolds number is 22 369, the Schmidt number 571.1 and the Sherwood number 879.3. The coefficient is 6.59·10⁻⁵ m/s, and each segment gives off 2.07·10⁻⁶ mol/s.
