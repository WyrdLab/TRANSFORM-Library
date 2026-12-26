---
title: Film condensation on a vertical plate
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.Condensation.alpha_NusseltTheory_Condensation
kind: correlation
summary: This function calculates the heat transfer coefficient of pure vapor that condenses on a cold vertical plate. A liquid film runs down the plate, and the heat passes through it by conduction. The result is the average over the height of the plate.
limit: For pure vapor. As little as 1 % of air in steam can halve the heat transfer, and the function does not know about it.
scope:
  code: Steam at 1 atm, wall 10 to 30 K below saturation
  validation: No measurement compared yet
not_applicable:
  calculation: The function evaluates a formula. Nothing is divided in space or time.
none:
  validation: No measurement has been compared yet. The textbook compares the theory with measurements for water. It fits up to a film Reynolds number of about 7, and is up to about 20 % too low before the film becomes turbulent at about 400 [Lienhard2024].
checks:
- kind: code
  what: "Coefficient on a plate of 0.3 m at 90 °C, steam at 1 atm: superheat of 0 to 100 K changes nothing"
  reference: The equations below, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.Condensation_Superheat
  vars: ["unitTests.x[1]"]
  page: heat-transfer-correlations
- kind: code
  what: "The same plate at 50 K of superheat, with a wall that cools from 90 to 70 °C, properties of the film held at 95 °C"
  reference: The equations below, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.Condensation_Superheat
  vars: ["unitTests.x[2]"]
  page: heat-transfer-correlations
not_covered: |
  - Measurements.
  - Fluids other than water.
  - A wall at saturation temperature or warmer.
references:
- {key: Incropera2007, text: "F. P. Incropera, D. P. DeWitt, T. L. Bergman, A. S. Lavine. *Fundamentals of Heat and Mass Transfer*, 6th edition, 2007."}
- {key: Lienhard2024, text: "J. H. Lienhard IV, J. H. Lienhard V. *A Heat Transfer Textbook*, 6th edition, Phlogiston Press, 2024. Section 8.5. [ahtt.mit.edu](https://ahtt.mit.edu)"}
---
## Equations

Average Nusselt number and coefficient of a plate with the height $L$ (`L_c`) [Incropera2007]:

$$Nu = 0.943 \left[\frac{\rho_l\, g\, (\rho_l - \rho_v)\, h'_{fg}\, L^3}{\mu_l\, \lambda_l\, (T_{sat} - T_w)}\right]^{1/4}, \qquad \alpha = Nu\, \frac{\lambda}{L}$$

$\rho$ is the density, $\mu$ the viscosity and $\lambda$ the conductivity, with the index l for liquid and v for vapor. $T_{sat}$ is the saturation temperature, $T_w$ that of the wall and $g$ the acceleration of gravity.

The latent heat $h_{fg}$ is raised by the cooling of the film below saturation, with the heat capacity $c_p$ of the liquid:

$$h'_{fg} = h_{fg}\,(1 + 0.68\, Ja), \qquad Ja = \frac{c_p\, \lvert T_{sat} - T_w \rvert}{h_{fg}}$$

The function also returns $Nu$, $h'_{fg}$ (`h_fgp`) and the Jakob number $Ja$.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Film Reynolds number $Re_{film}$ at the lower edge | Up to about 7 | The formula goes on, without a warning. Ripples raise the real coefficient, by about 20 % just before 400, where the film becomes turbulent [Lienhard2024] |
| Wall temperature | Below saturation | $T_{sat} - T_w$ in the Nusselt number is never less than 0.001 K: at saturation and above, the coefficient is large and has no meaning, and is not zero |

The function does not calculate $Re_{film}$. It follows from the heat flux $q$, the flow of condensate for each meter of width over the viscosity:

$$Re_{film} = \frac{q\, L}{h'_{fg}\, \mu_l}, \qquad q = \alpha\, (T_{sat} - T_w)$$

Many books use four times this number.

- **One wall temperature** over the whole height. A new film starts at the upper edge, so do not use the function for each segment of a plate: with four segments the result is 41 % too high.
- **Pure vapor at rest.** With 1 % of air by mass in steam the coefficient can fall by a factor of two [Lienhard2024]. Vapor that flows fast along the film changes it too.
- **Superheated vapor:** the coefficient still belongs to $T_{sat} - T_w$, not to the temperature of the vapor.
- **Not for liquid metals:** the theory does not hold for Prandtl numbers far below 1 [Lienhard2024].
- **Horizontal tube:** use its diameter in place of $L$ and the factor 0.728 [Lienhard2024], which the function does not have.

## Use

{{figure condensate-film | Steam at 1 atm on a vertical plate, with the properties of the film held at 95 °C. The figure uses the equations of the function and, for the kind of film, the limits of the film Reynolds number.}}

- **Properties of the liquid:** take all at the mean of saturation and wall temperature, as in the example.
- **`lambda` and `lambda_fsat`** are both the conductivity of the liquid. The first turns $Nu$ into $\alpha$, the second is in the formula. Give both the same value.
- **`T_state` and `mu_gsat`** are not used. They will be removed in version 2.0.0, so leave them out and give the other inputs by name.
- **Heat flow:** multiply `alpha` by the area and by $T_{sat} - T_w$. A pipe model multiplies its coefficient by the difference to the temperature of the fluid. In saturated vapor that is the same; in superheated vapor it is not.
- **Switch it off** where the wall is not colder than saturation. The function does not do it.

## Example

Steam at 1 atm condenses on a plate of 0.3 m that is held at 90 °C.

{{code condensation.mo}}

The Nusselt number is 3855 and the heat transfer coefficient 8681 W/(m²·K), a heat flux of 86.6 kW/m². The textbook prints 3846 and 86.8 kW/m² for this case, with a slightly different correction of the latent heat [Lienhard2024]. The film Reynolds number is 38: the film has ripples, and the real coefficient is somewhat higher.
