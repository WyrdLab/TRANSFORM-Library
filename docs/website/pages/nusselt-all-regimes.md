---
title: Nusselt number of a pipe from laminar to turbulent flow
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow.Nu_Overall_Local_Developed_Circular
kind: correlation
summary: This function calculates the local Nusselt number in a round pipe for any flow, from rest to turbulent. It includes the higher heat transfer behind the start of heating and, for rough walls, the roughness. A second function gives the turbulent part alone.
limit: Between Reynolds numbers of 2300 and 10 000 the result is only a smooth join, not a prediction.
scope:
  code: Rough and smooth pipe in all regimes, backward flow in a smooth one
  validation: No measurement compared yet beyond those behind the formulas
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
none:
  validation: No measured heat transfer has been compared with these functions yet.
checks:
- kind: code
  what: "Rough pipe at constant heat flux, 30 diameters from the start of heating, Prandtl number 5, Reynolds numbers 1500, 6150 and 10 800"
  reference: The formulas, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[6]"]
  page: single-phase-nusselt
- kind: code
  what: "Laminar flow in a smooth pipe at constant wall temperature, 400 diameters from the start of heating, Prandtl number 0.71, Reynolds number 800 to 2100"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[8]"]
  page: single-phase-nusselt
- kind: code
  what: "Heat transfer coefficient with `Nu_Turbulent_Local_Developed` and a smooth wall in a convection model, liquid water at 530 K and 70 bar"
  reference: The formula with the properties of an independent code
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.Film_Saturation
  vars: ["unitTests.x[2]"]
  page: heat-transfer-correlations
- kind: code
  what: "The same with steam at 610 K and 70 bar"
  reference: The formula with the properties of an independent code
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.Film_Saturation
  vars: ["unitTests.x[4]"]
  page: heat-transfer-correlations
- kind: code
  what: "Smooth pipe 1.5 diameters from the start of heating, Prandtl number 5.5, Reynolds number 11 000 to 41 000"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[9]"]
  page: single-phase-nusselt
- kind: code
  what: "`Nu_Turbulent_Local_Developed` with a smooth wall, 5 diameters from the start of heating, Prandtl number 2, Reynolds number 100 000 to 200 000"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[10]"]
  page: single-phase-nusselt
- kind: code
  what: "Smooth pipe with a negative Reynolds number, −2000 to −20 000, Prandtl number 5"
  reference: The formulas with the size of the Reynolds number, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.Nusselt_PipesAndDuctsLimits
  result: Within 0.0001 %
  page: single-phase-nusselt
not_covered: |
  - Measured heat transfer.
  - Rough pipes in the join at Reynolds numbers other than its middle, 6150.
  - A roughness between 0.09 and 0.11 mm.
references:
- {key: VDI2010, text: "*VDI Heat Atlas*, 2nd edition, 2010, section G1."}
- {key: Nellis2009, text: "G. Nellis, S. Klein. *Heat Transfer*, 2009."}
- {key: Incropera2007, text: "F. P. Incropera, D. P. DeWitt, T. L. Bergman, A. S. Lavine. *Fundamentals of Heat and Mass Transfer*, 6th edition, 2007."}
- {key: Lienhard2024, text: "J. H. Lienhard IV, J. H. Lienhard V. *A Heat Transfer Textbook*, 6th edition, Phlogiston Press, 2024. Sections 7.3 and 7.5. [ahtt.mit.edu](https://ahtt.mit.edu)"}
---
## Choosing

| Case | Class |
| --- | --- |
| Flow that can be laminar, turbulent, or stop | `Nu_Overall_Local_Developed_Circular` |
| Turbulent flow only, or a join of your own | `Nu_Turbulent_Local_Developed` |

For a wall and a fluid without a pipe model, [Nus_SinglePhase_2Region](../../../Models/Nus_SinglePhase_2Region.html) calculates the Reynolds and Prandtl numbers for you and uses the same formulas. It joins them between 2300 and 4000.

## Equations

### Turbulent flow

With the magnitude $Re$ of the Reynolds number, the Prandtl number $Pr$, the diameter $D$ and the distance $x$ from the start of heating or cooling:

$$Nu_{turb} = \frac{(\xi/8)(Re - Re_0) Pr}{1 + 12.7 \sqrt{\xi/8}\, (Pr^{2/3} - 1)} \left[1 + \frac{1}{3} \left(\frac{D}{x}\right)^{2/3}\right]$$

Smooth wall, `roughness` below 0.09 mm [VDI2010]:

$$Re_0 = 0, \qquad \xi = \left(1.8 \log_{10} Re - 1.5\right)^{-2}$$

Rough wall, `roughness` $e$ above 0.11 mm [Nellis2009]:

$$Re_0 = 1000, \qquad \xi = \left[-2 \log_{10}\left(g - \frac{5.02}{Re} \log_{10}\left(g + \frac{13}{Re}\right)\right)\right]^{-2}, \qquad g = \frac{2 e}{7.54\, D}$$

From 0.09 to 0.11 mm the result changes smoothly from one to the other.

### All regimes

Up to 2300 the function uses the [laminar formula](Nu_Laminar_Local_Developed_Circular.html#equations), from 10 000 on the turbulent one. In between:

$$Nu = Nu_{lam} + \frac{Nu_{turb} - Nu_{lam}}{2}\left[1 + \tanh\left(\tan\left(\frac{\pi}{2}\,\frac{Re - 6150}{3850}\right)\right)\right]$$

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Reynolds number | 0 to 1 000 000, in either direction | Above, the formula goes on, without a warning. `Nu_Turbulent_Local_Developed` alone keeps the value for 2300 below it. The sign does not matter |
| Prandtl number | 0.1 to 1000 [VDI2010]. Rough wall: 0.5 to 2000 [Incropera2007] | The formula goes on, without a warning; for a rough wall its denominator is held at 0.45 or more. Not for liquid metals |
| Distance `x` | Above 0 | At 0 the run stops with a division by zero |

- **Roughness below 0.09 mm has no effect,** whatever the diameter. Above 0.11 mm the result rises with it, and in between it jumps: a wall at 0.11 mm has a Nusselt number 57 % higher than one at 0.09 mm in a pipe of 20 mm at a Reynolds number of 100 000 and a Prandtl number of 3.
- **Smooth walls between 2300 and 10 000:** the turbulent formula alone is higher than that of Gnielinski, by about 30 % at 4000 and 10 % at 10 000. Gnielinski's is made for this range too [Lienhard2024].
- **Developed velocity** at the start of heating. If heating starts at the inlet of the pipe, its shape matters.
- **Properties** do not change across the pipe. With a wall much hotter or colder than the fluid, see the [corrections for the wall](Nu_DittusBoelter.html).

## Use

{{figure nusselt-regimes | Local Nusselt number in a pipe of 20 mm at constant wall temperature. The figure uses the equations of the functions.}}

- **Set `roughness`** in meters. The default, 0.025 mm, counts as smooth.
- **`x` is a place, not the length of the pipe.** In a model with segments, use the middle of each segment, counted from the start of heating in the direction of the flow.
- **`constantTwall`** changes the laminar part, and with it the join up to a Reynolds number of 10 000.
- **Ducts that are not round:** in turbulent flow use the hydraulic diameter as `dimension`; the error is then generally within 20 %, and larger with sharp corners or on the inner wall of an annulus [Lienhard2024]. In laminar flow this does not work.

## Example

Water at 300 K in a drawn tube of 20 mm, 0.2 m behind the start of heating. The flow rises from rest to 0.3 kg/s.

{{code nusselt-all-regimes.mo}}

At rest the Nusselt number is 3.66. At 0.3 kg/s, a Reynolds number of 22 369, it is 168.7 and the heat transfer coefficient 5149 W/(m²·K).
