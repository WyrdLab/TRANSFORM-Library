---
title: Building blocks for media, and lithium
class: TRANSFORM.Media.BaseProperties1Phase
kind: component
summary: Base packages with which you define a liquid of your own, components that collect the properties of a fluid in one place, polynomials for tables, and liquid lithium.
limit: A base package does not know the range of your data. Unless you give a range where the base allows it, the model goes on outside your data without a message.
scope:
  code: Collected properties, tables, straight lines, polynomials and lithium
  validation: No measurement of its own
not_applicable:
  calculation: The packages evaluate formulas. Nothing is divided in space or time.
none:
  validation: The base packages have no data of their own. Lithium is compared with published values that are fitted to measurements.
checks:
- kind: code
  what: "`BaseProperties1Phase` for water at 150 bar, 320 to 520 K: enthalpy, density, heat capacity"
  reference: "Equation of state of CoolProp"
  test: TRANSFORMTest.Media.BaseProperties_Water
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: fluid-properties
- kind: code
  what: "`BaseProperties1Phase` for the same water: viscosity, conductivity"
  reference: "Equations of transport of CoolProp"
  test: TRANSFORMTest.Media.BaseProperties_Water
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: fluid-properties
- kind: code
  what: "`BaseProperties2Phase` for water at 70 bar from liquid to steam, slip ratio 2.5: quality, void fraction, density"
  reference: "Saturated states of CoolProp and the equations below, by hand"
  test: TRANSFORMTest.Media.BaseProperties_Water
  vars: ["unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  page: fluid-properties
- kind: code
  what: "Saturated states of `BaseProperties2Phase`, water, 5 to 125 bar: heat of vaporization, sum of the densities, surface tension, both heat capacities"
  reference: "Equation of state of CoolProp"
  test: TRANSFORMTest.Media.Saturation_PowerLaw
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: fluid-properties
- kind: code
  what: "The same states: sum of the viscosities and sum of the conductivities of liquid and vapor"
  reference: "Equations of transport of CoolProp"
  test: TRANSFORMTest.Media.Saturation_PowerLaw
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: fluid-properties
- kind: code
  what: "`PartialLinearFluid`: temperature from enthalpy and from entropy, for sodium and FLiNaK at 50 bar"
  reference: "Equations below, by hand"
  test: TRANSFORMTest.Media.Fluids.LinearFluid_TemperatureFunctions
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "`PartialLinearFluid`: heat capacities by their short names `heatCapacity_cp` and `heatCapacity_cv`"
  reference: "Equations below, by hand"
  test: TRANSFORMTest.Media.Fluids.HeatCapacity_ShortNames
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "`PartialLinearFluid`: internal energy, and derivatives of the density by temperature, pressure and enthalpy, for FLiNaK at 200 bar"
  reference: "Differences of the density equation, and h − p/ρ, outside Modelica"
  test: TRANSFORMTest.Media.Fluids.LinearFluid_DensityDerivatives
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: fluid-properties
- kind: code
  what: "`PartialLinearFluid`: temperature rise of a tank that is heated and filled at constant pressure"
  reference: "Energy balance, by hand"
  test: TRANSFORMTest.Media.Fluids.LinearFluid_DensityDerivatives
  vars: ["unitTests.x[6]"]
  page: fluid-properties
- kind: code
  what: "`PartialLinearFluid`: expansion coefficient, compressibility, velocity of sound, heat capacity at constant volume and isentropic exponent, for FLiNaK at 200 bar"
  reference: "Differences of the density equation and thermodynamic relations, outside Modelica"
  test: TRANSFORMTest.Media.Fluids.LinearFluid_VelocityOfSound
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: fluid-properties
- kind: code
  what: "`TableBased` with `enthalpyOfT = false` at 300 bar: enthalpy, internal energy (that at `reference_p`), and temperature from the enthalpy"
  reference: "Integral of the straight lines, by hand"
  test: TRANSFORMTest.Media.Fluids.TableBased_PressureEnthalpy
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "`TableBased`: density, enthalpy, and temperature from enthalpy and entropy, for a liquid whose tables are straight lines"
  reference: "Integrals of the straight lines, by hand"
  test: TRANSFORMTest.Media.Fluids.TableBased_States
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: fluid-properties
- kind: code
  what: "`TableBased`: entropy, its rate of change and the temperature from it, for a heat capacity of the third degree"
  reference: "Integral calculated outside Modelica"
  test: TRANSFORMTest.Media.Fluids.TableBased_Entropy
  vars: ["unitTests.x[2]", "unitTests.x[3]", "unitTests.x[6]"]
  page: fluid-properties
- kind: code
  what: "`PartialSimpleMedium_other`: its nine property functions"
  reference: "Straight lines, by hand"
  test: TRANSFORMTest.Media.Fluids.SimpleMedium_LinearProperties
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: fluid-properties
- kind: code
  what: "`PartialSimpleMedium_other`: temperature from enthalpy and from entropy, for a heat capacity that rises steeply"
  reference: "Integrals of the straight lines, by hand"
  test: TRANSFORMTest.Media.Fluids.SimpleMedium_States
  vars: ["unitTests.x[7]", "unitTests.x[8]"]
  page: fluid-properties
- kind: code
  what: "`Polynomials_Temp`: value, derivative, integral and least squares, with their rates of change"
  reference: "A polynomial by hand, and least squares calculated outside Modelica"
  test: TRANSFORMTest.Media.Solids.Polynomials_Functions
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  unit: " "
  page: solid-properties
- kind: code
  what: "Density, heat capacity, viscosity and conductivity of the functions of lithium, 523 and 723 K"
  reference: "Published table of a second source [IAEA2008]"
  test: TRANSFORMTest.Media.Fluids.LiquidMetals_Sources
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: fluid-properties
- kind: code
  what: "Velocity of sound of `ConstantPropertyLiquidLithium`"
  reference: "Published value at the melting point [Mokshin2018]"
  test: TRANSFORMTest.Media.Fluids.LiquidMetals_Sources
  vars: ["unitTests.x[5]"]
  page: fluid-properties
not_covered: |
  - Measurements.
  - `ConstantPropertyLiquidLithium` and `Lithium_Incompressible` as media in a component.
  - A liquid of your own. Compare its properties with your data over the whole range before you use it.
references:
- {key: Zinkle1998, text: "S. J. Zinkle. *Summary of Physical Properties for Lithium, Pb-17Li, and (LiF)n-BeF2 Coolants.* APEX Study Meeting, 1998."}
- {key: IAEA2008, text: "*Thermophysical Properties of Materials for Nuclear Engineering: A Tutorial and Collection of Data.* IAEA-THPH, International Atomic Energy Agency, 2008. Table 3.13."}
- {key: Mokshin2018, text: "A. V. Mokshin, B. N. Galimzyanov. *Self-consistent description of local density dynamics in simple liquids. The case of molten lithium.* [arXiv:1801.04879](https://arxiv.org/abs/1801.04879), 2018."}
---
## Choosing

| Case | Class |
| --- | --- |
| Several properties of one fluid in a model of your own | `BaseProperties1Phase` |
| The same for a fluid that boils or condenses, with the saturated liquid and vapor. It gives the heat capacity of these two only | `BaseProperties2Phase` |
| The same seven quantities as a record, without equations | `MediaProps1Phase` |
| A liquid of your own, with constant heat capacity and a density that falls with temperature | Extend `Interfaces.Fluids.PartialLinearFluid` |
| A liquid of your own from tables | Extend `Interfaces.Fluids.TableBased` |
| A liquid of your own whose properties are straight lines in temperature, without effect of the pressure | Extend `Interfaces.Fluids.PartialSimpleMedium_other` |
| Polynomials through tables: fit, value, derivative, integral | `Interfaces.Solids.Polynomials_Temp` |
| Lithium | `Fluids.Lithium` with `ConstantPropertyLiquidLithium`, `Lithium_Incompressible` and property functions in `Utilities` |

Look first whether your liquid is among the [salts](Fluids/FLiBe/LinearFLiBe_pT.html), [liquid metals](Fluids/Sodium/LinearSodium_pT.html), [oils](Fluids/Therminol_66/LinearTherminol66_A_250C.html) or [gases](IdealGases/MixtureGases/HeXe.html). For a solid of your own see [materials of your own](Solids/CustomSolids/Lambda_20_d_7990_cp_500.html).

## Equations

**`PartialLinearFluid`.** $T_0$, $p_0$, $\rho_0$, $h_0$ and $s_0$ are the reference state (`reference_T`, `reference_p`, `reference_d`, `reference_h`, `reference_s`). $c_p$, $\beta$ and $\kappa$ are `cp_const`, `beta_const` (thermal expansion) and `kappa_const` (compressibility):

$$\rho = \rho_0 \left[1 - \beta (T - T_0) + \kappa (p - p_0)\right], \qquad h = h_0 + c_p (T - T_0) + \frac{1 - \beta T_0}{\rho_0}(p - p_0)$$

$$s = s_0 + c_p \frac{T - T_0}{T} - \frac{\beta}{\rho_0}(p - p_0), \qquad c_v = c_p - \frac{T \beta^2 \rho_0}{\kappa \rho^2}, \qquad a = \left(\kappa \rho_0 - \frac{T}{c_p} \frac{\beta^2 \rho_0^2}{\rho^2}\right)^{-1/2}$$

$a$ is the velocity of sound, and the internal energy is $h - p/\rho$. The temperature follows from enthalpy or entropy without iteration.

**`TableBased`** fits one polynomial of degree `npol` to each table by least squares. $\ln \eta$ is fitted over $1/T$. Enthalpy and entropy are the integrals of $c_p$ and $c_p/T$. `enthalpyOfT = false` adds the effect of the pressure on the enthalpy. The internal energy depends on the temperature alone: it is that at `reference_p`, unless you set `singleState = false`.

**`PartialSimpleMedium_other`** gives density, heat capacity, viscosity, conductivity and velocity of sound as $a T + b$. The enthalpy is the integral of $c_p$, and the internal energy is equal to it.

**`BaseProperties2Phase`** adds, with $h_l$, $h_v$, $\rho_l$ and $\rho_v$ of the saturated liquid and vapor at the same pressure:

$$x = \frac{h - h_l}{h_v - h_l}, \qquad \rho = \alpha \rho_v + (1 - \alpha) \rho_l, \qquad \alpha = \frac{x\,\rho_l}{x\,\rho_l + S\,(1 - x)\,\rho_v}$$

The equation for $\rho$ holds between the saturated liquid and vapor; outside, `d` is the density of the medium. `x_th` is $x$, and `x_abs` is $x$ held between 0 and 1. The void fraction uses `x_abs`. The void fraction $\alpha$ (`alphaV`) comes from the model `VoidFraction`; the equation is that of the default. $S$, 1 by default, is the slip ratio, the velocity of the vapor over that of the liquid.

**Lithium**, with $T$ in kelvin [Zinkle1998]:

| Property | Function | `ConstantPropertyLiquidLithium` |
| --- | --- | --- |
| $\rho$ in kg/m³ | $278.5 - 0.04657\,T + 274.6\,(1 - T/3500)^{0.467}$ | 467.4 |
| $c_p$ in J/(kg·K) | $4754 - 0.925\,T + 2.91 \cdot 10^{-4}\,T^2$ | 4207 |
| $\eta$ in Pa·s | $e^{-4.164 - 0.6374 \ln T + 292.1/T}$ | 3.88 · 10⁻⁴ |
| $\lambda$ in W/(m·K) | $22.28 + 0.05\,T - 1.243 \cdot 10^{-5}\,T^2$ | 55.9 |

The constant values are the mean of those at 455 and 1500 K. `Lithium_Incompressible` fits straight lines to a table of these functions, and for the viscosity a line for $\ln \eta$ over $1/T$.

## Assumptions and limits

| Class | Range | Outside |
| --- | --- | --- |
| `PartialLinearFluid` | None is asked for | The straight lines go on, and the density can become negative. No message |
| `TableBased`, `PartialSimpleMedium_other` | `T_min` to `T_max`, which you give | The run stops with a message |
| `ConstantPropertyLiquidLithium` | 455 to 1500 K | The run stops with a message |
| `Lithium_Incompressible` | 455 to 1600 K; the table ends at 1500 K | The run stops with a message |
| Functions of lithium | 455 to 1500 K | They go on without a message |

- **`BaseProperties2Phase` above the critical pressure** has no saturated states. `x_abs` is 1 there. Do not use `x_th` and the saturated values, and check that your medium runs at such a pressure.
- **The message comes from the components.** A property function that you call alone gives a number outside the range, without a message. Only `T_ph` and `T_ps` of `TableBased`, which search between `T_min` and `T_max`, stop there.
- **Mixture of liquid and vapor:** `mu` and `lambda` are what the medium returns for that state, which is not a property of a real mixture. Use the values of the saturated states.
- **Slip:** when the vapor is faster than the liquid, `d` is larger than the density that the medium gives for the same state.
- **`PartialSimpleMedium_other` and natural circulation:** the density follows the temperature, so there is a driving pressure. It does not follow the pressure.

## Use

**A liquid of your own**

1. Take `PartialLinearFluid` first. It has pressure and temperature as state variables, and it works in pipes and volumes.
2. Give the constants of the reference state, in the middle of your range of temperature, and the functions `dynamicViscosity` and `thermalConductivity`. Without them a pipe does not translate; the message says that the function is partial.
3. Take $\beta$ from your data: $\beta = -(d\rho/dT)/\rho_0$. It sets the driving pressure of natural circulation.
4. Take $\kappa$ from the velocity of sound of your liquid at $T_0$: $\kappa = \left(1/a^2 + \beta^2 T_0/c_p\right)/\rho_0$. Too small a value makes $c_v$ too small, even negative, and then a volume that is full of liquid and closed gives a wrong pressure rise. A warning appears if $c_v$ is not above zero at $T_0$.
5. Set `T_default` inside your range. It is the default of the start temperature of components.
6. Compare the properties with your data, as in the example, before you use the liquid in a circuit.

**`TableBased`.** Give `tableDensity`, `tableHeatCapacity`, `tableViscosity` and `tableConductivity` as columns of temperature and value. `TinK` is `true` for tables in kelvin and `false` for degrees Celsius. Also give `T_min` and `T_max` in kelvin, the molar mass `MM_const`, and `tableVaporPressure = fill(0.0, 0, 2)` when you have no such table. A polynomial of low degree can miss a table that bends, above all that of the viscosity. Compare it with the table.

**Temperature from enthalpy:** call `T_ph(p=p, h=h)` with the names of the inputs. Their order is not the same in `PartialLinearFluid` and `TableBased`.

**`BaseProperties1Phase` and `BaseProperties2Phase`** have one input, `state`. Set it with a function of the medium, as in the example.

## Example

A liquid is defined with constants that stand for a salt solution in water. They are example values, not data of a real product. Its properties are read at 5 bar and 340 K.

{{code media-building-blocks.mo}}

The density is 1158.9 kg/m³, the enthalpy 132.29 kJ/kg and the Prandtl number 4.86. By hand: $\rho$ = 1180 · (1 − 4.5 · 10⁻⁴ · 40 + 3.5 · 10⁻¹⁰ · 4 · 10⁵) = 1158.9 kg/m³ and $h$ = 3300 · 40 + 4 · 10⁵ · (1 − 0.135)/1180 = 132 293 J/kg. The temperature from this enthalpy is again 340 K.

## Implementation

- The state of `PartialLinearFluid` is pressure and temperature. A volume that takes them as state variables needs no iteration to find the temperature.
- `constantJacobian = true` takes temperature and density in $c_v$ at the reference state. The derivatives of the density are constant in any case. All liquids of the library use `false`.
- `TableBased` fits its polynomials once and not during the run.
