---
title: Unit conversions
class: TRANSFORM.Units.Conversions.Functions.Temperature_K.to_degC
kind: function
summary: These functions convert numbers between SI units and other units, among them those common in the United States. A model does the same for a signal. The package `Units` also holds types of quantities for declarations.
limit: Inputs and outputs are plain numbers without a unit. No tool finds a wrong choice of function.
scope:
  code: All units, both directions, against their definitions
none:
not_applicable:
  calculation: Each function evaluates one formula. Nothing is divided in space or time.
  validation: The factors follow from definitions. There is nothing to measure.
checks:
- kind: code
  what: "Length, area, volume and angle"
  reference: Definitions of the units, calculated outside Modelica
  test: TRANSFORMTest.Units.Conversions_Geometry
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]", "unitTests.x[11]", "unitTests.x[12]", "unitTests.x[13]", "unitTests.x[14]", "unitTests.x[15]", "unitTests.x[16]", "unitTests.x[17]", "unitTests.x[18]", "unitTests.x[19]", "unitTests.x[20]", "unitTests.x[21]", "unitTests.x[22]", "unitTests.x[23]", "unitTests.x[24]", "unitTests.x[25]", "unitTests.x[26]", "unitTests.x[27]", "unitTests.x[28]", "unitTests.x[29]", "unitTests.x[30]"]
  page: unit-conversions
- kind: code
  what: "Time, angular velocity, frequency, velocity, volume flow rate and activity"
  reference: Definitions of the units, calculated outside Modelica
  test: TRANSFORMTest.Units.Conversions_TimeAndRates
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]", "unitTests.x[11]", "unitTests.x[12]", "unitTests.x[13]", "unitTests.x[14]", "unitTests.x[15]", "unitTests.x[16]", "unitTests.x[17]", "unitTests.x[18]", "unitTests.x[19]", "unitTests.x[20]", "unitTests.x[21]", "unitTests.x[22]", "unitTests.x[23]", "unitTests.x[24]", "unitTests.x[25]", "unitTests.x[26]", "unitTests.x[27]", "unitTests.x[28]", "unitTests.x[29]", "unitTests.x[30]"]
  page: unit-conversions
- kind: code
  what: "Mass, mass flow rate, density and viscosity in units with a pound"
  reference: Definitions of the units, calculated outside Modelica
  test: TRANSFORMTest.Units.Conversions_Mass
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]", "unitTests.x[11]", "unitTests.x[12]", "unitTests.x[13]", "unitTests.x[14]", "unitTests.x[19]", "unitTests.x[20]", "unitTests.x[27]", "unitTests.x[28]"]
  page: unit-conversions
- kind: code
  what: "Density in g/cm³ and concentration in mol/L"
  reference: Definitions of the units, calculated outside Modelica
  test: TRANSFORMTest.Units.Conversions_Mass
  vars: ["unitTests.x[17]", "unitTests.x[18]", "unitTests.x[23]", "unitTests.x[24]"]
  page: unit-conversions
- kind: code
  what: "Pressure, energy in Btu, and power"
  reference: Definitions of the units, calculated outside Modelica
  test: TRANSFORMTest.Units.Conversions_ForceAndEnergy
  vars: ["unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]", "unitTests.x[11]", "unitTests.x[12]", "unitTests.x[13]", "unitTests.x[14]", "unitTests.x[15]", "unitTests.x[16]", "unitTests.x[17]", "unitTests.x[18]", "unitTests.x[19]", "unitTests.x[20]", "unitTests.x[21]", "unitTests.x[22]", "unitTests.x[27]", "unitTests.x[28]", "unitTests.x[31]", "unitTests.x[32]", "unitTests.x[33]", "unitTests.x[34]"]
  page: unit-conversions
- kind: code
  what: "Pound-force and megaelectronvolt"
  reference: Definitions of the units, calculated outside Modelica
  test: TRANSFORMTest.Units.Conversions_ForceAndEnergy
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[25]", "unitTests.x[26]"]
  page: unit-conversions
- kind: code
  what: "Temperature, temperature difference, specific heat capacity, heat transfer coefficient and conductivity"
  reference: Definitions of the units, calculated outside Modelica
  test: TRANSFORMTest.Units.Conversions_Thermal
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]", "unitTests.x[11]", "unitTests.x[12]", "unitTests.x[15]", "unitTests.x[16]", "unitTests.x[17]", "unitTests.x[18]", "unitTests.x[23]", "unitTests.x[24]", "unitTests.x[27]", "unitTests.x[28]"]
  page: unit-conversions
- kind: code
  what: "The model `Conversion` with and without an input signal, with a factor"
  reference: By hand
  test: TRANSFORMTest.Units.Conversions_Thermal
  vars: ["unitTests.x[29]", "unitTests.x[30]"]
  page: unit-conversions
- kind: code
  what: "Prefixes from yocto to yotta, once `to_X` plus twice `from_X`"
  reference: Powers of ten
  test: TRANSFORMTest.Units.Conversions_Prefixes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]", "unitTests.x[11]", "unitTests.x[12]", "unitTests.x[13]", "unitTests.x[14]", "unitTests.x[15]", "unitTests.x[16]", "unitTests.x[17]", "unitTests.x[18]", "unitTests.x[19]", "unitTests.x[20]", "unitTests.x[21]"]
  page: unit-conversions
not_covered: |
  - The density of the water column in `from_psi_to_mH2O` and `from_mH2O_to_psi`, which is taken as given.
  - Which functions a tool offers in the list of the model `Conversion`.
---
## Choosing

There is one package for each quantity. The end of its name is the SI unit, for example `Pressure_Pa`. In it, `from_X` converts from the unit X to the SI unit, and `to_X` from the SI unit to X. Only `from_psi_to_mH2O` and `from_mH2O_to_psi` go directly between psi and meters of water.

| Quantity | Units besides SI |
| --- | --- |
| `Distance_m`, `Area_m2`, `Volume_m3` | cm, mm, micron, in, ft; in2, ft2, barn; ft3, galUS |
| `Angle_rad`, `AngularVelocity_rad_s`, `Frequency_Hz` | deg; rpm; none |
| `Time_s`, `Velocity_m_s` | min, hr, day, yr; ft_s |
| `Mass_kg`, `MassFlowRate_kg_s` | lbm; lbm_s, lbm_min, lbm_hr, klbm_hr |
| `VolumeFlowRate_m3_s` | gpm, ft3_min |
| `Density_kg_m3`, `Concentration_mol_m3` | g_cm3, lb_ft3; mol_L |
| `Pressure_Pa`, `Force_N` | kPa, MPa, bar, atm, Torr, psi, inHg; lbf |
| `Energy_J`, `Power_W` | btu, MeV; btu_hr, hp |
| `Temperature_K` | degC, degF, degR |
| `TemperatureDifference_dK` | degCorK_diff, degForR_diff |
| `SpecificEnergy_J_kg`, `SpecificHeatAndEntropy_J_kgK` | none; btu_lbdegF, cal_gK |
| `CoefficientOfHeatTransfer_W_m2K`, `ThermalConductivity_W_mK` | btu_hrft2degF; btu_hrftdegF |
| `DynamicViscosity_kg_ms` | lb_hrft |
| `Activity_Bq` | Ci |
| `PrefixMultipliers` | The prefixes yocto to yotta: `to_milli(0.005)` gives 5 |

An underscore in the name of a unit means per: `btu_hrft2degF` is Btu/(h·ft²·°F). Each package also has functions that return the number unchanged, such as `to_Pa` or `to_none`. It serves where a model needs some function.

For a signal, use the model `Units.Conversions.Models.Conversion`.

## Equations

With the scale $a$ and the offset $b$ of a unit:

$$y_{from} = a\, u + b, \qquad y_{to} = \frac{u - b}{a}$$

The offset is zero except for temperatures in degrees Celsius and Fahrenheit. The model `Conversion` gives $y = k\, f(u)$ with the chosen function $f$ and a factor $k$.

These units exist in several versions. The functions use:

| Unit | Meaning here |
| --- | --- |
| Btu, calorie | International Table: 1055.056 J and 4.1868 J |
| Horsepower | Mechanical, 745.7 W |
| Gallon | US liquid gallon, 3.78541 L |
| Year | 365 days |
| Meter of water | Water of 998.2071 kg/m³ (20 °C) |
| Inch of mercury | 3386.389 Pa |
| Pound in density and viscosity | Pound mass, 0.453592 kg |

## Assumptions and limits

- **Rounded factors:** those with a pound and of the megaelectronvolt have six digits. They differ from the definition by 8·10<sup>-7</sup> for the pound, 1.2·10<sup>-6</sup> for the pound-force and 2.1·10<sup>-6</sup> for the megaelectronvolt. All others are within 5·10<sup>-7</sup>.
- **There and back** gives the first number again, because both directions use the same factor.
- **No checks:** a temperature below absolute zero or a negative length passes without a message.

## Use

- **Temperature or difference:** `Temperature_K` adds an offset. For a rise, an error band or a subcooling use `TemperatureDifference_dK`. The wrong one is off by 255 K for degrees Fahrenheit and 273 K for degrees Celsius.
- **Gauge pressure:** `from_psi` gives the pressure of the number itself. The pressure of a fluid in TRANSFORM is absolute, so add the pressure of the surroundings to a gauge pressure, for example `from_atm(1)`. A pressure difference or a loss needs no such term.
- **Prefixes of areas and volumes:** a prefix function acts once. `from_centi` is wrong for cm².
- **Direction:** a parameter of a model needs SI units, so data go in with `from_X`. Results come out with `to_X`.
- **Data with a year of 365.25 days,** such as half-lives, are 0.07 % longer. Multiply `from_yr` by 365.25/365.
- **`Conversion`:** choose the function with `redeclare function convert = ...`. Without a choice the model does not translate. The factor `k` acts after the offset.
- **A unit in a parameter window:** most tools can show and take a parameter in a display unit such as bar. The functions are for data in code and for signals.

**Types of quantities.** `Units` holds the types that the library adds to those of the Modelica Standard Library, for example `MassFlux`, `HydraulicResistance`, `DiffusionResistance`, `CoefficientOfMassTransfer`, `HenrysLawCoefficient` and `ExtraPropertyFlowRate`. A variable declared with one of them, such as `TRANSFORM.Units.MassFlux G`, takes part in the unit check of the tool. `PowerDensity`, `ExtraProperty` and `IsobaricExpansionCoefficient` have a lower limit of 0.

## Example

A heater warms 100 000 lb/h of water by 20 °F, from 100 °F.

{{code unit-conversions.mo}}

The heat flow rate is 586.1 kW, or 2·10<sup>6</sup> Btu/h. By hand this is 100 000 lb/h times 1 Btu/(lb·°F) times 20 °F. The outlet has 120 °F.
