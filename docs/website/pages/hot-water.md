---
title: Hot water with a linear density
class: TRANSFORM.Media.Fluids.Water.LinearWaterHot_pT
kind: material
summary: A simple replacement for a full water medium, for liquid water near 15.5 MPa and 550 K. Density, enthalpy and heat capacity are straight lines or constant, so the equations are cheap to solve.
limit: Heat capacity and density hold near 550 K only. At 600 K the heat capacity is 22 % too low and the density 8 % too high, and there is no message when the water would boil.
scope:
  code: Density and viscosity against the formulations of water
  validation: No measurement compared yet
not_applicable:
  calculation: The properties are formulas. Nothing is divided in space or time.
none:
  validation: The industrial formulation of water, with which the package is compared, is itself based on measurements. No measurement has been compared directly yet.
checks:
- kind: code
  what: "Density at 15.5 MPa, 550 and 580 K"
  reference: "Industrial formulation of water, 1997 [IF97]"
  test: TRANSFORMTest.Media.Fluids.LinearMedia_Sources
  vars: ["unitTests.x[16]"]
  note: The error belongs to 580 K, where the straight line has left the curve of the density. The limit at 550 K is 0.5 %.
  page: fluid-properties
- kind: code
  what: "Density at 15.5 MPa by the function `d_T`, 300 to 600 K"
  reference: "Industrial formulation of water, 1997 [IF97]"
  test: TRANSFORMTest.Media.Fluids.HotWater_Properties
  vars: ["unitTests.x[1]"]
  page: fluid-properties
- kind: code
  what: "Viscosity at 15.5 MPa, by the function `eta_T` and by the medium, 300 to 600 K"
  reference: "Formulation for the viscosity, 2008 [IAPWS2008]"
  test: TRANSFORMTest.Media.Fluids.HotWater_Properties
  vars: ["unitTests.x[2]", "unitTests.x[3]"]
  page: fluid-properties
- kind: code
  what: "Density of the medium at 550 K, 10 to 22 MPa"
  reference: "Industrial formulation of water, 1997 [IF97]"
  test: TRANSFORMTest.Media.Fluids.HotWater_Properties
  vars: ["unitTests.x[4]"]
  page: fluid-properties
not_covered: |
  - Measurements.
  - Heat capacity and conductivity, in a test. The deviations below were calculated outside Modelica.
  - The density of the medium at other temperatures than 550 and 580 K, and the enthalpy, in a test.
references:
- {key: IF97, text: "International Association for the Properties of Water and Steam. *Revised Release on the IAPWS Industrial Formulation 1997 for the Thermodynamic Properties of Water and Steam.*"}
- {key: IAPWS2008, text: "International Association for the Properties of Water and Steam. *Release on the IAPWS Formulation 2008 for the Viscosity of Ordinary Water Substance.*"}
- {key: IAPWS2011, text: "International Association for the Properties of Water and Steam. *Release on the IAPWS Formulation 2011 for the Thermal Conductivity of Ordinary Water Substance.*"}
---
## Choosing

| Case | Class |
| --- | --- |
| Liquid water near 15.5 MPa, in a range of some ten kelvin, where the time for the calculation matters | `LinearWaterHot_pT` |
| Any other case with water: a wide range of temperature, another pressure, steam, boiling | `Modelica.Media.Water.StandardWater` of the Modelica Standard Library |
| One property of water at 15.5 MPa from the temperature alone | The functions `d_T`, `cp_T`, `eta_T` and `lambda_T` in `Water.Utilities_WaterHot` |

## Equations

The density is a straight line in temperature and pressure, and the heat capacity is constant:

$$\rho = \rho_0 \left[1 - \beta (T - T_0) + \kappa (p - p_0)\right]$$

$$h = h_0 + c_p (T - T_0) + \frac{1 - \beta T_0}{\rho_0}(p - p_0)$$

$T_0$ = 550 K is `reference_T` and $p_0$ = 15.5 MPa is `reference_p`. $\rho_0$ and $c_p$ are taken from the functions below at $T_0$. $\beta$ = 1.39 · 10⁻³ 1/K is `beta_const`, the thermal expansion, and $\kappa$ = 1.79 · 10⁻⁹ 1/Pa is `kappa_const`, the compressibility of water at the reference state. $h_0 = c_p (T_0 - 273.15\,\mathrm{K})$.

The functions, fitted at 15.5 MPa from 300 to 600 K, with $T$ in kelvin:

| Property | Function | Difference from the source |
| --- | --- | --- |
| $\rho$ in kg/m³ | $943.77 + 0.80421\,T - 0.00200228\,T^2 - 43.34\,(T/600)^{16}$ | 0.2 % [IF97] |
| $c_p$ in J/(kg·K) | $4193.1 + 4107.575\, e^{8.7313628 - 5650.86656/T}$ | 1.5 % up to 590 K, 4 % low at 600 K [IF97] |
| $\eta$ in Pa·s | $\exp\left(-10.6005 + 576.793/(T - 136.75) - 0.11019\,(T/600)^{16}\right)$ | 0.1 % [IAPWS2008] |
| $\lambda$ in W/(m·K) | $-0.178694789 + 0.00420288\,T - 5.07469 \cdot 10^{-6}\,T^2$ | 1.5 % [IAPWS2011] |

Viscosity and conductivity of the medium follow the temperature with these functions.

{{curves | Properties of the package at 15.5 MPa, calculated with the library.}}

## Assumptions and limits

| Temperature at 15.5 MPa | Density of the medium against [IF97] | Heat capacity against [IF97] |
| --- | --- | --- |
| 500 K | 2.3 % low | 11 % high |
| 550 K | The same | 1 % high |
| 570 K | 2.1 % high | 6 % low |
| 580 K | 3.6 % high | 10 % low |
| 600 K | 8.3 % high | 22 % low |

- **Outside** the range the straight lines go on, without a message. Water at 15.5 MPa boils at 618 K; the package does not know it.
- **Other pressures:** heat capacity, viscosity and conductivity do not depend on the pressure.
- **Thermal expansion.** The default of `beta_const` is a mean value for the whole range from 350 to 600 K. Water at 550 K has 2.21 · 10⁻³ 1/K, 59 % more. The driving pressure of natural circulation changes in the same ratio.

## Use

{{figure hot-water-line | Density and heat capacity of the medium against water at 15.5 MPa. The line of the medium goes through the value at `reference_T`, and `beta_const` sets its slope.}}

- **Set `reference_T` to the mean temperature of the process** where you declare the package. Density and heat capacity are then taken there.
- **Set `beta_const` and `kappa_const` with it,** always both. `beta_const` is the fall of the density per kelvin over the density, both at `reference_T`; the figure shows the value. It sets the driving pressure of natural circulation. `kappa_const` is the compressibility there: 1.8 · 10⁻⁹ 1/Pa at 550 K, 3.2 · 10⁻⁹ at 582 K and 5.2 · 10⁻⁹ at 600 K [IF97]. With a steep density and a small compressibility, the velocity of sound and the heat capacity at constant volume are wrong. The medium warns at the start when the two values cannot belong together at `reference_T`.
- **All components of one circuit** need the same package with the same settings. Declare it once and use its name.
- **Enthalpies** have another zero than those of the full water media. Compare differences only, and do not connect the two media with each other.
- **Start values:** the default start temperature is 550 K. Set the start pressures, whose default does not belong to a circuit at 15.5 MPa.

## Example

Water at 565 K and 15.5 MPa takes up 200 kJ/kg, about as in the core of a pressurized water reactor. The package is used as it is, and with the values for the mean temperature of 582 K.

{{code hot-water.mo}}

| Medium | Temperature at the outlet | Density at the outlet |
| --- | --- | --- |
| `LinearWaterHot_pT` | 604.4 K | 711 kg/m³ |
| The same with the values of 582 K | 599.9 K | 667 kg/m³ |
| `StandardWater` | 599.7 K | 662 kg/m³ |

By hand: 565 K + 200 kJ/kg / 5071 J/(kg·K) = 604.4 K, and with 5738 J/(kg·K) it is 599.9 K. As it is, the package makes the density at the outlet 7 % too high.
