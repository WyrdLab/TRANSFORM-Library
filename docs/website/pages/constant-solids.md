---
title: Solids with constant properties and materials of your own
class: TRANSFORM.Media.Solids.CustomSolids.Lambda_20_d_7990_cp_500
kind: material
summary: Solids with a constant conductivity, density and heat capacity, given in the name of the package. They serve for tests, first estimates and comparisons with exact solutions. The page also shows how to write a material of your own.
limit: These are not data of real materials. The packages accept any temperature up to 1 000 000 K, so nothing warns you when a wall would long have melted.
scope:
  code: One of 19 packages, against the numbers in its name
not_applicable:
  calculation: The properties are constants and formulas. Nothing is divided in space or time.
  validation: The values stand for no real material.
checks:
- kind: code
  what: "Enthalpy above 25 °C, and density times conductivity, of `Lambda_2_8_d_2250_cp_749`, 500 to 1500 K"
  reference: Numbers in the name of the package, by hand
  test: TRANSFORMTest.Media.Solids.Nonmetals_Sources
  vars: ["unitTests.x[21]", "unitTests.x[22]"]
  page: solid-properties
not_covered: |
  - The other 18 packages have no check of their own values. Many tests of walls compare with exact solutions that use the numbers in the name.
---
## Choosing

The name gives the values: `Lambda_20_d_7990_cp_500` has a conductivity of 20 W/(m·K), a density of 7990 kg/m³ and a heat capacity of 500 J/(kg·K). An underscore between digits is the decimal point. All names begin with `Lambda_`.

| Density, heat capacity | Conductivities on offer |
| --- | --- |
| `d_7990_cp_500` | `0_5`, `1`, `1_5`, `9`, `10`, `20`, `50`, `80`, `300` |
| `d_8000_cp_400`, `d_8000_cp_500`, `d_8000_cp_625` | `20` |
| `d_1200_cp_500` | `0_33` |
| `d_1100_cp_1900` | `0_35` |
| `d_2250_cp_749` | `2_8` |
| `d_2700_cp_1000` | `230` |
| `d_7763_cp_484` | `62` |

Two packages do not follow the rule:

- `Lambda_28_5_d_7990_cp_500` has a density of 7000 kg/m³ and a heat capacity of 680 J/(kg·K).
- `Lambda_fT_d_7763_cp_fT` has a conductivity and a heat capacity that change with temperature.

For another set of constants, or for data of a real material, write a package of your own as shown under [Use](#use). For real materials see [steels and nickel alloys](../SS316.html), [nuclear fuels](../UO2.html) and [other solids](../Tungsten.html).

## Equations

Conductivity $\lambda$, density $\rho$ and heat capacity $c_p$ are constant. The enthalpy is zero at 25 °C:

$$h(T) = c_p\, (T - 298.15\,\mathrm{K})$$

`Lambda_fT_d_7763_cp_fT` has, with $T$ in kelvin:

$$\lambda = 76.813 - 0.0469\,T, \qquad c_p = 341.74 + 0.3986\,T, \qquad \rho = 7763$$

$$h = 341.74\,(T - 298.15) + 0.1993\,(T^2 - 298.15^2)$$

## Assumptions and limits

- **Range:** the constant packages accept 0 to 1 000 000 K. Outside, the divided solids stop with a message.
- **`Lambda_fT_d_7763_cp_fT`:** its material is not known. The conductivity reaches zero at 1638 K and is negative above. The divided solids then give a warning, but the run goes on, with heat flowing from cold to hot. Stay well below that temperature.
- **Molar mass:** the packages keep the placeholder 0.1 kg/mol.
- **No emissivity and no electrical resistivity.**

## Use

- Redeclare `Material` of the wall or solid: `redeclare package Material = TRANSFORM.Media.Solids.CustomSolids.Lambda_20_d_7990_cp_500`. See [divided solids](../../../HeatAndMassTransfer/DiscritizedModels/Conduction_1D.html).
- **Thermal diffusivity** for an exact solution: $\lambda/(\rho c_p)$, for example 5.01·10⁻⁶ m²/s for `Lambda_20_d_7990_cp_500`.

### Your own formulas

Extend `TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy`, set `T_min` and `T_max` to the range of your data, and give four functions of `state.T`, the temperature in kelvin: density, heat capacity, enthalpy and conductivity. The [example](#example) is a package to copy.

Keep 298.15 K inside the range, or set `T_reference` and `T_default` too: walls take their mass and their default start temperature from `T_reference`.

The enthalpy must be the integral of the heat capacity. The walls store heat with the enthalpy alone. If the two do not match, a wall warms up at the wrong speed, without a message.

### Your own tables

`PartialSimpleAlloy_SplineBased` draws a smooth curve through tables of temperature and value:

```
package MySteel
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy_SplineBased(
    mediumName="MySteel", T_min=290, T_max=900,
    tableDensity=[290,7800; 900,7800],
    tableHeatCapacity=[290,457; 500,530; 700,610; 900,760],
    tableConductivity=[290,45; 500,42; 700,37; 900,30]);
end MySteel;
```

Give each table at least two rows, in rising order of temperature. The package calculates the enthalpy itself, with straight lines between the rows of the heat capacity: put the rows close together where it bends.

`PartialSimpleAlloy_TableBased` fits a polynomial instead, of degree 2 unless you change `npol`. It suits scattered data, and it can miss a table that bends: compare the result with your values. Each table needs more rows than the degree. For a density with two rows set `npolDensity=1`; with degree 2 the fit is wrong between them, without a message.

### Change one property

Write a package that takes the other properties from an existing material. Uranium dioxide with 70 % of its conductivity:

```
package LowConductivityFuel
  package Fresh = TRANSFORM.Media.Solids.UO2;
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="LowConductivityFuel", T_min=273.15, T_max=3120);
  redeclare function extends density
  algorithm
    d := Fresh.density_T(state.T);
  end density;
  redeclare function extends specificHeatCapacityCp
  algorithm
    cp := Fresh.specificHeatCapacityCp_T(state.T);
  end specificHeatCapacityCp;
  redeclare function extends specificEnthalpy
  algorithm
    h := Fresh.specificEnthalpy_T(state.T);
  end specificEnthalpy;
  redeclare function extends thermalConductivity
  algorithm
    lambda := 0.7*Fresh.thermalConductivity_T(state.T);
  end thermalConductivity;
end LowConductivityFuel;
```

## Example

An insulated plate, 10 mm thick and 0.01 m² in area, has a material of its own. It starts at 300 K and gets 100 W for 100 s.

{{code constant-solids.mo}}

At the end the plate is at 357.8 K everywhere. By hand: 10 000 J in 0.2 kg raise the enthalpy by 50 000 J/kg, and $800\,(T - 300) + 0.1\,(T^2 - 300^2) = 50\,000$ gives 357.75 K.
