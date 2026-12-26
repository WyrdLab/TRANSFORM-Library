---
title: Critical heat flux from the 2006 look-up table
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Models.Utilities.Groeneveld2006LUT
kind: correlation
summary: This block reads the critical heat flux of water in a tube of 8 mm from a table over pressure, mass flux and quality. Eight optional factors correct it for the diameter, for rod bundles, for the heat flux distribution and for the direction of flow.
limit: All correction factors are off by default. The result is then for a vertical tube of 8 mm, whatever your channel is.
scope:
  code: Printed table values and all eight factors, 70 to 140 bar
  validation: No measurement compared yet beyond those behind the table
not_applicable:
  calculation: The block reads a table. Nothing is divided in space or time.
none:
  validation: The table was made from measurements in tubes [Groeneveld2007]. How well the table and the factors meet measurements is not shown here, and none has been compared yet.
checks:
- kind: code
  what: "Factors 1 to 6, diameter 1 to 31 mm, 3000 to −1500 kg/(m²·s), quality 0 to 0.8"
  reference: Table 3.3 of [IAEA2001], by hand
  note: The source has no factor 1 below 2 mm. The value 1 there is a choice of the library.
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalHeatFlux_CorrectionFactors
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: heat-transfer-correlations
- kind: code
  what: "Factor 7 for −200 kg/(m²·s), quality 0 to 1"
  reference: Table 3.3 of [IAEA2001], by hand
  note: With the void fraction given above, not that of the source.
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalHeatFlux_DownwardFlow
  vars: ["unitTests.x[1]"]
  page: heat-transfer-correlations
- kind: code
  what: "Critical heat flux with factor 8 at 70 bar and a quality of 0.1, −500 to 500 kg/(m²·s)"
  reference: Printed values of the table [Groeneveld2007] and the equation of factor 8 [IAEA2001], by hand
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalHeatFlux_DownwardFlow
  vars: ["unitTests.x[2]"]
  page: heat-transfer-correlations
- kind: code
  what: "The same at 100 bar and −100 kg/(m²·s), quality −0.2 to 1, without and with factor 7"
  reference: Printed values of the table [Groeneveld2007] and the equations of the factors [IAEA2001], by hand
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalHeatFlux_DownwardFlow
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: heat-transfer-correlations
- kind: code
  what: "Critical heat flux while the quality rises from 0.7 to 1.2: 1000 kg/(m²·s) at 70 bar, −2000 kg/(m²·s) at 140 bar with factors 1 and 6, and −100 kg/(m²·s) at 70 bar with factor 8"
  reference: "Values of the table at qualities of 0.7, 0.8, 0.9 and 1, read outside Modelica, times the factors, and 0 above 1"
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.CriticalHeatFlux_AboveSaturation
  result: Within 0.0001 %
  page: heat-transfer-correlations
not_covered: |
  - Measured critical heat fluxes, in tubes and in rod bundles.
  - The table at other pressures than 70, 100 and 140 bar, and between its points.
  - Several factors at the same time, except 7 and 8, and 1 and 6.
references:
- {key: Groeneveld2007, text: "D. C. Groeneveld et al. *The 2006 CHF look-up table.* Nuclear Engineering and Design 237, 1909-1922, 2007. [doi:10.1016/j.nucengdes.2007.02.014](https://doi.org/10.1016/j.nucengdes.2007.02.014)"}
- {key: IAEA2001, text: "*Thermohydraulic Relationships for Advanced Water Cooled Reactors.* IAEA-TECDOC-1203, International Atomic Energy Agency, 2001. Section 3.5 and Table 3.3. [PDF](https://www-pub.iaea.org/MTCD/publications/PDF/te_1203_prn.pdf)"}
---
## Choosing

| Case | Class |
| --- | --- |
| Critical heat flux of water, with the corrections you turn on | `Groeneveld2006LUT` |
| One correction factor alone, in a model of your own | `K_1` to `K_8`: `K_1`, `K_2`, `K_3`, `K_4`, `K_5`, `K_6`, `K_7`, `K_8` |
| A pipe in which the heat flux decides where boiling ends | [Alphas_TwoPhase_3Region_CHFtransition](../../../../../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas_TwoPhase_3Region_CHFtransition.html), which uses the table without factors |
| Rod bundles by a correlation, or dryout quality in tubes | [EPRI_flux and others](../../Functions/TwoPhase/CHF/EPRI_flux.html) |

## Equations

$$q_{crit} = q_{table}(|G|, x, p)\; K_1 K_2 K_3 K_4 K_5 K_6 K_7$$

$G$ is the mass flux, $x$ the thermodynamic quality and $p$ the pressure. The element `use_Ks[i]` turns factor $i$ on; a factor that is off is 1. From [IAEA2001]; in the factors $x$ is limited to 0 to 1:

| Factor | Corrects for | Value |
| --- | --- | --- |
| 1 | Hydraulic diameter $D$ | $\sqrt{0.008/D}$ from 2 to 25 mm, 0.57 above |
| 2 | Rods of diameter $d$ and pitch $P$ | $\left(0.5 + 2 (P - d)/d\right) e^{-x^{1/3}/2}$, at most 1 |
| 3 | Spacer at the distance $L_{sp}$ upstream | $1 + 1.5 \sqrt{K_g}\, (\lvert G \rvert/1000)^{0.2}\, e^{-0.1 L_{sp}/D}$ |
| 4 | Heated length $L$, from $5 D$ on | $\exp\left((D/L)\, e^{2 \varepsilon}\right)$ |
| 5 | Heat flux that changes along the channel | $q_{local}/q_{BLA}$ for $x > 0$ |
| 6 | Heat flux that changes across the bundle | $q_{mean}/q_{max}$ for $x > 0$ |
| 7 | Horizontal flow | $1 - e^{-\sqrt{T_1/3}}$ for $x > 0$ |
| 8 | Slow flow downward | See below |

$$\varepsilon = \frac{x \rho_l}{x \rho_l + (1-x) \rho_v}, \qquad T_1 = \left(\frac{x \rho_l + (1-x) \rho_v}{\rho_v}\right)^2 \frac{f_L\, G^2}{g\, D\, \rho_l (\rho_l - \rho_v) \sqrt{\varepsilon}}$$

$\varepsilon$ is the void fraction when both phases have the same speed, $\rho_l$ and $\rho_v$ are the densities at saturation. $K_g$ is the loss coefficient of the spacer, $f_L$ the friction factor of the channel. $q_{BLA}$ is the average heat flux from the point of saturation to the place of interest.

**Factor 8** acts for $-400 < G < 0$ kg/(m²·s) and $x \ge 0$. It mixes the table value at the actual mass flux with the value for pool boiling. The shares are linear in the mass flux:

$$\frac{|G|}{400}\, q_{table}(|G|, x, p) + \left(1 - \frac{|G|}{400}\right) K_8\, q_{table}(0, 0, p), \qquad K_8 = (1 - \varepsilon)\, C_1$$

$C_1$ is 1 below $\varepsilon = 0.8$ and $(0.8 + 0.2 \rho_l/\rho_v)/(\varepsilon + (1-\varepsilon) \rho_l/\rho_v)$ above.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Pressure | 1 to 210 bar | The table goes on in a straight line, but not below 0, without a warning |
| Mass flux | 0 to 8000 kg/(m²·s), up or down | The same |
| Thermodynamic quality | −0.5 to 1 | The same below. Above 1 the result is 0 |
| Diameter, factor 1 | From 2 mm | Factor 1, which is half its value just above 2 mm. Not usable |
| Length, factor 4 | From five diameters | Factor 1 |

- **Water only.**
- **The factors are approximations.** The source calls 2 and 6 tentative. It says that factor 1 has not been confirmed for the channels of a bundle, and that factor 3 was tested for few spacers [IAEA2001].
- **Factor 4 is not used when factor 3 is on,** because the spacer factor already holds the effect of the length.
- **Factors 5 and 6** are 1 while $q_{BLA}$ or $q_{max}$ is not above 1 W/m², as with the heating off. They are never below 0.
- **Factor 7** takes the void fraction above; the source takes one from another correlation. Without flow the factor is 0 as soon as there is steam.
- **Factor 8:** the source does not say at which mass flux the table value is taken. The block takes the actual one.
- **Factor 8 makes steps,** at a quality of 0 and where the flow turns upward. At 70 bar and −100 kg/(m²·s) the step at a quality of 0 is 24 %.

## Use

{{figure chf-table | Critical heat flux of the table against the quality. The solid line is the value for a tube of 8 mm, the dashed line includes factor 1 for the diameter set here.}}

- **Connect** `P`, `x_th` and `G` as signals or set them by equations. `y` is the critical heat flux in W/m². The library SDF, which reads the table, must be installed.
- **Tube of another diameter:** turn on factor 1. For a short heated length also factor 4.
- **Rod bundle:** factors 1, 2 and 3, and 5 and 6 when the heat flux is uneven. `Pitch` and `D_htr` are the distance and the diameter of the rods, `D_hyd` is the hydraulic diameter of the channel between them.
- **Set the inputs of each factor you turn on.** The run warns when a diameter, the pitch or a heat flux of such a factor is still at its default, 1 m or 1 W/m². It does not warn for `K_g`, `L_sp`, `L_htd` and `f_L`. Factors 4, 7 and 8 need both densities: once there is steam, the run stops unless the liquid is denser than the vapor. For factor 2 a pitch below the rod diameter stops the run.
- **`L_sp` is the distance to the last spacer upstream,** not the distance between two spacers.
- **Use the thermodynamic quality.** It is negative in subcooled water.
- **Margin:** the block compares at given flow and quality. More power also raises the quality, so a power that is higher by the factor $q_{crit}/q$ is usually above the critical one.

## Example

Critical heat flux at 70 bar and 2000 kg/(m²·s) in a vertical tube of 10 mm that is heated over 3 m, while the quality rises from 0 to 0.3.

{{code critical-heat-flux-table.mo}}

It falls from 4.781 to 2.342 MW/m². At a quality of 0.3 the table gives 2.566 MW/m², factor 1 is 0.894 and factor 4 is 1.020.

## Implementation

Between its points the table is read with Akima interpolation, a smooth curve through the points in each direction. At the points the result is the printed value.
