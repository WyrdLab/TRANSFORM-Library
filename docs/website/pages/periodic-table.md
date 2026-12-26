---
title: Periodic table and molar masses
class: TRANSFORM.PeriodicTable.CalculateMolarMass
kind: function
summary: These functions calculate the molar mass of a substance from its chemical formula, or of a mixture from formulas and mole fractions. A table and one record for each element hold the atomic number, the name and the molar mass.
limit: The molar masses are those of the elements as found in nature. They do not hold for enriched uranium, separated lithium-7 or heavy water.
scope:
  code: One mixture of gases and one of salts
none:
not_applicable:
  calculation: The functions add molar masses. Nothing is divided in space or time.
  validation: The molar masses are standard values from a table. The functions only add them.
checks:
- kind: code
  what: "Molar mass of a mixture of H₂, He, CO₂, H₂O, CH₄, N₂ and O₂ with changing mole fractions"
  reference: Standard atomic weights, by hand
  test: TRANSFORMTest.Utilities.MolarMass_Mixtures
  vars: ["unitTests.x[1]"]
  page: utilities-and-sensors
- kind: code
  what: "Molar mass of a salt of LiF, NaF and KF with changing mole fractions"
  reference: Standard atomic weights, by hand
  test: TRANSFORMTest.Utilities.MolarMass_Mixtures
  vars: ["unitTests.x[2]"]
  page: utilities-and-sensors
not_covered: |
  - The molar mass of each element by itself. Most elements are in neither mixture.
  - The messages for a wrong formula and for mole fractions that do not add up to 1.
references:
- {key: Baum2009, text: "E. M. Baum, M. C. Ernesti, H. D. Knox, T. R. Miller, A. M. Watson. *Nuclides and Isotopes: Chart of the Nuclides*, 17th edition. Bechtel Marine Propulsion Corporation, 2009. Inside cover."}
---
## Choosing

| Case | Class |
| --- | --- |
| Molar mass of a substance with a formula | `CalculateMolarMass` |
| Molar mass of a mixture with known mole fractions | `CalculateMolarMass_MoleFractionBased` |
| Data of one element | A record of `Elements`, such as `Elements.U` |
| Data of the elements 1 to 112 as arrays | `SimpleTable` |

## Equations

$$M = \sum_k n_k\, M_k, \qquad M_{mix} = \sum_i x_i\, M_i$$

$n_k$ is the number of atoms of element $k$ in the formula, $M_k$ its molar mass in the table, and $x_i$ the mole fraction of substance $i$. The table is from [Baum2009]. All molar masses are in kg/mol.

## Assumptions and limits

| Case | What happens |
| --- | --- |
| Elements without a standard atomic weight: Tc, Pm, Po to Ac, and Np to Cn | The functions stop with a message. In the table and in the records, `MM` is the placeholder 999 kg/mol. |
| Parentheses, spaces between elements, charges, or numbers that are not whole, as in `Ca(OH)2` or `UO2.02` | Stop with a message |
| Isotopes | `D` and `T` stop with a message. `U235` is read as 235 atoms of uranium, without a message. |
| Mole fractions that do not add up to 1 within 10<sup>-10</sup> | Stop with a message. A single negative fraction does not stop them. |
| An empty formula | 0 kg/mol, without a message |

## Use

- **Write the formula as in print,** with upper and lower case letters: `CO` is carbon monoxide, `Co` is cobalt. Write `CaO2H2` for calcium hydroxide.
- **Mole fractions:** write thirds as `{2/3, 1/3}`, or divide by the sum. Rounded values such as 0.667 and 0.333 add up to 1, but 0.67 and 0.34 do not.
- **Mass fractions** do not belong into `x_i`. Convert them first: $x_i = (w_i/M_i)/\sum_j (w_j/M_j)$.
- **A single element** needs no function call: `TRANSFORM.PeriodicTable.Elements.U.MM`.
- **Enriched or separated isotopes:** take the molar mass of the isotopes and add the parts yourself.

## Example

The salt of two parts LiF and one part BeF₂, once as a mixture and once as the formula Li₂BeF₄, and the share of uranium in uranium dioxide.

{{code periodic-table.mo}}

The mixture has 0.03296 kg/mol, and the formula, which holds three moles of the mixture, 0.09889 kg/mol. Uranium makes up 88.15 % of the mass of UO₂.
