---
title: Transfer of trace substances between a pipe wall and the fluid
class: TRANSFORM.Fluid.ClosureRelations.MassTransfer.Models.DistributedPipe_TraceMass_1D_MultiTransferSurface.Shs_SinglePhase_2Region
kind: correlation
summary: These models calculate how much of a trace substance, such as tritium or a corrosion product, passes between a pipe wall and the fluid. The flow is proportional to the difference of the concentrations at the wall and in the fluid.
limit: For a single phase and for amounts too small to change the flow. With the default diffusion coefficient, the models with a Sherwood number pass practically nothing, without a message.
scope:
  code: Given coefficients, laminar flow and flow at rest
not_applicable:
  calculation: Each segment is a formula. The error from dividing a pipe into volumes is shown on the page of the pipe.
none:
  validation: No measurement has been compared yet. Compare the Sherwood number with one measured for your substance and pipe, or give your own coefficient.
checks:
- kind: code
  what: "Mass transfer coefficient in laminar flow, model for one wall surface, forward, at rest and backward"
  reference: "Equation of Sieder and Tate with the lower limit of 3.66 [Incropera2007], by hand"
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_LongPipe
  vars: ["unitTests.x[6]"]
  page: wall-mass-transfer
- kind: code
  what: "Molar flow in laminar flow, model for any number of wall surfaces with one surface, forward, at rest and backward"
  reference: "The lower limit of 3.66, by hand"
  test: TRANSFORMTest.HeatAndMassTransfer.MassTransfer.Sherwood_LongPipe
  vars: ["unitTests.x[7]"]
  page: wall-mass-transfer
- kind: code
  what: "Molar flow with given coefficients and with given Sherwood numbers and lengths, two substances, 3 parallel pipes"
  reference: Coefficient times area times difference of concentrations, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.WallMass_GivenCoefficients
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: wall-mass-transfer
- kind: code
  what: Molar flow through a layer whose surface has the concentration of the fluid, and that concentration
  reference: Diffusion through the layer, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.WallMass_GivenCoefficients
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: wall-mass-transfer
- kind: code
  what: Molar and mass flow where only one of two substances passes, two walls in each segment
  reference: Coefficient times area times difference of concentrations, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.WallMass_GivenCoefficients
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  page: wall-mass-transfer
not_covered: |
  - The turbulent Sherwood number inside the pipe models.
  - `Shs_SinglePhase_2Region`, `Shs` and `Ideal` with several wall surfaces.
  - A diffusion coefficient that depends on the temperature.
references:
- {key: Stempien2015, text: "J. D. Stempien. *Tritium Transport, Corrosion, and Fuel Performance Modeling in the Fluoride Salt-Cooled High-Temperature Reactor (FHR).* PhD thesis, Massachusetts Institute of Technology, 2015, pages 155-157. [hdl.handle.net/1721.1/103727](http://hdl.handle.net/1721.1/103727)"}
- {key: Incropera2007, text: "F. P. Incropera, D. P. DeWitt, T. L. Bergman, A. S. Lavine. *Fundamentals of Heat and Mass Transfer*, 6th edition, 2007, chapter 8."}
---
## Choosing

| Case | Class |
| --- | --- |
| The coefficient follows from the flow | `Shs_SinglePhase_2Region` |
| You know the mass transfer coefficient | `AlphasM` |
| You know the Sherwood number | `Shs` |
| The resistance between fluid and wall does not matter | `Ideal` |

These classes are for a [pipe with any number of wall surfaces](../../../../Pipes/GenericPipe_MultiTransferSurface.html). The package `DistributedPipe_TraceMass_1D` has the same for `GenericPipe` with one wall surface, kept for existing models. There, the first one is called `Shs_SinglePhase_Overall`.

## Equations

Molar flow of a substance from one wall surface of area $A$ into the fluid, in one segment of one pipe:

$$\dot n = \alpha_M\, A\, (C_w - C_f), \qquad C_f = \frac{c\,\rho}{M}, \qquad \alpha_M = Sh\, \frac{D_{ab}}{D}$$

$C_w$ is the concentration at the port of the wall in mol/m³, $c$ the amount per kilogram of fluid, $\rho$ the density, $M$ the entry of `MMs`, $D_{ab}$ the diffusion coefficient in the fluid and $D$ the hydraulic diameter.

With the Reynolds number $Re$, the Schmidt number $Sc = \mu/(\rho D_{ab})$ and the length $L$ of the whole pipe [Stempien2015]:

$$Sh_{lam} = \max\left(1.86\left(Re\, Sc\, \frac{D}{L}\right)^{1/3},\ 3.66\right), \qquad Sh_{turb} = 0.023\,Re^{0.8} Sc^{0.4}$$

The laminar value holds up to $Re$ 2300, the turbulent one from 4000. In between, a smooth curve joins them, as for [heat transfer](../../../HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Nus_SinglePhase_2Region.html#equations).

`AlphasM` takes $\alpha_M$ and `Shs` takes $Sh$ from you. `Ideal` sets $C_w = C_f$.

{{figure sherwood-regions | Sherwood number of `Shs_SinglePhase_2Region`. The gray band is the joining curve. The figure uses the equations of the class.}}

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Laminar equation | $Re$ 13 to 2030 [Stempien2015] | Used without a warning up to 2300. Where $Re\,Sc\,D/L$ is below about 8, and at rest, the value is 3.66, for a round pipe with one concentration at the wall |
| Turbulent equation | $Re$ above 10 000 [Stempien2015] | Used from 4000 on, without a warning |
| Joining curve | None | It is not a correlation |
| Phases | One | No model here for boiling fluids |

- The laminar value is the mean over the whole pipe. The first segments do not get a higher value.
- The amount that passes changes neither the mass nor the energy of the fluid.
- The concentration at the wall is that in the fluid at its surface. If the wall holds the substance at another concentration, for example by its solubility, put that relation between the wall model and the port.

## Use

- **In the pipe,** set `use_TraceMassTransfer = true`, choose the model as `TraceMassTransfer` and connect `massPorts[segment, surface]`; in `GenericPipe` it is `massPorts[segment]`. With several surfaces, give the area of each one in the geometry. The medium must have the substance in `extraPropertiesNames`.
- **Set the diffusion coefficient.** Choose a `DiffusionCoeff` and its values. The default is about 2·10⁻¹⁶ m²/s. `PowerLawTemperature` and `ArrheniusEquation` make it follow the temperature of the fluid. `ArrheniusEquation` takes tritium in a fluoride salt, row 1 of its table, unless you choose another row in `iTable` or set `use_RecordData = false`.
- **Set the coefficient in `AlphasM`:** `alphaM0` is zero by default. In `Shs` the default of `Sh0`, 7.54, is for developed laminar flow between wide parallel plates. For a length other than the hydraulic diameter set `use_DefaultDimension = false` and `dimension0`, which is zero by default.
- **`MMs`:** the molar mass in kg/mol if the medium counts kilograms per kilogram, or the Avogadro number if it counts atoms per kilogram. The default is 1.
- **Only some of the substances:** `iC` lists the indices of those that pass, for example `iC = {2}`. `MMs` and the wall then have one entry for each of them, in that order. The models of `DistributedPipe_TraceMass_1D` always pass all.

## Example

A substance of 100 g/mol dissolves from the wall of a tube of 20 mm and 10 m into water at 0.3 kg/s. The concentration at the wall is 1 mol/m³ and the diffusion coefficient 1.5·10⁻⁹ m²/s.

{{code trace-wall-transfer.mo}}

The Reynolds number is 19 099, the Schmidt number 669.6 and the Sherwood number 825.8. The first segment gives off 3.84·10⁻⁶ mol/s, and the water leaves with 0.1204 mol/m³.
