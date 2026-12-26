---
title: Nusselt numbers of liquid metals
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.ExternalFlow.LiquidMetal.Nu_Borishanskii
kind: correlation
summary: These functions calculate the Nusselt number of a liquid metal, such as sodium, lead or mercury, in turbulent flow. Four are for flow along the rods of a triangular bundle, one is for flow in a round tube.
limit: The four functions for bundles differ widely. In the example below the highest result is 66 % above the lowest, so choose one by its range and by which side of the error is safe for you.
scope:
  code: All formulas, Peclet number 50 to 4000
  validation: No measurement compared yet beyond those behind the formulas
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
none:
  validation: No measurement has been compared with these functions yet. The review [Pfrang2007] compares the first three with each other and with their data.
checks:
- kind: code
  what: "Bundle, `Nu_Borishanskii`: Peclet number 50 to 1000 while the ratio of pitch to diameter goes from 1.12 to 1.42"
  reference: The published formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.LiquidMetal_RodBundles
  vars: ["unitTests.x[1]"]
  page: heat-transfer-correlations
- kind: code
  what: "The same with `Nu_FFTF`"
  reference: The published formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.LiquidMetal_RodBundles
  vars: ["unitTests.x[2]"]
  page: heat-transfer-correlations
- kind: code
  what: "The same with `Nu_modifiedSchad`"
  reference: The published formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.LiquidMetal_RodBundles
  vars: ["unitTests.x[3]"]
  page: heat-transfer-correlations
- kind: code
  what: "Bundle, `Nu_GraberRieger`: Peclet number 150 to 4000, ratio of pitch to diameter 1.3 and 1.8"
  reference: The published formula, calculated outside Modelica [Pfrang2007]
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.LiquidMetal_Nusselt
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: heat-transfer-correlations
- kind: code
  what: "Tube, constant wall temperature and constant heat flux, Peclet number 150 to 4000"
  reference: The published formulas, calculated outside Modelica [Pfrang2007]
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.LiquidMetal_Nusselt
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: heat-transfer-correlations
not_covered: |
  - Measurements in a tube or a bundle.
  - Rods next to the wall of the bundle, and bundles in a square arrangement.
references:
- {key: Waltar2012, text: "A. E. Waltar, D. R. Todd, P. V. Tsvetkov. *Fast Spectrum Reactors.* Springer, 2012. Equations 9.33 to 9.36."}
- {key: Pfrang2007, text: "W. Pfrang, D. Struwe. *Assessment of Correlations for Heat Transfer to the Coolant for Heavy Liquid Metal Cooled Core Designs.* FZKA 7352, Forschungszentrum Karlsruhe, 2007. [Report](https://publikationen.bibliothek.kit.edu/270069901)"}
- {key: ElWakil1993, text: "M. M. El-Wakil. *Nuclear Heat Transport.* 1993. Equations 10-2 and 10-3."}
- {key: Lienhard2024, text: "J. H. Lienhard IV, J. H. Lienhard V. *A Heat Transfer Textbook*, 6th edition, Phlogiston Press, 2024. Section 7.3. [ahtt.mit.edu](https://ahtt.mit.edu)"}
---
## Choosing

The ranges are those of [Pfrang2007]; that of `Nu_modifiedSchad` is from its help page. $P/D$ is the pitch of the rods over their diameter.

| Case | Class | $P/D$ | Peclet number |
| --- | --- | --- | --- |
| Rod bundle, constant value at low flow | `Nu_Borishanskii` | 1.1 to 1.5 | Up to 2200 |
| Rod bundle, wide spacing | `Nu_GraberRieger` | 1.2 to 2.0 | 150 to 4000 |
| Rod bundle, widest range of the Peclet number | `Nu_FFTF` | 1.1 to 1.4 | 10 to 5000 |
| Rod bundle | `Nu_modifiedSchad` | Not above 1.46 | Up to 1000 |
| Round tube | `Nu_LiquidMetal_Developed_Circular` | | Tested from 150 to 4000 |

Of the first three, `Nu_FFTF` gives the lowest heat transfer at a ratio of 1.409, just outside its range [Pfrang2007]. It is not the lowest everywhere: at 1.1 and a Peclet number of 200 it gives 5.12, Borishanskii 4.25.

## Equations

A liquid metal conducts heat so well that the Nusselt number depends on the Reynolds number $Re$ and the Prandtl number $Pr$ only through their product, the Peclet number $Pe = Re\,Pr$. With $X = P/D$, from [Waltar2012]:

Borishanskii, the second term only above $Pe$ = 200:

$$Nu = 24.15 \log_{10}\left(-8.12 + 12.76 X - 3.65 X^2\right) + 0.0174 \left(1 - e^{-6 (X - 1)}\right) (Pe - 200)^{0.9}$$

Gräber and Rieger:

$$Nu = 0.25 + 6.2 X + (0.032 X - 0.007)\, Pe^{0.8 - 0.024 X}$$

Kazimi and Carelli, `Nu_FFTF`:

$$Nu = 4 + 0.16 X^5 + 0.33 X^{3.8} \left(\frac{Pe}{100}\right)^{0.86}$$

Modified Schad, with the value for 150 below $Pe$ = 150:

$$Nu = 4.496 \left(-16.15 + 24.96 X - 8.55 X^2\right) \left(\frac{Pe}{150}\right)^{0.3}$$

Round tube, for constant wall temperature (T) and constant heat flux (H) [ElWakil1993]:

$$Nu_T = 5 + 0.025\, Pe^{0.8}, \qquad Nu_H = 7 + 0.025\, Pe^{0.8}$$

## Assumptions and limits

- **Outside the ranges** of the table the formulas go on, without a warning. Only `Nu_Borishanskii` stops, at a ratio of 2.66 and above, where its logarithm has no value. `Nu_modifiedSchad` falls above a ratio of 1.46 and is negative above 1.95. A negative Reynolds number stops the run in most of them.
- **Triangular arrangement** and developed flow. Wire wraps and spacer grids are not included.
- **Low flow:** measurements scatter widely at low Peclet numbers. Below 500 to 700 `Nu_GraberRieger` is lower than part of its own measurements with heated rods [Pfrang2007].
- **Tube with constant heat flux:** newer measurements lie lower. The formula recommended by [Lienhard2024], $4.82 + 0.0185\, Pe^{0.827}$, holds 68 % of the accepted data within 20 %. `constantTwall = false` is 41 % above it at a Peclet number of 100 and 27 % above it at 1000.

## Use

{{figure rod-bundle-nusselt | Nusselt number of the four functions for bundles. Lines are dashed outside the range of a function; the pitch range of `Nu_modifiedSchad` is drawn up to 1.46. The figure uses the equations of the functions.}}

- **Length in $Re$ and $Nu$:** for a bundle, the hydraulic diameter of the channel between the rods, as in the example. For a tube, its diameter.
- **Velocity:** that between the rods, not that in front of the bundle.
- **In a pipe model,** choose `Nus_SinglePhase_2Region` as `HeatTransfer` and set both `Nus_turb` and `Nus_lam`, or choose `Nus` and set `Nus0`. The functions take the `Res[i]` and `Prs[i]` of the model. The defaults, 4.36 and Dittus-Boelter, are not for liquid metals.
- **Laminar flow in a tube:** `Nu_LiquidMetal_Developed_Circular` does not end at the laminar values, 3.66 and 4.36.

## Example

Sodium at 450 °C and 5 m/s along rods of 8 mm with a pitch of 9.6 mm.

{{code nusselt-liquid-metal.mo}}

The Reynolds number is 80 201 and the Peclet number 377. The Nusselt numbers are 8.21 by Borishanskii, 10.73 by Gräber and Rieger, 6.46 by Kazimi and Carelli and 8.83 by Schad. With the third one the heat transfer coefficient is 93 700 W/(m²·K).
