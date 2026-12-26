---
title: Solubility and diffusion of gases in liquids and metals
class: TRANSFORM.Media.ClosureModels.HenrysLawCoefficient.Models.ExponentialTemperature
kind: correlation
summary: These models give how much of a gas dissolves in a liquid (Henry's law) or in a metal (Sieverts' law), and how fast it diffuses there, as functions of temperature. They hold published data for hydrogen, tritium and hydrogen fluoride.
limit: The temperature range of the data is not checked. Two sources of one metal can differ much. The rows for diffusion in austenitic steel differ by a factor of 3 to 5.
scope:
  code: The models against their equations, six metals against published values
  validation: One metal compared with measurements
not_applicable:
  calculation: The models evaluate a formula. Nothing is divided in space or time.
checks:
- kind: code
  what: "Henry's coefficient of hydrogen and of hydrogen fluoride in FLiBe by `ExponentialInverseTemperature`, 800 and 1000 K"
  reference: "Published relation, by hand [Stempien2015]"
  test: TRANSFORMTest.Media.HenrysLaw_InverseTemperature
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: henrys-law
- kind: code
  what: "The same model with own coefficients, 800 and 1000 K"
  reference: "Equation below, by hand"
  test: TRANSFORMTest.Media.HenrysLaw_InverseTemperature
  vars: ["unitTests.x[3]"]
  page: henrys-law
- kind: code
  what: "Henry's coefficient of hydrogen in FLiNaK, and own coefficients, by `ArrheniusEquation`, 700 to 1000 K"
  reference: "Equation below, by hand, with the coefficients of [Stempien2015]"
  test: TRANSFORMTest.Media.SolubilityAndDiffusion_Coefficients
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: henrys-law
- kind: code
  what: "Henry's coefficient of hydrogen and of hydrogen fluoride in FLiBe, and own coefficients, by `ExponentialTemperature_withT_reference`, 700 to 1000 K"
  reference: "Equation below, by hand, with the coefficients of [Stempien2015]"
  test: TRANSFORMTest.Media.SolubilityAndDiffusion_Coefficients
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: henrys-law
- kind: code
  what: "`GenericCoefficient` of Henry's law, Sieverts' law and diffusion, with values that change in time"
  reference: "The values given"
  test: TRANSFORMTest.Media.SolubilityAndDiffusion_Coefficients
  vars: ["unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: henrys-law
- kind: code
  what: "Diffusion of tritium fluoride in FLiBe, and own coefficients, by `PowerLawTemperature`"
  reference: "Equation below, by hand, with the coefficients of [Stempien2015]"
  test: TRANSFORMTest.Media.Saturation_PowerLaw
  vars: ["unitTests.x[9]", "unitTests.x[10]"]
  page: fluid-properties
- kind: code
  what: "Sieverts' coefficient of hydrogen in vanadium, row 13, 700 to 880 K"
  reference: "Equation below, by hand, with the coefficients of Veleckis and Edwards quoted in [Fuerst2025]"
  test: TRANSFORMTest.Media.SolubilityAndDiffusion_Coefficients
  vars: ["unitTests.x[10]"]
  page: henrys-law
- kind: code
  what: "The same in aluminum at 25 °C, row 12"
  reference: "Largest of the published values [SanMarchi2007]"
  test: TRANSFORMTest.Media.SolubilityInMetals
  vars: ["unitTests.x[1]"]
  page: henrys-law
- kind: code
  what: "The same in alpha zirconium, row 18, 620 to 1060 K"
  reference: "Relation of the source [Kearns1967]"
  test: TRANSFORMTest.Media.SolubilityInMetals
  vars: ["unitTests.x[2]"]
  page: henrys-law
- kind: code
  what: "The same in copper, row 17, 620 to 1060 K"
  reference: "Published relation [Sandia]"
  test: TRANSFORMTest.Media.SolubilityInMetals
  vars: ["unitTests.x[3]"]
  page: henrys-law
- kind: code
  what: "The same in nickel, row 16, 620 to 1060 K"
  reference: "Published relation [Louthan1975]"
  test: TRANSFORMTest.Media.SolubilityInMetals
  vars: ["unitTests.x[4]"]
  page: henrys-law
- kind: code
  what: "Permeability of nickel, solubility row 9 times diffusion coefficient row 10, 620 to 1060 K"
  reference: "Product of the published relations [Louthan1975]"
  test: TRANSFORMTest.Media.SolubilityInMetals
  vars: ["unitTests.x[6]"]
  page: henrys-law
- kind: code
  what: "Solubility of hydrogen in austenitic steel, row 15, 620 to 1060 K"
  reference: "Published relation [Sandia]"
  test: TRANSFORMTest.Media.SolubilityInMetals
  vars: ["unitTests.x[5]"]
  page: henrys-law
- kind: validation
  what: "Sieverts' coefficient of hydrogen in vanadium, row 13, 1073 to 1273 K"
  reference: "Measurements [Charlot1972]"
  test: TRANSFORMTest.Media.SolubilityAndDiffusion_Coefficients
  result: "−15 to +21 % up to 10 ppm of hydrogen by weight, −34 to −40 % at 50 to 185 ppm. The test runs the row from 700 to 880 K."
  page: henrys-law
not_covered: |
  - Measurements for the other rows.
  - `ExponentialTemperature`, in a test of its own. `ExponentialTemperature_withT_reference` has the same equation and is tested.
  - `ArrheniusEquation` of diffusion, with the rows for metals, in a test of its own.
  - The other rows for metals against a printed copy of their sources.
references:
- {key: Stempien2015, text: "J. D. Stempien. *Tritium Transport, Corrosion, and Fuel Performance Modeling in the Fluoride Salt-Cooled High-Temperature Reactor (FHR).* PhD thesis, Massachusetts Institute of Technology, 2015. Equations 2.12 to 2.15. [hdl.handle.net/1721.1/103727](http://hdl.handle.net/1721.1/103727)"}
- {key: Tanabe1984, text: "T. Tanabe, Y. Yamanishi, K. Sawada, S. Imoto. *Hydrogen Transport in Stainless Steels.* Journal of Nuclear Materials 122 & 123, 1568-1572, 1984."}
- {key: Causey2012, text: "R. A. Causey, R. A. Karnesky, C. San Marchi. *Tritium Barriers and Tritium Diffusion in Fusion Reactors.* Comprehensive Nuclear Materials, chapter 4.16, 511-549. Elsevier, 2012."}
- {key: Yamanishi1983, text: "Y. Yamanishi, T. Tanabe, S. Imoto. *Hydrogen Permeation and Diffusion through Pure Fe, Pure Ni and Fe-Ni Alloys.* Transactions of the Japan Institute of Metals 24 (1), 49-58, 1983."}
- {key: Fuerst2025, text: "T. F. Fuerst et al. *Deuterium Extraction from Helium with a Vanadium Vacuum Permeator: Commissioning of the Tritium Extraction eXperiment.* INL/JOU-24-80797, 2025. Table II. [osti.gov/biblio/3017295](https://www.osti.gov/biblio/3017295)"}
- {key: Kearns1967, text: "J. J. Kearns. *Terminal solubility and partitioning of hydrogen in the alpha phase of zirconium, Zircaloy-2 and Zircaloy-4.* Journal of Nuclear Materials 22, 292-303, 1967."}
- {key: SanMarchi2007, text: "C. San Marchi. *Technical Reference on Hydrogen Compatibility of Materials: Pure Aluminum (code 3001).* SAND2007-0458P, 2007. [osti.gov/biblio/1724464](https://www.osti.gov/biblio/1724464)"}
- {key: Sandia, text: "Sandia National Laboratories. *Technical Reference on Hydrogen Compatibility of Materials.* Table 2.1 of codes 2101, austenitic steels, and 4001, copper."}
- {key: Louthan1975, text: "M. R. Louthan, J. A. Donovan, G. R. Caskey. *Hydrogen diffusion and trapping in nickel.* Acta Metallurgica 23, 745-749, 1975."}
- {key: Charlot1972, text: "L. A. Charlot, A. B. Johnson, R. E. Westerman. *Solubilities and Diffusivities of Hydrogen Isotopes in Niobium, Niobium-Zirconium Alloys, and Vanadium at High Temperatures.* BNWL-SA-4473, 1972. Figure 5."}
---
## Choosing

| Case | Package | Class |
| --- | --- | --- |
| Gas over a liquid, hydrogen or hydrogen fluoride in FLiBe | `HenrysLawCoefficient` | `ExponentialTemperature` |
| Gas over a liquid, hydrogen in FLiNaK | `HenrysLawCoefficient` | `ArrheniusEquation` |
| The same laws with coefficients of your own | `HenrysLawCoefficient` | `ExponentialInverseTemperature`, `ExponentialTemperature_withT_reference` |
| Hydrogen over a metal, 25 rows of data | `SievertsLawCoefficient` | `ArrheniusEquation` |
| Diffusion of hydrogen in metals and of tritium in FLiBe, 25 rows of data | `MassDiffusionCoefficient` | `ArrheniusEquation` |
| Diffusion of tritium fluoride in FLiBe | `MassDiffusionCoefficient` | `PowerLawTemperature` with `use_RecordData = true` |
| A value or an expression of your own | Each of the three | `GenericCoefficient` |

The packages are in `TRANSFORM.Media.ClosureModels`.

## Equations

$C$ is the concentration of the dissolved gas in mol/m³, $p$ its partial pressure in Pa and $J$ its flux in mol/(m²·s):

| Law | Equation | Coefficient |
| --- | --- | --- |
| Henry, a gas that keeps its molecules in a liquid | $C = k_H\, p$ | `kHs` in mol/(m³·Pa) |
| Sieverts, a gas of two atoms that splits in a metal | $C = k_S \sqrt{p}$ | `kSs` in mol/(m³·Pa½) |
| Fick, diffusion | $J = -D\, dC/dx$ | `D_abs` in m²/s |

The classes differ in how a coefficient $k$ depends on the temperature $T$ in kelvin. $R$ = 8.314 J/(mol·K):

| Class | Equation | Coefficients |
| --- | --- | --- |
| `ArrheniusEquation` | $k = k_0\, e^{-(E/(R T))^{\beta}}$ | $k_0$; $E$ in J/mol, named `Ea` or, for Sieverts' law, `deltaH`; $\beta$ = `beta`, 1 by default; keep it for the rows of data |
| `ExponentialTemperature` | $k = k_0\, e^{B T}$ | `kH0`, `B` in 1/K |
| `ExponentialTemperature_withT_reference` | $k = k_0\, e^{B (T - T_{ref})}$ | The same and `T_reference`; keep 0 for the rows of data |
| `ExponentialInverseTemperature` | $k = k_0\, e^{B/T}$ | `kH0`, `B` in K |
| `PowerLawTemperature` | $D = D_0\, T^n$ | `D_ab0`, `n` |

The data for salts [Stempien2015]. For hydrogen fluoride in FLiBe set `iTable={2}`; the others are row 1 of their class:

| Substance | $k_0$ | $E$, $B$ or $n$ | Value at 900 K |
| --- | --- | --- | --- |
| Hydrogen in FLiBe, $k_H$ | 8.27273 · 10⁻⁹ | $B$ = 0.0042667 | 3.85 · 10⁻⁷ mol/(m³·Pa) |
| Hydrogen fluoride in FLiBe, $k_H$ | 0.00565 | $B$ = −0.0042991 | 1.18 · 10⁻⁴ mol/(m³·Pa) |
| Hydrogen in FLiNaK, $k_H$ | 3.98 · 10⁻⁷ | $E$ = −34 400 | 3.95 · 10⁻⁵ mol/(m³·Pa) |
| Tritium in FLiBe, $D$ | 9.3 · 10⁻⁷ | $E$ = 42 000 | 3.40 · 10⁻⁹ m²/s |
| Tritium fluoride in FLiBe, $D$ | 6.4854 · 10⁻²⁶ | $n$ = 5.7227 | 5.23 · 10⁻⁹ m²/s |

The rows for metals are from [Tanabe1984] and [Causey2012]; for Sieverts' law, those of nickel (row 9), vanadium (13) and zirconium (18) are from [Yamanishi1983], [Fuerst2025] and [Kearns1967]. The help pages of the two classes with the name `ArrheniusEquation` list them. The product $D\,k_S$ is the permeability. It decides how much gas passes through a wall in the steady state:

{{figure hydrogen-in-metals | Hydrogen in metals, with the rows of the library. Gray: the other materials; graphite lies below the lower end of the scale up to about 1000 K, tungsten and gold when they are cold. Vanadium, zirconium and beryllium are not drawn. The data hold only in the range of the source, which the library does not name.}}

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Temperature | That of the source of the row. Row 18 for Sieverts' law, zirconium without hydrides: 602 to 1069 K. The help pages do not give it for the other rows | The formula goes on, without a message |
| Concentration | Small, so that the laws of Henry, Sieverts and Fick hold | No message |
| Partial pressure | Not an input: the coefficients do not depend on it | |

- **`ExponentialInverseTemperature`** has rows that are fitted to those of `ExponentialTemperature`. They are equal at 800 and 1000 K, 17 % lower (hydrogen) and 20 % higher (hydrogen fluoride) at 700 K, and 11 % lower and 12 % higher at 1100 K. Use the original.
- **Atoms or molecules.** The rows for Sieverts' law count moles of H₂. Use solubilities of both sides of an interface that count the same; counted in atoms the values are twice as large. Row 9, nickel, is less certain: its source does not say what it counts. It is read as atoms, which agrees within 6 % with the permeability of [Louthan1975]. At 1000 K it is 1.6 times row 16.
- **Vanadium,** row 13, does not follow Sieverts' law exactly, because the coefficient rises with the content. The row is 34 to 40 % low at 50 to 185 ppm of hydrogen by weight, from 1073 to 1273 K [Charlot1972].
- **Tritium with data for hydrogen.** The rows for metals belong to hydrogen. A heavier isotope diffuses more slowly. No correction is made.
- **Surface.** Oxide layers and a slow surface reaction can reduce the flow through a wall. They are not part of these models.

## Use

- **Diffusion:** pipes with trace substances and walls have a choice `DiffusionCoeff`: `redeclare model DiffusionCoeff = TRANSFORM.Media.ClosureModels.MassDiffusionCoefficient.Models.ArrheniusEquation(iTable={3})`.
- **Solubility:** put a coefficient model into your model and give its result to the component, for example `Kb = sieverts.kSs` and `nb = {2}` in a `SolubilityInterface`. The exponent 2 makes it Sieverts' law; the default 1 is Henry's. Set `Ka` of the other side too, its default is 1: the Henry coefficient of a liquid, or $1/(R T)$ for a gas.
- **The two tables have different numbers for one metal.** Steel 316 is row 3 for diffusion and row 2 for Sieverts' law. The default is row 1: tritium in FLiBe for diffusion, steel 304 for Sieverts' law.
- **Several substances:** `nC` is their number, and `iTable` needs one entry for each.
- **Own coefficients:** set `use_RecordData = false`. The default is `true`, except in `PowerLawTemperature`, and own coefficients are then not read, except `beta` and `T_reference`. A warning appears when every coefficient is 0.
- **`GenericCoefficient`** starts with 0 for the solubilities and with 2.2 · 10⁻¹⁶ m²/s for the diffusion. Give a value: an interface divides by the solubility, and with this diffusion a substance needs about 40 years to cross 0.5 mm.
- [Resistances for diffusion](../../../../HeatAndMassTransfer/Resistances/Mass/Plane.html) and [trace transfer at a pipe wall](../../../../Fluid/ClosureRelations/MassTransfer/Models/DistributedPipe_TraceMass_1D_MultiTransferSurface/Shs_SinglePhase_2Region.html) use these coefficients.

## Example

Hydrogen at 1000 Pa stands on one side of a wall of steel 316, 2 mm thick, at 900 K. The other side is free of hydrogen. The steady flux is $J = D\,k_S \sqrt{p}/L$.

{{code solubility-and-diffusion.mo}}

The Sieverts coefficient is 0.0666 mol/(m³·Pa½), the diffusion coefficient 1.063 · 10⁻⁹ m²/s and the flux 1.12 · 10⁻⁶ mol/(m²·s). By hand: 0.427 · exp(−13 900/(8.314 · 900)) = 0.0666, 6.32 · 10⁻⁷ · exp(−47 800/(8.314 · 900)) = 1.063 · 10⁻⁹, and 1.063 · 10⁻⁹ · 0.0666 · √1000/0.002 = 1.12 · 10⁻⁶.
