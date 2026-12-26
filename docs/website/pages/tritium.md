---
title: Fission products and tritium in flowing salt
class: TRANSFORM.Nuclear.ReactorKinetics.Reactivity.FissionProducts_externalBalance_withTritium
kind: component
summary: This model calculates how fast fission products and tritium form and disappear in each volume of a molten salt in a reactor, and the reactivity they take. It has no balance of its own. The fluid volumes add its sources to what the flow brings and takes away.
limit: Each reaction has one cross-section, the same in all volumes. The values for the salt are averages of one reactor type, so use those of your reactor.
scope:
  code: Tritium from lithium and beryllium, xenon in two volumes
  calculation: No refinement of the time step recorded
  validation: None
none:
  calculation: No refinement of the time step has been recorded. The model divides nothing in space; the number of volumes is that of your fluid model. Repeat the run with a tenfold smaller solver tolerance, and with twice the number of volumes.
  validation: No comparison with a measurement is recorded. Compare the tritium with a measured balance of your loop, or with a calculation of the neutron flux and its spectrum, before you use it for a decision.
checks:
- kind: code
  what: "Li-6 left after up to 231 days, sum of two volumes of unequal flux"
  reference: "Exact solution, matrix exponential of the balances"
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Tritium_FromLithium
  vars: ["unitTests.x[1]"]
  page: reactor-kinetics
- kind: code
  what: "The same: tritium from Li-6, Li-7 and fission, less its decay"
  reference: Exact solution of the balance
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Tritium_FromLithium
  vars: ["unitTests.x[2]"]
  page: reactor-kinetics
- kind: code
  what: "The same: reactivity of Li-6"
  reference: Absorption over neutrons from fission, by hand
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Tritium_FromLithium
  vars: ["unitTests.x[3]"]
  page: reactor-kinetics
- kind: code
  what: "Li-6 that forms from Be-9 in salt without lithium, in two volumes of unequal flux, up to 6.3 years"
  reference: "Exact solution, matrix exponential of the balances"
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Tritium_FromBeryllium
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: reactor-kinetics
- kind: code
  what: "The same: Be-9 left in the second volume, and tritium in both, also from fission"
  reference: "The same exact solution"
  note: Limit of Be-9. For the tritium it is 0.001 %.
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Tritium_FromBeryllium
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: reactor-kinetics
- kind: code
  what: "Atoms of Xe-135, sum of two volumes of unequal flux, at steady power, after a fall to half power and after shutdown"
  reference: Exact solution, matrix exponential of the decay chain
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Xenon_PowerChange
  vars: ["unitTests.x[4]"]
  page: reactor-kinetics
- kind: code
  what: "The same: reactivity of Xe-135"
  reference: The same exact solution
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Xenon_PowerChange
  vars: ["unitTests.x[5]"]
  page: reactor-kinetics
- kind: code
  what: "Half-life of He-6 in `FLiBe`"
  reference: ENSDF, evaluated nuclear structure data
  test: TRANSFORMTest.Nuclear.ReactorKinetics.DataRecords_Sources
  vars: ["unitTests.x[9]"]
  page: reactor-kinetics
not_covered: |
  - Tritium made in a salt loop, against a measurement.
  - The cross-sections of `FLiBe`. The test takes them as given.
  - The decay heat of `FissionProducts_externalBalance_withTritium_withDecayHeat`. It uses the formulas of the version for fuel that stays in place, which has a test.
references:
- {key: Stempien2015, text: "J. D. Stempien. *Tritium Transport, Corrosion, and Fuel Performance Modeling in the Fluoride Salt-Cooled High-Temperature Reactor (FHR).* PhD thesis, Massachusetts Institute of Technology, 2015. Table 2.1."}
---
## Choosing

| Case | Class |
| --- | --- |
| Sources and reactivity in flowing salt | `FissionProducts_externalBalance_withTritium` |
| The same, with the decay heat of the fission products | `FissionProducts_externalBalance_withTritium_withDecayHeat` |
| Fuel that stays in place | [`FissionProducts`](FissionProducts.html) |
| A reactor with flowing fuel | [`PointKinetics_L1_atomBased_external`](../PointKinetics_L1_powerBased.html), which contains the model with decay heat |

`Data_TR` holds the substances from which neutrons make tritium:

| Record | Content |
| --- | --- |
| `FLiBe` | Li-6, Li-7, Be-9 and He-6, for salts of lithium fluoride and beryllium fluoride |
| `tritium_0` | None. This is the default. |

## Equations

### Flux and fission products

The volume $i$ has the volume $V_i$ (`Vs`) and the share $s_i$ (`SF_Q_fission`) of the fission power $Q$. Its fission rate and neutron flux are

$$F_i = \frac{s_i Q}{w_f}, \qquad \phi_i = \frac{F_i}{\Sigma_f V_i}$$

with the energy per fission $w_f$ (`w_f_start`) and the macroscopic fission cross-section $\Sigma_f$ (`SigmaF_start`). The source of the fission product $j$ with $N_{ij}$ atoms (`mCs`) in the volume is

$$G_{ij} = \gamma_j F_i + \sum_k a_{jk} \lambda_k N_{ik} - (\lambda_j + \sigma_j \phi_i)\, N_{ij} + T_{ij}$$

$\gamma$ is the yield per fission, $\lambda$ the decay constant, $\sigma$ the absorption cross-section and $a_{jk}$ (`parents`) the atoms of $j$ from one decay of $k$. $T_{ij}$ is the tritium from the salt. It goes to the product named `1-H-3` and is zero for all others.

### Tritium from the salt

A substance $m$ of the salt has $M_{im}$ atoms (`mCs_TR`) and two cross-sections: $\sigma_{T,m}$ (`sigmasT`) for reactions that make tritium, and $\sigma_{A,m}$ (`sigmasA`) for all others.

$$T_i = \phi_i \sum_m \sigma_{T,m} M_{im}$$

$$G_{TR,im} = \sum_k a_{mk} \lambda_k M_{ik} + \phi_i \sum_k b_{mk} \sigma_{A,k} M_{ik} - \big(\lambda_m + (\sigma_{A,m} + \sigma_{T,m})\, \phi_i\big)\, M_{im}$$

$b_{mk}$ (`parentsA`) are the atoms of $m$ from one absorption in $k$. With `FLiBe`, Be-9 absorbs a neutron and becomes He-6, which decays to Li-6 with a half-life of 0.8 s. In the long run Li-6 is made as fast as it is lost:

$$\frac{N_{Li6}}{N_{Be9}} = \frac{\sigma_{A,Be9}}{\sigma_{T,Li6} + \sigma_{A,Li6}} = \frac{0.00363}{148.032} = 2.45 \cdot 10^{-5}$$

### Reactivity

$$\rho_{ij} = -s_i\, \frac{\sigma_j N_{ij}}{\bar\nu\, \Sigma_f V_i}$$

The reactivity of the salt uses $\sigma_A + \sigma_T$. The sum over the volumes is the reactivity of the core. $\bar\nu$ (`nu_bar_start`) is the number of neutrons per fission.

## Assumptions and limits

- **Cross-sections of one reactor type.** Those of `FLiBe` are averages over neutron energy and salt volume in a pebble bed cooled by this salt [Stempien2015]. For Li-6 this is 148 barn, while neutrons of 2200 m/s have about 940 barn. For your reactor, extend the record or set `sigmasT_TR_start` and `sigmasA_TR_start`.
- **Tritium needs its place.** Without a product named `1-H-3` in `Data`, the tritium from the salt is lost. A warning says so.
- **Only sources.** Where the tritium goes after that, such as through a wall or into a gas, is the task of other models.
- **No heat from the salt.** The decay of He-6 adds no heat.
- **Shares.** `SF_Q_fission`, `fissionSources_start` and each row of `fissionTypes_start` must add up to 1. A warning says when they do not.

## Use

### Connection to the salt

- Add `mC_gens` and `mC_gens_TR` to the trace substances of the fluid volumes. They already contain decay, absorption and the tritium. Volumes outside the core need their decay from you.
- Give `mCs`, `mCs_TR` and `Vs` for all parallel channels together. The amounts are atoms, not concentrations.
- `mCs` and `mCs_TR` are zero by default. Without `mCs_TR` the salt makes no tritium, only fission does, and there is no message.
- `summary_traceSubstances` gives the names, decay constants and decay chains of all substances in one order, for the medium and for the volumes outside the core. Give it the same records as this model; its default is invented test data.

### Fuel data

- With dissolved fuel, `Vs` are the salt volumes and `SigmaF_start` belongs to the salt. The defaults belong to no reactor; a warning comes only for a flux above 10²⁰ 1/(m²·s) at the start.
- With solid fuel beside the salt, `Vs` and `SigmaF_start` belong to the fuel. Only their product counts.

### Enrichment of the lithium

{{figure tritium-salt | Tritium made per day in 10 t of the salt 2 LiF + BeF₂ that stay in the flux, with the data `FLiBe`. Tritium from fission is not in it. The figure uses the exact solution for constant Li-7 and Be-9, with He-6 that decays at once.}}

Fresh salt makes most of its tritium from the rest of Li-6. This moves to its balance with Be-9 with the time constant $1/((\sigma_T + \sigma_A)\phi)$: it burns away, and rises only in lithium with more than 99.9988 % Li-7. The tritium in the long run comes from Be-9 and Li-7 and hardly depends on the enrichment. In a loop only the salt in the core is in the flux, so the change takes longer by the ratio of the whole salt to the salt in the core.

### Decay heat

In `FissionProducts_externalBalance_withTritium_withDecayHeat`, `Qs_near` is the heat of the electrons and `Qs_far` that of the gamma rays. In the point kinetics, `Qs` already contains `Qs_near`; add only `Qs_far`. If you use the model alone, add both. Leave the decay heat out of `w_f_start`.

## Example

10 t of salt with 99.995 % Li-7 stay in a core of 250 MW for 20 years. The model writes the balance of the volume itself; in a loop the pipe does this. Copy the model into a new file and run it.

{{code tritium.mo}}

At the start the salt makes 0.043 g of tritium per day, at the end 0.014 g. By hand, with the flux of 9.75·10¹⁷ 1/(m²·s) and the time constant of 2.2 years: in the long run Be-9 gives 0.0093 g and Li-7 0.0051 g per day, together 0.0144 g.

## Implementation

- **Stiffness.** He-6 follows its source within seconds, Li-6 within years. Use a stiff solver, such as DASSL.
- **Scaling.** Amounts are near 10²⁴ atoms. When you write your own balance, divide the states by a large number, as in the example.
