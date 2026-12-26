---
title: Turbulent Nusselt numbers for tubes
class: TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow.Nu_DittusBoelter
kind: correlation
summary: These functions calculate the Nusselt number of developed turbulent flow in a smooth tube from the Reynolds and Prandtl numbers. Two of them add a correction for a wall that is much hotter or colder than the fluid, one for liquids and one for gases.
limit: For turbulent flow only, above a Reynolds number of about 10 000, for hydrogen and helium with `Nu_McCarthyWolf` above 4000. There is no message below it.
scope:
  code: Formulas for air, a hot gas and a liquid
  validation: No measurement compared yet beyond those behind the formulas
not_applicable:
  calculation: The functions evaluate formulas. Nothing is divided in space or time.
none:
  validation: No measured heat transfer has been compared with these functions yet. The figure under Use shows how far they are from a newer correlation.
checks:
- kind: code
  what: "`Nu_DittusBoelter` in a pipe model with air, exponent 0.4: heat flow at a warm and at a cool wall, Nusselt number at the cool one"
  reference: The formula, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.WallHeat_OneSurface
  vars: ["unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]"]
  page: wall-heat-transfer-models
- kind: code
  what: "Nusselt number by `Nu_SiederTate`, Reynolds number 20 000 to 80 000, viscosity ratio 0.5 to 2.5"
  reference: The formula with the factor 0.027, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.SinglePhase_Nusselt
  vars: ["unitTests.x[7]"]
  page: single-phase-nusselt
- kind: code
  what: "Nusselt number by `Nu_McCarthyWolf`, Reynolds number 10 000 to 200 000, wall at one to four times the temperature of the gas"
  reference: The formula, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.McCarthyWolf_Coefficients
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: wall-heat-transfer-models
- kind: code
  what: "The same with another factor and other exponents"
  reference: The formula, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.HeatTransfer.McCarthyWolf_Coefficients
  vars: ["unitTests.x[3]"]
  page: wall-heat-transfer-models
not_covered: |
  - Measured heat transfer.
  - Which factor of Sieder-Tate, 0.027 or 0.023, is the better one.
  - `Nu_DittusBoelter` with coefficients other than the defaults, so also not with 0.3 for a cooled fluid.
references:
- {key: Lienhard2024, text: "J. H. Lienhard IV, J. H. Lienhard V. *A Heat Transfer Textbook*, 6th edition, Phlogiston Press, 2024. Section 7.3. [ahtt.mit.edu](https://ahtt.mit.edu)"}
- {key: McCarthy1960, text: "J. R. McCarthy, H. Wolf. *The Heat Transfer Characteristics of Gaseous Hydrogen and Helium.* Report RR-60-12, 1960. [osti.gov/biblio/4842792](https://www.osti.gov/biblio/4842792)"}
- {key: Rohsenow1998, text: "W. M. Rohsenow, J. P. Hartnett, Y. I. Cho. *Handbook of Heat Transfer*, 3rd edition, McGraw-Hill, 1998, as quoted by the Python library `ht`."}
---
## Choosing

| Case | Class |
| --- | --- |
| Wall temperature close to that of the fluid | `Nu_DittusBoelter` |
| Liquid with a much hotter or colder wall | `Nu_SiederTate` |
| Gas with a much hotter wall | `Nu_McCarthyWolf` |
| Any flow, also laminar, or close to the inlet | [Nu_Overall_Local_Developed_Circular](Nu_Overall_Local_Developed_Circular.html) |
| Liquid metal | [Nu_LiquidMetal_Developed_Circular](Nu_LiquidMetal_Developed_Circular.html) |

In a pipe model, choose one of the [heat transfer models for pipes](../../../../../../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Nus_SinglePhase_2Region.html) instead.

## Equations

All coefficients are inputs. With the default values:

$$Nu_{DittusBoelter} = 0.023\, Re^{0.8} Pr^{0.4}$$

$$Nu_{SiederTate} = 0.027\, Re^{0.8} Pr^{1/3} \left(\frac{\mu_b}{\mu_w}\right)^{0.14}$$

$$Nu_{McCarthyWolf} = 0.025 \cdot 1.06\, Re^{0.8} Pr^{0.4} \left(\frac{T_b}{T_w}\right)^{0.55}$$

$Re$ and $Pr$ are the Reynolds and Prandtl numbers, $\mu$ is the viscosity and $T$ the temperature in kelvin. The index b stands for the mean temperature of the fluid, the index w for the temperature of the wall. The heat transfer coefficient follows from $\alpha = Nu\, \lambda/D$, with the conductivity $\lambda$ of the fluid and the diameter $D$.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Reynolds number | Above about 10 000. McCarthy-Wolf: 4000 to 1 500 000 [McCarthy1960] | The formulas go on, without a warning. At zero flow the result is 0. A negative value stops the run |
| Prandtl number | 0.67 to 100 for Dittus-Boelter [Lienhard2024] | The formula goes on, without a warning. Not for liquid metals |
| McCarthy-Wolf: gas and wall | Hydrogen and helium, wall at 1.6 to 11.1 times the temperature of the gas [McCarthy1960] | The formula goes on, without a warning. A wall colder than the gas is outside; `TemperatureRatio = 1` switches the correction off there |

- **Error:** formulas of this kind had errors of up to +25 % and −40 % [Lienhard2024].
- **Developed flow:** close behind the inlet the heat transfer is higher. Only `Nu_McCarthyWolf` has a factor for it, the constant `B`. Its default, 1.06, is the value 10 diameters from the inlet.
- **Smooth tubes:** a rough wall increases the heat transfer.

## Use

{{figure turbulent-spread | Dittus-Boelter for a heated fluid, and Sieder-Tate with the factor 0.027, compared with the correlation of Gnielinski for smooth tubes. That one reproduces more than 90 % of the measurements with liquids within 20 %, the gray band [Lienhard2024].}}

- **All properties at the mean temperature of the fluid.** Only $\mu_w$ belongs to the wall. The length in $Re$ and $Nu$ is the diameter.
- **Fluid that is cooled:** set `beta = 0.3` in `Nu_DittusBoelter`. The default 0.4 is for a fluid that is heated.
- **Factor of Sieder-Tate:** the default 0.027 is from [Rohsenow1998]. The textbook gives 0.023 [Lienhard2024]; set `A = 0.023` for it. The default is 17 % higher.
- **Direction of the ratios:** both are fluid over wall. A hot wall raises the result for a liquid and lowers it for a gas.
- **McCarthy-Wolf far from the inlet:** set `B = 1`. The source gives the factor 0.025 for developed flow [McCarthy1960].

## Example

Water at 300 K in a tube with a wall at 400 K, and helium at 300 K in a tube with a wall at 900 K. Each is calculated without and with the correction for the wall. Sieder-Tate has the factor 0.023 of the textbook, McCarthy-Wolf `B = 1`; both are not the defaults.

{{code nusselt-turbulent.mo}}

For the water, at a Reynolds number of 37 287, Dittus-Boelter gives a Nusselt number of 211.6. Sieder-Tate gives 188.1 without and 227.6 with the correction. For the helium, at 159 155, McCarthy-Wolf gives 307.1 without and 167.8 with the correction.
