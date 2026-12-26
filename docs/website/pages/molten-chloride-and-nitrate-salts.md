---
title: Molten chloride and nitrate salts, solar salt
class: TRANSFORM.Media.Fluids.NaNO3KNO3.LinearNaNO3KNO3_6040mass_pT
kind: material
summary: Density, heat capacity, viscosity, conductivity and enthalpy of solar salt and of two chloride salts. Fluid models take one of these packages as their `Medium`.
limit: Nothing gives a message outside the range of the data. Solar salt decomposes and the chlorides freeze in reality, while the model goes on with the straight lines.
scope:
  code: Density, conductivity and Prandtl number against the published relations
  validation: No measurement compared yet
not_applicable:
  calculation: The properties are formulas. Nothing is divided in space or time.
none:
  validation: The published relations are themselves fitted to measurements. No measurement has been compared directly yet.
checks:
- kind: code
  what: "Density of solar salt, 450 to 510 °C"
  reference: "Relation of the source [Zavoico2001]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[13]"]
  page: fluid-properties
- kind: code
  what: "Prandtl number of solar salt, 450 to 510 °C"
  reference: "Relations of the source, whose viscosity is a polynomial [Zavoico2001]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[29]"]
  note: The limit is 5.5 % at 450 °C, 3 % at 480 °C and 2.5 % at 510 °C, because the viscosity of the library is a fit.
  page: fluid-properties
- kind: code
  what: "Density of KCl-MgCl₂, 1030 to 1090 K"
  reference: "Relation of the source [Sohal2010]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[8]"]
  page: fluid-properties
- kind: code
  what: "Conductivity of KCl-MgCl₂"
  reference: "Estimate of the source for 700 °C [Williams2006b]"
  test: TRANSFORMTest.Media.Fluids.KClMgCl2_Conductivity
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: fluid-properties
- kind: code
  what: "Prandtl number of KCl-MgCl₂ at 500, 650 and 800 °C, partly beyond the range of the data"
  reference: "Relations of the sources, by hand [Sohal2010] [Williams2006b]"
  test: TRANSFORMTest.Media.Fluids.KClMgCl2_Conductivity
  vars: ["unitTests.x[3]"]
  page: fluid-properties
- kind: code
  what: "Density of `LinearNaClKClMgCl2_30_20_50_pT`, older data, 420 to 610 °C"
  reference: "Relation of the source [Raseman1960]"
  test: TRANSFORMTest.Media.Fluids.Salts_Sources
  vars: ["unitTests.x[6]"]
  page: fluid-properties
- kind: code
  what: "Density of NaCl-KCl-MgCl₂, newer data, 800 to 860 K"
  reference: "Relation of the source [Zhao2020]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[10]"]
  page: fluid-properties
- kind: code
  what: "Prandtl number of the same, 800 to 860 K"
  reference: "Relations of the source, heat capacity at 800 K [Zhao2020]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[26]"]
  page: fluid-properties
- kind: code
  what: "Molar mass of solar salt and of the newer data of NaCl-KCl-MgCl₂"
  reference: "From the composition, by mass for solar salt and by moles for the other, by hand"
  test: TRANSFORMTest.Media.Fluids.MolarMasses
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: fluid-properties
not_covered: |
  - Measurements.
  - Heat capacity, viscosity and conductivity of the older data of NaCl-KCl-MgCl₂. Heat capacity and conductivity were not compared with the paper that they are taken from [Petroski2009].
  - Solar salt below 450 °C and above 510 °C.
  - The compressibility, for which no source is known.
references:
- {key: Zavoico2001, text: "A. B. Zavoico. *Solar Power Tower Design Basis Document.* SAND2001-2100, 2001. Section 1.6.3."}
- {key: Sohal2010, text: "M. S. Sohal et al. *Engineering Database of Liquid Salt Thermophysical and Thermochemical Properties.* INL/EXT-10-18297, 2010."}
- {key: Williams2006b, text: "D. F. Williams. *Assessment of Candidate Molten Salt Coolants for the NGNP/NHI Heat-Transfer Loop.* ORNL/TM-2006/69, 2006. Table 6."}
- {key: Raseman1960, text: "C. J. Raseman et al. *Engineering Experience at Brookhaven National Laboratory in Handling Fused Chloride Salts.* BNL-627, 1960."}
- {key: Petroski2009, text: "R. Petroski, P. Hejzlar, N. E. Todreas. *Thermal hydraulic design of a liquid salt-cooled flexible conversion ratio fast reactor.* Nuclear Engineering and Design 239, 2612-2625, 2009."}
- {key: Zhao2020, text: "Y. Zhao. *Molten Chloride Thermophysical Properties, Chemical Optimization, and Purification.* NREL/TP-5500-78047, 2020. Tables 9 and 12."}
---
## Choosing

Density in kg/m³, heat capacity in J/(kg·K), conductivity in W/(m·K), viscosity in mPa·s:

| Salt | Class | At | Density | Heat capacity | Conductivity | Viscosity |
| --- | --- | --- | --- | --- | --- | --- |
| Solar salt, NaNO₃-KNO₃, 60-40 % by mass | `LinearNaNO3KNO3_6040mass_pT` | 450 °C | 1804 | 1520 | 0.53 | 1.54 |
| KCl-MgCl₂, 67-33 mol % | `LinearKClMgCl2_67_33_pT` | 1030 K | 1530 | 1150 | 0.40 | 1.27 |
| NaCl-KCl-MgCl₂, 30-20-50 mol %, older data | `LinearNaClKClMgCl2_30_20_50_pT` | 550 °C | 1798 | 1005 | 0.39 | 2.08 |
| NaCl-KCl-MgCl₂, 21.6-40.9-37.5 mol %, newer data | `LinearNaClKClMgCl2_30_20_50_pT_option2` | 550 °C | 1651 | 1046 | 0.44 | 3.05 |

- **The two packages of NaCl-KCl-MgCl₂ are two different salts.** The name of the second one says 30-20-50, but its data were measured with 21.6-40.9-37.5 mol % [Zhao2020]. Take the one whose composition is nearer to yours.
- The functions `d_T`, `cp_T`, `eta_T` and `lambda_T` in the `Utilities` packages give one property from the temperature alone. Those of NaCl-KCl-MgCl₂ choose the data with `option`, 1 for the older and 2 for the newer.

## Equations

The density is a straight line in temperature and pressure, and the heat capacity is constant:

$$\rho = \rho_0 \left[1 - \beta (T - T_0) + \kappa (p - p_0)\right]$$

$$h = h_0 + c_p (T - T_0) + \frac{1 - \beta T_0}{\rho_0}(p - p_0)$$

$T_0$ is `reference_T` and $p_0$ = 1 bar is `reference_p`. The density $\rho_0$ and the heat capacity $c_p$ are taken from the functions of the salt at $T_0$: 450 °C for solar salt, 1150 K for KCl-MgCl₂ and 800 K for the two others. $\beta$ is `beta_const`, the thermal expansion; $\kappa$ is `kappa_const`, the compressibility. $h_0 = c_p (T_0 - 273.15\,\mathrm{K})$, so the enthalpy is zero at 0 °C and 1 bar.

The functions, with $T$ in kelvin and $\vartheta$ in °C:

| Class | $\rho$ in kg/m³ | $c_p$ in J/(kg·K) | $\eta$ in mPa·s | $\lambda$ in W/(m·K) |
| --- | --- | --- | --- | --- |
| `LinearNaNO3KNO3_6040mass_pT` [Zavoico2001] | $2090 - 0.636\,\vartheta$ | $1443 + 0.172\,\vartheta$ | $0.121\,e^{1841/T}$ | $0.443 + 1.9 \cdot 10^{-4}\,\vartheta$ |
| `LinearKClMgCl2_67_33_pT` [Sohal2010] | $2000.7 - 0.45709\,T$ | 1150 | $0.1408\,e^{2263/T}$ | 0.40 [Williams2006b] |
| `LinearNaClKClMgCl2_30_20_50_pT` [Raseman1960] | $2226 - 0.778\,\vartheta$ | 1005 [Petroski2009] | $e^{3040/T - 2.96}$ | 0.39 [Petroski2009] |
| `LinearNaClKClMgCl2_30_20_50_pT_option2` [Zhao2020] | $1974 - 0.5878\,\vartheta$ | $1661 - 1.843\,\vartheta + 1.284 \cdot 10^{-3}\,\vartheta^2$ | $0.689\,e^{1224.73/T}$ | $0.811 - 1.066 \cdot 10^{-3}\,\vartheta + 7.151 \cdot 10^{-7}\,\vartheta^2$ |

{{curves | Properties of the salts of this page, calculated with the library. For KCl-MgCl₂ the range drawn, 900 to 1140 K, is that of density and viscosity together; each of them is extrapolated in a part of it. The packages keep the heat capacity at one value, also where the function of the salt changes with temperature.}}

## Assumptions and limits

| Class | Range of the data | Outside |
| --- | --- | --- |
| `LinearNaNO3KNO3_6040mass_pT` | 300 to 600 °C | The formulas go on, without a message |
| `LinearKClMgCl2_67_33_pT` | Density 1030 to 1140 K, viscosity 900 to 1030 K | The same |
| `LinearNaClKClMgCl2_30_20_50_pT` | Density 420 to 610 °C, viscosity 400 to 550 °C | The same |
| `LinearNaClKClMgCl2_30_20_50_pT_option2` | 450 to 700 °C; the heat capacity was measured from 475 to 625 °C | The same |

- **Freezing and decomposition** are not part of any package.
- **Heat capacity of solar salt** at 450 °C is within 2 % of the function from 300 to 600 °C.
- **Heat capacity of the newer NaCl-KCl-MgCl₂** falls from 1092 at 450 °C to 1000 J/(kg·K) at 700 °C. The package keeps 1046.
- **Viscosity of solar salt** is a fit of the polynomial in the source: 8 % lower at 300 °C, 6 % higher near 420 °C, 5 % lower at 550 °C.
- **Conductivity of KCl-MgCl₂** is an estimate from the values of the pure salts [Williams2006b]. Older measurements between 730 and 760 K gave 0.61 to 0.63 W/(m·K), with an uncertainty of 20 % [Sohal2010]. The uncertainty of the estimate is not known.
- **Compressibility.** $\kappa$ = 2.89 · 10⁻¹⁰ 1/Pa is an assumed value. It sets the velocity of sound and the pressure rise in a volume that is full of salt and closed. Do not rely on either.

## Use

- Redeclare the medium of every component of a circuit with the same package.
- **Start values:** set the start temperatures of the components. The defaults, `T_default`, are the reference temperatures above and do not follow a `reference_T` that you change. That of KCl-MgCl₂, 1150 K, is above the range of its data.
- **Closed circuit:** put an expansion tank or a pressure boundary into it. Between 290 and 565 °C solar salt expands by 10 %.
- **Another temperature range:** set `reference_T` to the mean temperature, for example `LinearNaClKClMgCl2_30_20_50_pT_option2(reference_T=923.15)`. The heat capacity is then taken there. The density keeps its line only if `beta_const` is changed as well: it is the fall of the density per kelvin over the density at `reference_T`, here 0.5878/1591.9 = 3.692 · 10⁻⁴ 1/K.
- **Storage tanks:** the same mass of salt needs a larger tank when it is hot, as the example shows. The stored heat follows from one heat capacity; it is within 2 % of the source for solar salt.

## Example

Two tanks store heat with 1000 t of solar salt between 290 and 565 °C.

{{code molten-chloride-and-nitrate-salts.mo}}

The salt stores 116.1 MWh. The integral of the heat capacity of the source over the same range gives 115.8 MWh. The cold tank is 10 K below the range of the source. The salt fills 525 m³ when it is cold and 578 m³ when it is hot.
