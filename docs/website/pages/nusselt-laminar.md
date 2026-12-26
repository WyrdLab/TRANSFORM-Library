---
title: Laminar Nusselt numbers for pipes and rectangular ducts
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow.Nu_Laminar_Local_Developed_Circular
kind: correlation
summary: Two functions for laminar flow. One calculates the local Nusselt number in a round pipe at a distance from the point where heating or cooling starts. The other gives the value of developed flow in a rectangular duct.
limit: A hydraulic diameter does not correct for the shape in laminar flow. At constant wall temperature the value is 3.66 in a round pipe and 7.54 between parallel plates.
scope:
  code: Ducts with several ratios of the sides, round pipe in both directions of flow
  validation: No measurement compared yet
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
none:
  validation: No measurement has been compared yet. The formulas are fits to solutions of the energy equation for constant properties. Natural convection, which often acts in slow flow, is not in them.
checks:
- kind: code
  what: "Nusselt number of rectangular ducts at constant wall temperature, sides 0.1, 0.55 and 1"
  reference: Energy equation of developed flow, solved outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[4]"]
  page: single-phase-nusselt
- kind: code
  what: "The same at constant heat flux"
  reference: Energy equation of developed flow, solved outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[5]"]
  page: single-phase-nusselt
- kind: code
  what: "Round pipe at constant wall temperature, 400 diameters from the start of heating, Reynolds number 800 to 2100, Prandtl number 0.71"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[8]"]
  page: single-phase-nusselt
- kind: code
  what: "Round pipe at constant heat flux, 30 diameters from the start of heating, Prandtl number 5: Reynolds number 1500, and as the laminar part of the function for all regimes at 6150"
  reference: The formulas, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[6]"]
  page: single-phase-nusselt
- kind: code
  what: "Round pipe with a negative Reynolds number, −200 to −2000, Prandtl numbers 5 and 7, at constant wall temperature and at constant heat flux"
  reference: The formulas with the size of the Reynolds number, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.Nusselt_PipesAndDuctsLimits
  result: Within 0.0001 %
  page: single-phase-nusselt
- kind: code
  what: "Rectangular ducts given by the longer over the shorter side, 1.25 to 8, both wall conditions"
  reference: The formulas, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.Nusselt_PipesAndDuctsLimits
  result: Within 0.0001 %
  page: single-phase-nusselt
not_covered: |
  - Measurements.
  - The first diameters behind the start of heating, by an automatic test.
  - Rectangular ducts close to the inlet, or heated on some sides only.
references:
- {key: VDI2010, text: "*VDI Heat Atlas*, 2nd edition, 2010, section G1."}
- {key: Nellis2009, text: "G. Nellis, S. Klein. *Heat Transfer*, 2009. Equations 5-82 and 5-83."}
- {key: Lienhard2024, text: "J. H. Lienhard IV, J. H. Lienhard V. *A Heat Transfer Textbook*, 6th edition, Phlogiston Press, 2024. Sections 7.2 and 7.5. [ahtt.mit.edu](https://ahtt.mit.edu)"}
---
## Choosing

| Case | Class |
| --- | --- |
| Round pipe, at any distance from the start of heating | `Nu_Laminar_Local_Developed_Circular` |
| Rectangular duct or parallel plates, far from the start of heating | `Nu_Laminar_Local_Developed_Rectangular` |
| Round pipe whose flow can also be turbulent | [Nu_Overall_Local_Developed_Circular](Nu_Overall_Local_Developed_Circular.html) |

## Equations

### Round pipe

With the magnitude $Re$ of the Reynolds number, the Prandtl number $Pr$, the diameter $D$ and the distance $x$ from the start of heating [VDI2010], for constant wall temperature (T) and constant heat flux (H):

$$Nu_T = \left[3.66^3 + 0.7^3 + \left(1.077\left(Re\, Pr\, \frac{D}{x}\right)^{1/3} - 0.7\right)^3\right]^{1/3}$$

$$Nu_H = \left[4.354^3 + 1 + \left(1.302\left(Re\, Pr\, \frac{D}{x}\right)^{1/3} - 1\right)^3\right]^{1/3}$$

Far from the start they reach 3.66 and 4.354.

### Rectangular duct

With the ratio $a$ of the shorter to the longer side [Nellis2009]. `AR` can be given either way: a value above 1 counts as its inverse, so 4 is the same as 0.25.

$$Nu_T = 7.541\,(1 - 2.610 a + 4.970 a^2 - 5.119 a^3 + 2.702 a^4 - 0.548 a^5)$$

$$Nu_H = 8.235\,(1 - 2.042 a + 3.085 a^2 - 2.477 a^3 + 1.058 a^4 - 0.186 a^5)$$

The length in $Nu$ is the hydraulic diameter, four times the cross section over the wetted perimeter. The coefficients for constant wall temperature have not been compared with the printed book; the results of both formulas agree with a numerical solution, see the checks below.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Reynolds number | 0 to about 2300, in either direction | Above, the formulas go on, without a warning. The sign does not matter |
| Prandtl number, round pipe | 0.1 to 1000 | The formula goes on, without a warning |
| Distance `x` | Above 0 | At 0 the run stops with a division by zero |
| Ratio of the sides `AR` | 0 (parallel plates) or more | A negative value stops the run with a message |

- **Developed velocity:** the velocity profile is developed where heating starts. If both start at the inlet of the pipe, the heat transfer there is higher.
- **Error of the fit:** against a numerical solution of the energy equation, made for this page, the round pipe is up to 6 % too high at constant wall temperature. At constant heat flux it is between 4 % too low and 3 % too high.
- **Constant heat flux in a duct** means heat from all four sides, the same flux along the duct and one wall temperature around it, as in a wall that conducts well [Lienhard2024]. A heater on one side is not covered.
- **Natural convection** and properties that change across the flow are not included.

## Use

{{figure laminar-inlet | Local Nusselt number in a round pipe. The figure uses the equations of the function.}}

- **Wall condition:** the default is constant wall temperature. Set `constantTwall = false` for a wall with a given heat flux, such as an electric heater around a pipe.
- **Local value:** `Nu_Laminar_Local_Developed_Circular` belongs to the place `x`. In a model with segments, use the middle of each segment, counted from the start of heating in the direction of the flow.
- **Long inlets:** in oil the final value is often not reached at all. A pipe model with a constant laminar Nusselt number then gives too little heat transfer.

{{figure duct-shape | Developed laminar flow in a rectangular duct, both Nusselt numbers with the hydraulic diameter. The figure uses the equations of the function.}}

## Example

Water in a channel of 2 mm by 10 mm at constant heat flux, and oil with a Reynolds number of 500 and a Prandtl number of 200 in a tube of 20 mm.

{{code nusselt-laminar.mo}}

The channel has a Nusselt number of 5.74 and a heat transfer coefficient of 1033 W/(m²·K). In the oil the Nusselt number falls from 34.4 at 0.1 m to 7.20 at 10 m.
