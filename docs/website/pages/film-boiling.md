---
title: Heat transfer after dryout (Groeneveld)
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.PostCHF.alpha_Groeneveld
kind: correlation
summary: This function calculates the heat transfer coefficient of a tube wall that has dried out, cooled by steam that carries water drops. The wall temperature acts through the Prandtl number of the vapor at the wall.
limit: The function does not know whether the wall is dry. Before dryout the real coefficient is many times higher.
scope:
  code: Function at two pressures, and in a pipe model at 70 to 150 bar
  validation: Rod bundle, 44 to 134 bar
not_applicable:
  calculation: The function evaluates a formula. Nothing is divided in space or time.
checks:
- kind: code
  what: "Coefficient with given properties of water at 70 bar (quality 0.6, reversed flow) and at 5 bar (quality 0.2)"
  reference: The formula, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.PostCHF_FourRegions
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: wall-heat-transfer-models
- kind: code
  what: "Coefficient in `Alphas_TwoPhase_4Region`, water at 70 bar, wall 250 K above and 20 K below saturation and at 1150 K"
  reference: The formula with steam properties of another code, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.PostCHF_FourRegions
  vars: ["unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: wall-heat-transfer-models
- kind: code
  what: "Coefficient with given properties of water at 70 bar, quality 0 to 0.2, 1000 kg/(m²·s)"
  reference: The formula, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalQuality_Limits
  result: Within 0.02 %
  page: heat-transfer-correlations
- kind: code
  what: "Coefficient in `Alphas_TwoPhase_4Region` divided by the value of a look-up table, 70, 100 and 150 bar"
  reference: Look-up table for film boiling in tubes [IAEA2001]
  test: TRANSFORMTest.Fluid.ClosureRelations.Dryout_Regions
  vars: ["unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  show: value
  unit: " "
  note: 1.11 at 70 bar, 1.00 at 100 bar and 1.29 at 150 bar.
  page: wall-heat-transfer-models
- kind: code
  what: "Coefficient in `Alphas_TwoPhase_4Region` at 19 levels of a rod bundle, 44 to 134 bar, quality 0.47 to 0.89, `x_CHF` = 0.2"
  reference: The same formula calculated in the report of the experiment [Yoder1982]
  test: TRANSFORMTest.Experiments.RodBundle_FilmBoiling
  vars: ["alpha_4Region"]
  page: experiments/rod-bundle-film-boiling
- kind: validation
  what: "Coefficient in a rod bundle, quality 0.47 to 0.9, 226 to 806 kg/(m²·s), 19 levels, calculated over measured"
  reference: Measured rod temperatures and heat fluxes [Yoder1982]
  test: TRANSFORMTest.Experiments.RodBundle_FilmBoiling
  result: "Mean 0.88, single levels 0.63 to 1.07"
  note: The measured wall temperature is given. At 11 of the levels the mass flux is below the range of the correlation.
  page: experiments/rod-bundle-film-boiling
not_covered: |
  - Measurements in a single tube, and the quality at which the wall dries out.
  - The temperature of the steam, which is hotter than saturation at low mass flux.
  - Downward and horizontal flow. The code checks with reversed flow only show that the sign has no effect.
references:
- {key: VDI2010, text: "*VDI Heat Atlas*, 2nd edition, 2010. Section H3.6."}
- {key: IAEA2001, text: "*Thermohydraulic Relationships for Advanced Water Cooled Reactors.* IAEA-TECDOC-1203, International Atomic Energy Agency, 2001. Equation 25 and Table 4.7. [PDF](https://www-pub.iaea.org/MTCD/publications/PDF/te_1203_prn.pdf)"}
- {key: Groeneveld2003, text: "D. C. Groeneveld, L. K. H. Leung, A. Z. Vasić, Y. J. Guo, S. C. Cheng. *A look-up table for fully developed film-boiling heat transfer.* Nuclear Engineering and Design 225, 83-97, 2003. [doi:10.1016/S0029-5493(03)00149-3](https://doi.org/10.1016/S0029-5493(03)00149-3)"}
- {key: Yoder1982, text: "G. L. Yoder, D. G. Morris, C. B. Mullins, L. J. Ott, D. A. Reed. *Dispersed Flow Film Boiling in Rod Bundle Geometry: Steady State Heat Transfer Data and Correlation Comparisons.* NUREG/CR-2435, ORNL-5822, 1982."}
---
## Equations

The correlation of Groeneveld [VDI2010] [IAEA2001] is

$$\alpha = 0.00327\, \frac{\lambda_v}{D} \left[\frac{|G|\, D}{\mu_v} \left(x + \frac{\rho_v}{\rho_l} (1 - x)\right)\right]^{0.9} Pr_{w}^{1.32}\; Y^{-1.5}$$

$$Y = 1 - 0.1 \left[\left(\frac{\rho_l}{\rho_v} - 1\right) (1 - x)\right]^{0.4}$$

$G$ is the mass flux, `m_flow` over `crossArea`, $D$ the hydraulic diameter and $x$ the steam quality. $\lambda_v$, $\mu_v$ and $\rho_v$ are the conductivity, viscosity and density of saturated vapor, $\rho_l$ the density of saturated liquid. $Pr_w$ is the Prandtl number of vapor at the wall temperature.

The bracket is the Reynolds number of vapor that moves with the drops at one speed. Vapor and drops are taken as equally hot, so the heat flux is

$$q = \alpha\, (T_{wall} - T_{sat})$$

## Assumptions and limits

| Quantity | Range [IAEA2001] | Outside |
| --- | --- | --- |
| Fluid and channel | Water flowing upward in vertical tubes and annular gaps | The formula goes on, without a warning |
| Pressure | 34 to 215 bar | The formula goes on, without a warning. At low pressure $Y$ is held at 0.25 |
| Mass flux | 700 to 5300 kg/(m²·s) | The formula goes on, without a warning |
| Quality | 0.1 to 0.9 | The formula goes on, without a warning. Below 0 and above 1 it has no meaning |

The output `status` shows where the vapor may be hotter than the drops, so that the real coefficient is lower [VDI2010]:

| `status` | Meaning |
| --- | --- |
| 0 | Both limits kept. The range above is not checked |
| 1 | Density ratio $\rho_l/\rho_v$ above 6. For water this is below about 150 bar |
| 10 | Mass flux below 2000 kg/(m²·s) |
| 11 | Both |

- **Spread:** compared with a look-up table for tubes of 8 mm [Groeneveld2003], the function gives 1.16 times the table on average. 90 % of the results lie between 0.78 and 1.73 times the table. This was calculated outside Modelica, with the water properties of CoolProp, at 1200 points of the table: 50 to 200 bar, 1000 to 5000 kg/(m²·s), quality 0.1 to 0.8, wall 100 to 500 K above saturation.
- **Exponent:** the function has 0.9 as in [VDI2010]. With 0.901 as in [IAEA2001] the result is about 1 % higher.
- **Radiation** from the wall has no term of its own.

## Use

{{figure film-coefficient | Heat transfer coefficient after dryout in a tube of 8 mm. The dots are values of the look-up table [Groeneveld2003]. The dashed line is Dittus-Boelter with the properties of saturated vapor, at the speed of the mixture.}}

- **Decide first whether the wall is dry.** The quality at dryout comes from the [functions for the critical heat flux](../CHF/EPRI_flux.html) or from a measurement.
- **Prandtl number at the wall:** take it for vapor at the pressure of the fluid and the wall temperature, not below saturation. The properties of the vapor are those at saturation.
- **When the heat flux is given,** the wall temperature is the solution of an equation, as in the example. Start it well above saturation, so that the state at the wall is vapor. The water of the Modelica Standard Library stops the run for a wall above 1073 K at 100 bar and more.
- **In a pipe,** [Alphas_TwoPhase_4Region](../../../../../../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas_TwoPhase_4Region.html) uses this function between dryout and almost dry steam. It mixes it with the boiling coefficient over `x_CHF` ± `dx_CHF` and with the vapor coefficient from a quality of 0.9 to 1. For a wall that is dry from a known quality on, set `x_CHF` to that quality less `dx_CHF` (0.1). Set to the quality itself, a wall just past dryout is calculated much too cold.

## Example

A tube of 10 mm carries water at 70 bar with 1000 kg/(m²·s). It has dried out, the quality is 0.7 and the wall is heated with 500 kW/m².

{{code film-boiling.mo}}

The coefficient is 3073 W/(m²·K) and the wall is at 449 °C, 163 K above saturation. `status` is 11: the density ratio is 20 and the mass flux is below 2000 kg/(m²·s), so the real wall can be hotter.
