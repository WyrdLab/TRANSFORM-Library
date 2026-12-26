---
title: Critical heat flux and dryout quality
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.CHF.EPRI_flux
kind: correlation
summary: These functions calculate where boiling water stops wetting a heated wall. The result is the critical heat flux at a point of a rod bundle, or the steam quality at which a tube or a bundle dries out.
limit: Each correlation holds for water in its own channel shape and range. There is no message outside.
scope:
  code: Each function against its formula, with all options of EPRI
  validation: Kon'kov with tubes, EPRI with one small bundle
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
checks:
- kind: code
  what: "Critical heat flux by `EPRI_flux`, 155 bar, 3000 kg/(m²·s), heat flux 0.05 to 2 MW/m², no correction factors"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.EPRI_CriticalHeatFlux
  vars: ["unitTests.x[1]", "unitTests.x[6]"]
  page: heat-transfer-correlations
- kind: code
  what: "Critical heat flux by `EPRI_flux` with the factors for the spacer grid, the cold wall and the uneven heat flux, 120 bar, 1500 kg/(m²·s), 0.5 to 2 MW/m²"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.EPRI_CriticalHeatFlux
  vars: ["unitTests.x[2]"]
  page: heat-transfer-correlations
- kind: code
  what: "Critical quality by `EPRI_quality` for the same two cases, 0.5 to 2 MW/m²"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.EPRI_CriticalHeatFlux
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: heat-transfer-correlations
- kind: code
  what: "Critical quality by `Biasi_quality`, 30 to 120 bar, 200 to 5000 kg/(m²·s), both relations"
  reference: The published heat flux solved with the heat balance, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalQuality
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[6]"]
  page: heat-transfer-correlations
- kind: code
  what: "Dryout quality by `Konkov_quality`, 5 to 195 bar, given and default heat flux, forward and backward flow"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.DryoutQuality_Konkov
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: heat-transfer-correlations
- kind: code
  what: "Critical quality by `Biasi_quality` for diameters from 2.1 to 13 mm, and at 60 bar for a flow from 2000 to −2000 kg/(m²·s)"
  reference: The published heat flux solved with the heat balance, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalQuality_Limits
  result: Within 0.02 %
  page: heat-transfer-correlations
- kind: code
  what: "`EPRI_quality` and `EPRI_flux` without flow, 0.2 to 0.8 MW/m²"
  reference: The formulas at 1 kg/(m²·s), calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalQuality_Limits
  result: Within 0.02 %
  page: heat-transfer-correlations
- kind: validation
  what: "Dryout quality by `Konkov_quality` with the measured heat flux, 7949 points in tubes, 4.9 to 196 bar"
  reference: Measured dryout points [Groeneveld2019]
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.DryoutQuality_Konkov
  result: "Mean error −0.026, scatter 0.084"
  note: Errors in steam quality, with the result limited to 0.9 as in the pipe models. Points with a quality above 0.2 and a length above 50 diameters. With the default heat flux the mean error is −0.011 and the scatter 0.092.
  page: heat-transfer-correlations
- kind: validation
  what: "Size of the mean error of the dryout quality for 20 of these points, drawn at random, default heat flux"
  reference: Measured dryout points [Groeneveld2019]
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.DryoutQuality_Konkov
  vars: ["unitTests.x[3]"]
  unit: " "
  note: The calculated quality is the lower one.
  page: heat-transfer-correlations
- kind: validation
  what: "Root mean square error of the dryout quality for the same 20 points"
  reference: Measured dryout points [Groeneveld2019]
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.DryoutQuality_Konkov
  vars: ["unitTests.x[4]"]
  page: heat-transfer-correlations
- kind: validation
  what: "Lowest critical over actual heat flux along the rods by `EPRI_flux` at the measured critical power, bundle of 2 by 2 rods, 121 to 130 bar, average of 11 tests"
  reference: Measured critical powers [OSTI2014]
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.EPRI_CriticalHeatFlux
  vars: ["unitTests.x[5]"]
  note: 1 would be exact. The bundle is calculated as one channel with average conditions.
  page: heat-transfer-correlations
not_covered: |
  - `Biasi_quality` against measurements, and its factors for the perimeters and for the peak.
  - `EPRI_flux` against measurements at other pressures, in larger bundles or by subchannel.
  - The sign of the factor for uneven heat flux against the original report.
  - Fluids other than water.
references:
- {key: Reddy1983, text: "D. G. Reddy, C. F. Fighetti. *Parametric Study of CHF Data, Volume 2: A Generalized Subchannel CHF Correlation for PWR and BWR Fuel Assemblies.* EPRI NP-2609, 1983."}
- {key: Cheng2003, text: "X. Cheng, U. Müller. *Review on Critical Heat Flux in Water Cooled Reactors.* Forschungszentrum Karlsruhe, FZKA 6825, 2003. Pages 26-27."}
- {key: Jauregui2017, text: "V. Jauregui Chavez, U. Imke, J. Jimenez, V. Sanchez-Espinoza. *Implementation and validation of CHF models in the two-phase flow porous media code TWOPORFLOW.* NURETH-17, 2017. Equation 1. [publikationen.bibliothek.kit.edu/1000079291](https://publikationen.bibliothek.kit.edu/1000079291)"}
- {key: Jauregui2022, text: "V. Jauregui Chavez, U. Imke, V. H. Sanchez-Espinoza. *Implementation and validation of CHF-models in the two-phase porous-media code TWOPORFLOW.* Nuclear Engineering and Design 388, 111631, 2022. Equations 2 to 7. [doi:10.1016/j.nucengdes.2021.111631](https://doi.org/10.1016/j.nucengdes.2021.111631)"}
- {key: Koehler1986, text: "W. Koehler, D. Hein. *Influence of the Wetting State of a Heated Surface on Heat Transfer and Pressure Loss in an Evaporator Tube.* NUREG/IA-0003, 1986. Equation 3-2."}
- {key: Groeneveld2019, text: "U.S. Nuclear Regulatory Commission. NUREG/KM-0011, data file ML22264A009."}
- {key: OSTI2014, text: "*Critical Heat Flux Phenomena at High Pressure and Low Mass Fluxes.* OSTI 1183661, 2014. Table 2-4."}
---
## Choosing

| Case | Class |
| --- | --- |
| Rod bundle of a water reactor: critical heat flux at a point | `EPRI_flux` |
| The same bundle: quality at which a given heat flux becomes critical | `EPRI_quality` |
| Heated tube: quality at which the water film dries out | `Konkov_quality` |
| Evenly heated tube of known boiling length | `Biasi_quality` |
| Tubes and bundles from subcooled water to steam, 1 to 210 bar | [Look-up table](../../../Models/Utilities/Groeneveld2006LUT.html) |

Two different things can happen. At low quality or in subcooled water, vapor covers the wall although much liquid is left (departure from nucleate boiling). At high quality the water film on the wall dries out. `EPRI_flux` and the table are for both, `Konkov_quality` only for dryout.

## Equations

**EPRI** [Reddy1983]. $q$ is the local heat flux, $x$ the local and $x_{in}$ the inlet thermodynamic quality:

$$q_{crit} = \frac{A\, F_A - x_{in}}{C\, F_C\, F_g\, F_{nu} + (x - x_{in})/q}, \qquad x_{crit} = A\, F_A - q\, C\, F_C\, F_g\, F_{nu}$$

$$A = 0.5328\, p_r^{0.1212}\, G^{-0.3040 - 0.3285 p_r}, \qquad C = 1.6151\, p_r^{1.4066}\, G^{0.4843 - 2.0749 p_r}$$

$p_r$ is the pressure over the critical pressure. In these formulas the mass flux $G$, without its sign, is in 10⁶ lb/(ft²·h) and heat fluxes are in 10⁶ Btu/(ft²·h). The functions take and give SI units.

| Factor | Turned on by | Value |
| --- | --- | --- |
| Cold wall beside the rod | `cwall = true` | $F_A = G^{0.1}$, $F_C = 1.183\, G^{0.1}$ |
| Spacer grid | `K_g` other than 1 | $F_g = 1.3 - 0.3\, K_g$, with the loss coefficient $K_g$ of the grid |
| Uneven heat flux along the rod | `nu = true` | $F_{nu} = 1 + (1 - Y)/(1 + G)$, with $Y$ = `q_avg`/`q_flux` |

**Kon'kov** [Koehler1986], solved for the quality, with $q$ in kW/m², $p$ in bar, the diameter $D$ in m and $G$ in kg/(m²·s):

$$q = K\, x_{crit}^{-8}\, G^{-2.664}\, (1000 D)^{-0.56}\, e^{b p}$$

| Pressure | $K$ | $b$ |
| --- | --- | --- |
| 4.9 to 29.4 bar | 1.8447·10⁸ | 0.1372 |
| 29.4 to 98 bar | 2.0048·10¹⁰ | −0.0204 |
| 98 to 196 bar | 1.1853·10¹² | −0.0636 |

The lowest of the three laws applies, so the result has no steps. The source prints −0.00636 for the last $b$. That is taken as a misprint, because the laws come close at 98 bar only with −0.0636. The function has rounded constants: its laws change at 30 and 94 bar, and the quality is within 0.3 % of the printed equation.

**Biasi** [Jauregui2022]. The critical heat flux is the larger of two relations, with $p$ in bar and the rest in SI units:

$$q_1 = \frac{15.048 \cdot 10^7\, H}{(100 D)^{n}\, G^{0.6}}\, (1 - x), \qquad q_2 = \frac{2.764 \cdot 10^7}{(100 D)^{n}\, G^{1/6}} \left(\frac{1.468\, F}{G^{1/6}} - x\right)$$

$$F = 0.7249 + 0.099\, p\, e^{-0.032 p}, \qquad H = -1.159 + 0.149\, p\, e^{-0.019 p} + \frac{8.99\, p}{10 + p^2}$$

$n$ is 0.4 for tubes of 10 mm or more and 0.6 for smaller ones. Below 300 kg/(m²·s) only $q_1$ holds [Jauregui2017]. The function solves each relation together with the heat balance $x = 4 q L_B/(G D h_{lv})$ and gives the larger quality. $L_B$ is the boiling length, from the point where the water reaches saturation, and $h_{lv}$ the latent heat. The result is multiplied by `perimeter_htd/perimeter` and by $\sqrt{1/R_f}$, both 1 by default.

## Assumptions and limits

All are for water. Outside its range each formula goes on, without a warning.

| Quantity | EPRI [Cheng2003] | Kon'kov [Koehler1986] | Biasi [Jauregui2022] |
| --- | --- | --- | --- |
| Channel | Square rod bundles, by subchannel | Round tubes | Round tubes, evenly heated |
| Diameter | 8.9 to 14 mm, hydraulic | 4 to 32 mm | 3 to 37.5 mm |
| Pressure | 4 to 170 bar | 4.9 to 196 bar | 2.7 to 140 bar |
| Mass flux in kg/(m²·s) | 300 to 5500 | 200 to 5000 | 100 to 6000 |
| Other | Quality −0.25 to 0.75 | Heat flux below 1200 kW/m² | Length 0.2 to 6 m, quality above $1/(1 + \rho_l/\rho_v)$ |

- **EPRI below the inlet quality:** for $x < x_{in}$ the result can be negative or far too large.
- **A quality above 1** from Biasi, Kon'kov or EPRI means that the wall does not dry out before all water is steam. Limit it where you use it.
- **Kon'kov above 1200 kW/m²:** the real dryout quality is lower than the result.
- **Biasi at 300 kg/(m²·s)** can jump. At 30 bar, 12 mm and a boiling length of 0.5 m it goes from 0.70 to 0.80.
- **Biasi without boiling length:** for `L_B` of zero or less the result is 0.75, a fixed number.
- **Heated walls only:** give a positive heat flux. Zero or a negative one gives a number without meaning.
- **Zero flow:** below 1 kg/(m²·s) the results stay constant. They have no meaning there. The direction of the flow does not matter.
- **`x_th` of `EPRI_quality`** is not used. It will be removed in version 2.0.0, so leave it out and give the inputs after it by name, such as `G = ...`.

## Use

{{figure dryout-quality | Quality at which the wall dries out, for an evenly heated channel that takes in water at saturation. Each correlation is solved together with the heat balance over the boiling length. EPRI is made for rod bundles, the other two for tubes.}}

- **Take the quality that belongs to the heat flux.** `EPRI_flux` uses both. With the quality from the heat balance of an evenly heated channel, the result does not change with the heat flux, and $q_{crit}/q$ is the factor by which the power can rise.
- **Look along the whole channel.** The lowest $q_{crit}/q$ counts. With an uneven heat flux it can lie before the outlet; then set `nu = true` and give `q_avg`, the average heat flux from the inlet to the point.
- **Heated diameter:** the heat balance needs four times the flow area over the heated perimeter. `D_htd` of `Biasi_quality` is this diameter.
- **Heat flux of `Konkov_quality`:** it acts only with the power 1/8. The default of 500 kW/m² is enough for a first result.
- **In a pipe,** the [heat transfer models for boiling](../../../../../../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas_TwoPhase_4Region.html) take the dryout quality as `x_CHF`. The default there is Kon'kov's. For a rod bundle give your own. `EPRI_quality` serves only when its result is well above 0: a smaller one means departure from nucleate boiling, which `x_CHF` cannot describe.

## Example

Water at 155 bar and 290 °C enters a channel between fuel rods, which are heated evenly with 1 MW/m² over 3.6 m.

{{code critical-heat-flux.mo}}

The quality rises from −0.358 to 0.003. At the outlet the critical heat flux is 1.373 MW/m², so the power could be 1.37 times as high before the correlation predicts the crisis there. On the first 1.1 m the quality is below the range of the correlation, −0.25.
