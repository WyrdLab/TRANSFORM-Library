---
title: Radiation between a surface and its surroundings
class: TRANSFORM.HeatAndMassTransfer.Resistances.Heat.Radiation
kind: component
summary: This model gives the heat that a surface exchanges by thermal radiation with surroundings of another temperature. It has one area and one emissivity.
limit: It holds for a small surface in large surroundings. For two surfaces that face each other, give an effective emissivity; with the emissivity of one surface the heat is too large.
scope:
  code: Cooling of a body, exact form
  validation: No measurement compared yet
not_applicable:
  calculation: The model evaluates a formula. Nothing is divided in space or time.
none:
  validation: No measurement has been compared yet. The emissivity of a real surface is the largest unknown. Vary it over its likely range.
checks:
- kind: code
  what: "Temperature of a body that cools from 1100 to 705 K by radiation to surroundings at 300 K, while the emissivity falls from 0.7 to 0"
  reference: Integral of the radiation law, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.Resistances.Resistances_NoTransfer
  vars: ["unitTests.x[3]"]
  page: resistances
not_covered: |
  - The form with the mean temperature, `useExact = false`.
references:
- {key: Incropera2007, text: "F. P. Incropera, D. P. DeWitt, T. L. Bergman, A. S. Lavine. *Fundamentals of Heat and Mass Transfer*, 6th edition, 2007. Chapters 1 and 13."}
---
## Equations

The heat flow $Q$ from `port_a` to `port_b` [Incropera2007], with the area $A$ (`surfaceArea`), the emissivity $\varepsilon$ (`epsilon`) and the Stefan-Boltzmann constant $\sigma$:

$$Q = \varepsilon\, \sigma\, A\, (T_a^4 - T_b^4)$$

The model writes it as a resistance:

$$Q = \frac{T_a - T_b}{R}, \qquad R = \frac{1}{\varepsilon\, \sigma\, A\, (T_a^2 + T_b^2)(T_a + T_b)}$$

With `useExact = false` the mean temperature $\bar T$ of both ports takes the place of the two temperatures:

$$R = \frac{1}{4\, \varepsilon\, \sigma\, A\, \bar T^3}$$

This form gives too little heat. The missing share is $x^2/(1+x^2)$ with $x = (T_a - T_b)/(T_a + T_b)$: 1 % between 330 and 270 K, 20 % between 900 and 300 K.

{{figure radiation-forms | Heat from a surface with an emissivity of 0.8, both forms of the class.}}

## Assumptions and limits

- **Gray surfaces.** One emissivity for all wavelengths, which is also the absorptivity.
- **Two bodies only.** There is no view factor. For several black surroundings use one `Radiation` for each, with the emissivity of the surface times the view factor as `epsilon`. Between several gray surfaces the reflections count as well: calculate the exchange for the whole enclosure.
- **`epsilon` from 0 to 1.** A value outside this range, such as 80 for 80 %, stops the run with a message.
- **Nothing in between.** Steam, carbon dioxide and dust absorb and emit; the model does not know them.
- **Temperatures in kelvin.** The ports always carry kelvin.
- **`epsilon` = 0** passes no heat, like an area of 0.

## Use

### Effective emissivity

Give the value for the pair of surfaces as `epsilon`, and the area of surface 1 as `surfaceArea` [Incropera2007]:

| Pair | `epsilon` |
| --- | --- |
| Small surface 1 in large surroundings | $\varepsilon_1$ |
| Two parallel plates, large compared with their distance | $\dfrac{1}{1/\varepsilon_1 + 1/\varepsilon_2 - 1}$ |
| Two long tubes, 1 inside 2 | $\dfrac{1}{1/\varepsilon_1 + (A_1/A_2)(1/\varepsilon_2 - 1)}$ |
| Two black surfaces; the share $F$ of the radiation from 1 reaches 2 | $F$ |

Two plates with an emissivity of 0.8 have an effective one of 0.67.

### Connections

- Connect `port_a` to the surface and `port_b` to a `Temperature` boundary with the temperature of the surroundings, not to the fluid. The surroundings and the air can differ.
- **Radiation and convection** from the same surface go side by side: both connect to the surface.
- Keep `useExact = true`, the default, unless you compare with a calculation that uses the mean temperature.

## Example

An electric plate of 0.1 m² makes 1000 W. It loses the heat to a room at 300 K by radiation and by convection with 10 W/(m² K). Copy the model into a new file and run it.

{{code radiation.mo}}

The plate reaches 628.6 K. It radiates 671.4 W and gives 328.6 W to the air. By hand: 0.8 · 5.670·10⁻⁸ · 0.1 · (628.6⁴ − 300⁴) = 671.4 W, and 10 · 0.1 · 328.6 = 328.6 W.
