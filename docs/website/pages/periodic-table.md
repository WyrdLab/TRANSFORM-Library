---
title: Periodic table and molar masses
class: TRANSFORM.PeriodicTable.CalculateMolarMass
kind: function
summary: These functions calculate the molar mass of a substance from its chemical formula, or of a mixture from formulas and mole fractions. A table and one record for each element hold the atomic number, the name and the molar mass.
limit: The molar masses are those of the elements as found in nature. They do not hold for enriched uranium, separated lithium-7 or heavy water.
scope:
  code: Two mixtures, formulas, 20 elements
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
- kind: code
  what: "Mass of an amount of substance from formulas with a number before Eu and Er, and with numbers of two digits"
  reference: "Standard atomic weights, by hand"
  test: TRANSFORMTest.PeriodicTable.MolarMass_Formulas
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: utilities-and-sensors
- kind: code
  what: "Mass of an amount of zinc and of lead"
  reference: "Standard atomic weights"
  test: TRANSFORMTest.PeriodicTable.MolarMass_Formulas
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: utilities-and-sensors
- kind: code
  what: "Molar mass of 20 elements from hydrogen to uranium"
  reference: "Isotope masses and abundances of NIST; standard atomic weight for Th and U"
  test: TRANSFORMTest.PeriodicTable.Elements_AtomicWeights
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]", "unitTests.x[11]", "unitTests.x[12]", "unitTests.x[13]", "unitTests.x[14]", "unitTests.x[15]", "unitTests.x[16]", "unitTests.x[17]", "unitTests.x[18]", "unitTests.x[19]", "unitTests.x[20]"]
  page: solid-properties
not_covered: |
  - The molar masses of the other elements.
  - The messages for a wrong formula and for mole fractions that do not add up to 1.
references:
- {key: Baum2009, text: "E. M. Baum, M. C. Ernesti, H. D. Knox, T. R. Miller, A. M. Watson. *Nuclides and Isotopes: Chart of the Nuclides*, 17th edition. Bechtel Marine Propulsion Corporation, 2009. Inside cover."}
- {key: CIAAW, text: "Commission on Isotopic Abundances and Atomic Weights. *Standard atomic weights*, 2021. [ciaaw.org](https://www.ciaaw.org/atomic-weights.htm)"}
- {key: Wieser2006, text: "M. E. Wieser. *Atomic weights of the elements 2005 (IUPAC Technical Report).* Pure and Applied Chemistry 78, 2051-2066, 2006. [doi:10.1351/pac200678112051](https://doi.org/10.1351/pac200678112051)"}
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

$n_k$ is the number of atoms of element $k$ in the formula, $M_k$ its molar mass in the table, and $x_i$ the mole fraction of substance $i$. The table of elements is from [Baum2009]. The molar masses are the standard atomic weights of 2005 [Wieser2006], and for Zn, Ge, Se and Mo those of 2021 [CIAAW]. All are in kg/mol.

## Assumptions and limits

| Case | What happens |
| --- | --- |
| Elements without a standard atomic weight: Tc, Pm, Po to Ac, and Np to Cn | The functions stop with a message. In the table and in the records, `MM` is the placeholder 999 kg/mol. |
| Parentheses, charges, or numbers that are not whole, as in `Ca(OH)2` or `UO2.02` | Stop with a message |
| A number after a space, as in `CaSO4 2H2O` | Stop with a message. Spaces between elements are allowed, as in `Li2 BeF4`. |
| Isotopes | `D` and `T` stop with a message. `U235` is read as 235 atoms of uranium, without a message. |
| Mole fractions that do not add up to 1 within 10<sup>-10</sup> | Stop with a message. So does a negative fraction. |
| An empty formula, or the number 0 after an element | Counts as no atom, without a message |
| A mole fraction below 10<sup>-10</sup> | The substance is left out, and its formula is not read |

## Use

- **Write the formula as in print,** with upper and lower case letters: `CO` is carbon monoxide, `Co` is cobalt. Write `CaO2H2` for calcium hydroxide and `CaSO4H4O2` for gypsum, CaSO₄·2H₂O.
- **Mole fractions:** write thirds as `{2/3, 1/3}`, or divide by the sum. Rounded values such as 0.667 and 0.333 add up to 1, but 0.67 and 0.34 do not.
- **Mass fractions** do not belong into `x_i`. Convert them first: $x_i = (w_i/M_i)/\sum_j (w_j/M_j)$.
- **A single element** needs no function call: `TRANSFORM.PeriodicTable.Elements.U.MM`.
- **Enriched or separated isotopes:** take the molar mass of the isotopes and add the parts yourself.

## Example

The salt of two parts LiF and one part BeF₂, once as a mixture and once as the formula Li₂BeF₄, and the share of uranium in uranium dioxide.

{{code periodic-table.mo}}

The mixture has 0.03296 kg/mol, and the formula, which holds three moles of the mixture, 0.09889 kg/mol. Uranium makes up 88.15 % of the mass of UO₂.
