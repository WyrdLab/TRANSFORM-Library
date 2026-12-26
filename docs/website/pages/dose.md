---
title: Absorbed dose from a source, an emitter in tissue or a beam
class: TRANSFORM.Nuclear.DoseCalculations.Dose_GammaPointSource
kind: component
summary: These models add up the absorbed dose over time. There is one for gamma rays from a small source at a distance, one for an emitter that is spread in tissue, and one for a parallel beam of charged particles.
limit: The gamma model counts only photons that arrive directly. Shielding, scattering and air on the way are left out.
scope:
  code: All three models, sources that change in time
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The model adds up a dose rate over time and nothing is divided in space. For a source that changes fast, repeat the run with a tenfold smaller solver tolerance.
  validation: No measurement has been compared yet.
checks:
- kind: code
  what: "Dose from 370 GBq of cesium-137 that moves from 1.5 m to 8.7 m in one hour"
  reference: Start value and integral over time, by hand
  test: TRANSFORMTest.Nuclear.Dose_TissueAndGamma
  vars: ["unitTests.x[2]"]
  page: reactor-kinetics
- kind: code
  what: "Dose from electrons of carbon-14 in tissue, with an activity that falls, one hour"
  reference: Start value and integral over time, by hand
  test: TRANSFORMTest.Nuclear.Dose_TissueAndGamma
  vars: ["unitTests.x[1]"]
  page: reactor-kinetics
- kind: code
  what: "Dose from a steady proton beam and from one that fades, one minute"
  reference: Start value and integral over time, by hand
  test: TRANSFORMTest.Nuclear.Dose_ParticleBeam
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: reactor-kinetics
not_covered: |
  - Measured doses, and calculations of radiation transport.
  - The default `mu_rho`. It is a value of the library without a source in the code.
references:
- {key: Turner2007, text: "J. E. Turner. *Atoms, Radiation, and Radiation Protection*, 3rd edition. Wiley-VCH, Weinheim, 2007. Section 12.9, pages 379 to 382."}
- {key: Hubbell, text: "Hubbell and Seltzer. Tables of mass energy-absorption coefficients, NIST. Value for water at 662 keV, as used in the test of this page."}
---
## Choosing

| Source | Class |
| --- | --- |
| Gamma rays from a small source outside the body | `Dose_GammaPointSource` |
| Alpha particles or electrons of low energy, from a substance spread evenly in the tissue | `Dose_AlphaBetaTissue` |
| Parallel beam of protons or other charged particles onto a thin layer | `Dose_ChargedParticleBeam` |

## Equations

All three give the absorbed dose $D$ in J/kg, which is the unit gray (Gy) [Turner2007].

**Gamma rays from a small source,** with the activity $C$, the photon energy per decay $E$, the distance $r$ and the mass energy-absorption coefficient $\mu_{en}/\rho$ (`mu_rho`):

$$\frac{d D}{d t} = \frac{C E}{4 \pi r^2}\, \frac{\mu_{en}}{\rho}$$

**Emitter in tissue,** with the activity per mass of tissue $A$ and the average energy of the particles per decay $\bar E$ (`E_bar`):

$$\frac{d D}{d t} = A\, \bar E$$

**Beam of charged particles,** with the particles per area and time $\Phi$ (`phi`), the density $d$ of the tissue and the change of the particle energy along its path by collisions $dE/dx$ (`dE_dx`), which is negative:

$$\frac{d D}{d t} = -\frac{d E}{d x}\, \frac{\Phi}{d}$$

## Assumptions and limits

- **Absorbed dose only.** The models do not weight the kind of radiation or the organ. They do not give an equivalent dose in sievert.
- **Small source.** The distance has to be large compared with the size of the source. At $r = 0$ the run stops with a division by zero.
- **No attenuation.** Nothing between source and point absorbs or scatters photons.
- **Balance of the electrons.** The gamma model takes the energy that the photons give to electrons at a point as the dose there. This holds inside a material, not at its surface.
- **Energy stays in the tissue.** `Dose_AlphaBetaTissue` counts all energy of the particles. Do not use it for gamma rays, or for electrons that leave the tissue.
- **Thin layer.** In `Dose_ChargedParticleBeam` the particles cross the whole layer with the same `dE_dx`. The layer has to be much thinner than their range.

## Use

- Set `mu_rho` for the energy of the photons and the material that receives the dose. The default, 0.0027 m²/kg, is 17 % below the value of water for 662 keV, 0.00326 m²/kg [Hubbell].
- `E` is the energy of **all photons of one decay on average**: the energy of the photon times the number of photons per decay. For photons of several energies, use one model for each energy, because `mu_rho` differs, and add the doses.
- Give energies in joules. 1 MeV is 1.602·10⁻¹³ J; `TRANSFORM.Units.Conversions.Functions.Energy_J.from_MeV` converts.
- Give `dE_dx` as a negative number and per length, not per mass. A positive value stops the run with a message.
- `D` is the dose since the start of the run, on top of `D_start`; the dose rate is `der(D)`. Set `D(fixed=true)`: without it `D_start` is only a proposal to the tool.
- All inputs may change in time: a source that decays, a person who moves, a beam that is switched off.

## Example

A person works 2 m from a source of 37 GBq of cesium-137 for 10 min and then 5 m from it for another 10 min. Copy the model into a new file and run it.

{{code dose.mo}}

The dose at a point in tissue there is 0.151 mGy. By hand: the 10 min at 2 m give 0.130 mGy, and those at 5 m, with $(2/5)^2$ of the dose rate, 0.021 mGy.
