---
title: Molten fluoride salts (FLiBe, FLiNaK and others)
class: TRANSFORM.Media.Fluids.FLiBe.LinearFLiBe_pT
kind: material
summary: Density, heat capacity, viscosity, conductivity and enthalpy of liquid fluoride salts, clean and with uranium and thorium. Fluid models take one of these packages as their `Medium`.
limit: No package with the name `Linear...` gives a message below the melting point. The model goes on with the properties of a liquid, although the salt would be frozen.
scope:
  code: Density, Prandtl number and enthalpy against the published relations
  validation: No measurement compared yet
not_applicable:
  calculation: The properties are formulas. Nothing is divided in space or time.
none:
  validation: The published relations are themselves fitted to measurements or estimated. No measurement has been compared directly yet.
checks:
- kind: code
  what: "Density of the two FLiBe coolant salts, 800 to 860 K"
  reference: "Relations of the sources [Williams2006a] [Bettis1972]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "Density of the two FLiBe fuel salts, 800 to 860 K"
  reference: "Relations of the sources [Bettis1972] [Compere1975]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: fluid-properties
- kind: code
  what: "Density of FLiNaK, KF-ZrF4 and NaF-ZrF4, 800 to 860 K"
  reference: "Relations of the source [Williams2006b]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[7]", "unitTests.x[9]", "unitTests.x[11]"]
  page: fluid-properties
- kind: code
  what: "Prandtl number of the four FLiBe salts, which combines heat capacity, viscosity and conductivity, 800 to 860 K"
  reference: "Relations of the sources [Williams2006a] [Bettis1972] [Compere1975]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[19]", "unitTests.x[20]", "unitTests.x[21]", "unitTests.x[22]"]
  page: fluid-properties
- kind: code
  what: "Prandtl number of FLiNaK, 800 to 860 K"
  reference: "Relations of the sources [Williams2006a] [Williams2006b]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[23]"]
  page: fluid-properties
- kind: code
  what: "Prandtl number of KF-ZrF4 and NaF-ZrF4, 800 to 860 K"
  reference: "Relations of the sources [Williams2006a] [Williams2006b]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[25]", "unitTests.x[27]"]
  page: fluid-properties
- kind: code
  what: "Enthalpy of NaF-ZrF4, 800 to 1000 K"
  reference: "Measured heat capacity of the source, by hand [Williams2006b]"
  test: TRANSFORMTest.Media.Fluids.Salts_Sources
  vars: ["unitTests.x[1]"]
  page: fluid-properties
- kind: code
  what: "Constant viscosity and conductivity of `ConstantPropertyLiquidNaFNaBF4`"
  reference: "Relation of the source at 813 K, and its value measured at 894 K [Williams2006b]"
  test: TRANSFORMTest.Media.Fluids.Salts_Sources
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "Heat capacity at constant volume of FLiNaK at 50 bar, and its temperature from the entropy, 600 and 1000 K"
  reference: "Equation below, by hand; for the temperature the one that the entropy was calculated from"
  test: TRANSFORMTest.Media.Fluids.LinearFluid_EntropyAndCv
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: fluid-properties
- kind: code
  what: "Molar mass of the two fuel salts, that of the experiment with the nominal 64-30-5-1 mol %, and of `ConstantPropertyLiquidFLiBe`"
  reference: "Sum over the composition, by hand"
  test: TRANSFORMTest.Media.Fluids.MolarMasses
  vars: ["unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "Internal energy of FLiNaK, and derivatives of its density by temperature, pressure and enthalpy, at 200 bar, 700 to 1100 K"
  reference: "Differences of the density equation, and h − p/ρ, outside Modelica"
  test: TRANSFORMTest.Media.Fluids.LinearFluid_DensityDerivatives
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: fluid-properties
- kind: code
  what: "Velocity of sound and heat capacity at constant volume of FLiNaK at 200 bar, 700 to 1100 K"
  reference: "Thermodynamic relations, outside Modelica"
  test: TRANSFORMTest.Media.Fluids.LinearFluid_VelocityOfSound
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "Temperature of a volume of `ConstantPropertyLiquidFLiBe` or `ConstantPropertyLiquidNaFNaBF4` that is heated, and of FLiBe with a flow through it"
  reference: "Energy balance, by hand"
  test: TRANSFORMTest.Media.Fluids.ConstantLiquids_StoredHeat
  vars: ["unitTests.x[2]", "unitTests.x[3]", "unitTests.x[5]"]
  page: fluid-properties
- kind: code
  what: "The same two liquids in a volume with a fixed start (`FixedInitial`) but no start temperature: they start at 950 and 813 K"
  reference: "Energy balance, by hand"
  test: TRANSFORMTest.Media.Fluids.ConstantLiquids_DefaultStart
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: fluid-properties
not_covered: |
  - Measurements.
  - Density and Prandtl number against the sources below 800 K and above 860 K.
  - The compressibility, for which no source is known.
  - Density and heat capacity of `ConstantPropertyLiquidNaFNaBF4`.
  - Change of the properties by fission products, corrosion or a change of the composition.
references:
- {key: Williams2006a, text: "D. F. Williams, L. M. Toth, K. T. Clarno. *Assessment of Candidate Molten Salt Coolants for the Advanced High-Temperature Reactor (AHTR).* ORNL/TM-2006/12, 2006. Equation 6, Tables 4, 7 and 8, Figure 10."}
- {key: Williams2006b, text: "D. F. Williams. *Assessment of Candidate Molten Salt Coolants for the NGNP/NHI Heat-Transfer Loop.* ORNL/TM-2006/69, 2006. Tables 3 to 5, Figure 11."}
- {key: Bettis1972, text: "E. S. Bettis, L. G. Alexander, H. L. Watts. *Design Studies of a Molten-Salt Reactor Demonstration Plant.* ORNL-TM-3832, 1972. Table 3."}
- {key: Compere1975, text: "E. L. Compere et al. *Fission Product Behavior in the Molten Salt Reactor Experiment.* ORNL-4865, 1975. Table 2.1."}
---
## Choosing

Compositions in mol %. Values at 900 K for the linear packages, and the fixed values for the constant ones: density in kg/m³, heat capacity in J/(kg·K), conductivity in W/(m·K), viscosity in mPa·s.

| Salt | Class | Density | Heat capacity | Conductivity | Viscosity |
| --- | --- | --- | --- | --- | --- |
| FLiBe, LiF-BeF₂ 67-33, 99.995 % lithium-7 | `LinearFLiBe_pT` | 1973 | 2416 | 1.08 | 7.5 |
| FLiBe, LiF-BeF₂ 66-34, 99.99 % lithium-7 | `LinearFLiBe_9999Li7_pT` | 1951 | 2386 | 1.00 | 7.5 |
| Fuel salt of the Molten Salt Reactor Experiment, LiF-BeF₂-ZrF₄-UF₄ 64-30-5-0.8 | `LinearFLiBe_64LiF_30BeF2_5ZrF4_1UF4_CrFeNi` | 2253 | 2386 | 1.00 | 7.5 |
| Fuel salt with thorium, LiF-BeF₂-ThF₄-UF₄ 71.5-16-12-0.5 | `LinearFLiBe_12Th_05U_pT` | 3352 | 1340 | 1.30 | 10.3 |
| FLiNaK, LiF-NaF-KF 46.5-11.5-42 | `LinearFLiNaK_pT` | 2072 | 2010 | 0.88 | 4.1 |
| KF-ZrF₄ 58-42 | `LinearKFZrF4_pT` | 2860 | 1051 | 0.42 | 5.4 |
| NaF-ZrF₄ 59.5-40.5 | `LinearNaFZrF4_pT` | 3027 | 1172 | 0.46 | 6.4 |
| FLiBe, all properties constant | `ConstantPropertyLiquidFLiBe` | 1948 | 2380 | 1.11 | 6.0 |
| NaF-NaBF₄ 8-92, all properties constant | `ConstantPropertyLiquidNaFNaBF4` | 1871 | 1507 | 0.40 | 1.38 |

- Take a `Linear...` package unless you compare with a calculation that has constant properties. With a constant density there is no natural circulation.
- The functions `d_T`, `cp_T`, `eta_T` and `lambda_T` in the `Utilities` package of each salt give one property from the temperature alone, without a medium.

## Equations

**Linear packages.** The density is a straight line in temperature and pressure, and the heat capacity is constant:

$$\rho = \rho_0 \left[1 - \beta (T - T_0) + \kappa (p - p_0)\right]$$

$$h = h_0 + c_p (T - T_0) + \frac{1 - \beta T_0}{\rho_0}(p - p_0)$$

$T_0$ = 800 K (`reference_T`) and $p_0$ = 1 bar (`reference_p`). The density $\rho_0$ and the heat capacity $c_p$ are taken from the functions of the salt at $T_0$. $\beta$ is `beta_const`, the thermal expansion; $\kappa$ is `kappa_const`, the compressibility. $h_0 = c_p (T_0 - 273.15\,\mathrm{K})$, so the enthalpy is zero at 0 °C and 1 bar. The heat capacity at constant volume follows from the others:

$$c_v = c_p - \frac{T \beta^2 \rho_0}{\kappa \rho^2}$$

The functions of the salts, with $T$ in kelvin and $\vartheta$ in °C:

| Class | $\rho$ in kg/m³ | $\eta$ in mPa·s | $\lambda$ in W/(m·K) | Source |
| --- | --- | --- | --- | --- |
| `LinearFLiBe_pT` | $2413 - 0.4884\,T$ | $0.116\,e^{3755/T}$ | $0.63 + 0.0005\,T$ | [Williams2006a] |
| `LinearFLiBe_9999Li7_pT` | $2328.6 - 0.4198\,T$ | $0.1160\,e^{3755/T}$ | 1.004 | [Bettis1972] |
| `LinearFLiBe_64LiF_30BeF2_5ZrF4_1UF4_CrFeNi` | $2575 - 0.513\,\vartheta$ | $0.116\,e^{3755/T}$ | 1.0 | [Compere1975] |
| `LinearFLiBe_12Th_05U_pT` | $3956.7 - 0.6718\,T$ | $0.1090\,e^{4090/T}$ | 1.298 | [Bettis1972] |
| `LinearFLiNaK_pT` | $2729 - 0.73\,T$ | $0.040\,e^{4170/T}$ | $0.43 + 0.0005\,T$ | [Williams2006a] [Williams2006b] |
| `LinearKFZrF4_pT` | $3658 - 0.887\,T$ | $0.159\,e^{3179/T}$ | $-0.032 + 0.0005\,T$ | [Williams2006a] [Williams2006b] |
| `LinearNaFZrF4_pT` | $3827 - 0.889\,T$ | $0.0767\,e^{3977/T}$ | $0.0052 + 0.0005\,T$ | [Williams2006a] [Williams2006b] |

**Constant packages.** All properties have one value. Enthalpy and internal energy are both $c_p (T - 298.15\,\mathrm{K})$ and do not depend on the pressure.

{{curves | Properties of the salts of this page, calculated with the library.}}

## Assumptions and limits

| Class | Liquid or valid from | Outside |
| --- | --- | --- |
| `LinearFLiBe_pT` | 460 °C | The straight lines go on, without a message |
| `LinearFLiBe_64LiF_30BeF2_5ZrF4_1UF4_CrFeNi` | 434 °C | The same |
| `LinearFLiNaK_pT` | 454 °C | The same |
| `LinearKFZrF4_pT` | 390 °C | The same |
| `LinearNaFZrF4_pT` | 500 °C | The same |
| `LinearFLiBe_9999Li7_pT`, `LinearFLiBe_12Th_05U_pT` | The source gives no range | The same |
| `ConstantPropertyLiquidFLiBe` | 850 to 1050 K | The run stops with a message |
| `ConstantPropertyLiquidNaFNaBF4` | 658 to 1600 K | The run stops with a message |

- **The message comes from the components.** A function of a package that you call alone gives a number outside the range, without a message.
- **Freezing and boiling** are not part of any package. The sources give no upper limit for the density.
- **Heat capacity.** One value for all temperatures. For `LinearKFZrF4_pT` it is an estimate from the composition, not a measurement [Williams2006b].
- **Conductivity.** For `LinearFLiBe_pT`, `LinearFLiNaK_pT`, `LinearKFZrF4_pT` and `LinearNaFZrF4_pT` it is a general equation for halide salts, $0.0005\,T + 32/M - 0.34$ with the molar mass $M$ in g/mol. FLiBe: 1.07 at 600 °C, measured 1.0. FLiNaK: 0.82 at 500 °C, measured 0.60. KF-ZrF₄ and NaF-ZrF₄ have no measurement; a second estimate of the same report is about 30 % lower [Williams2006a].
- **Fuel salt of the experiment.** The source estimates a precision of 1 % for the density, 3 % for the heat capacity, 7 % for the viscosity and 10 % for the conductivity [Compere1975].
- **Viscosity of `LinearFLiBe_pT` and `LinearKFZrF4_pT`.** The report prints the first factor ten times smaller than in the table above. That would give a tenth of the values which the same report lists for such salts, so the library uses the larger factor [Williams2006a].
- **Viscosity of `LinearNaFZrF4_pT`** was measured with 57-43 mol % [Williams2006a].
- **Compressibility.** $\kappa$ = 2.89 · 10⁻¹⁰ 1/Pa is an assumed value, except for the fuel salt of the experiment with 5.51 · 10⁻¹¹ 1/Pa. It sets the velocity of sound and the pressure rise in a volume that is full of salt and closed. Do not rely on either.
- **Fuel salts** keep the properties of the fresh salt.

## Use

- Redeclare the medium of every component of a circuit with the same package: `redeclare package Medium = TRANSFORM.Media.Fluids.FLiBe.LinearFLiBe_pT`.
- **Start values:** set the start temperatures of the components. The default is 800 K for the linear packages, 950 K for `ConstantPropertyLiquidFLiBe` and 813 K for `ConstantPropertyLiquidNaFNaBF4`.
- **Closed circuit:** put an expansion tank or a pressure boundary into it. The salts expand by 2 to 3.4 % per 100 K, and a circuit that is full cannot take it up.
- **Frozen salt:** no component tells you. Compare the lowest temperature of the circuit with the table above.
- **Trace substances:** name them with `extraPropertiesNames` where you declare the package, for example `package Medium = TRANSFORM.Media.Fluids.FLiBe.LinearFLiBe_pT(extraPropertiesNames={"Tritium"})`.
- **Another temperature range:** the density line is that of the source over the whole range, so `reference_T` does not need to be changed.

## Example

50 kg/s of FLiBe at 600 °C flow through a channel in which 5 MW are released.

{{code molten-fluoride-salts.mo}}

The salt leaves with 914.54 K. By hand: 873.15 K + 5 MW/(50 kg/s · 2416 J/(kg·K)) = 914.54 K. Its density falls to 1966 kg/m³, 1 % less than at the inlet.
