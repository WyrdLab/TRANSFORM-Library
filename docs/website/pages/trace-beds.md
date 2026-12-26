---
title: Adsorber beds with decay
class: TRANSFORM.Fluid.TraceComponents.TraceDecayAdsorberBed
kind: component
summary: These models follow radioactive trace substances through a bed, for example of charcoal, that holds them back while the carrier gas passes. They give the amounts that leave, the daughters that form and the heat of the decay. Both classes are under construction, so a release may change them without notice.
limit: The bed stores no trace substances. A change at the inlet reaches the outlet at once, although the substances stay in a real bed for hours or days.
scope:
  code: Decay chain, heat balance, decay energies
none:
  calculation: No refinement has been recorded. The figure below shows the error for one chain. Repeat your run with twice the number of volumes and compare the daughters.
  validation: No measurement of a bed has been compared yet.
checks:
- kind: code
  what: "Flow of iodine-135 and xenon-135 that leaves, and decay heat, chain from tellurium-135, 100 volumes, residence time that grows"
  reference: Exact solution of the chain along the bed (Bateman)
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_DecayChain
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: adsorber-beds
- kind: code
  what: "The same for `TraceDecayAdsorberBed_sparseMatrix` with a given mass of adsorber and a flow that doubles"
  reference: The same
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_DecayChain
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: adsorber-beds
- kind: code
  what: "Both beds in steady state, water, with a pressure drop, decay heat and a heat port that heats and cools: rise of the enthalpy"
  reference: Heat balance of the bed, by hand
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_HeatBalance
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: adsorber-beds
- kind: code
  what: "The same: temperatures of the volumes"
  reference: Heat balance of each volume, by hand
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_HeatBalance
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: adsorber-beds
- kind: code
  what: "Decay heat of three volumes and of the delayed neutron precursors, and temperature rise, with the energies of the data records"
  reference: Atoms that enter times the energy per decay, by hand
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_DecayEnergies
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: adsorber-beds
- kind: code
  what: "Both beds while the flow falls to zero, rests and starts again: flows of a parent and its daughter, and of iodine-135 and xenon-135, behind the bed"
  reference: "Decay during the residence time, by hand; no flow at rest"
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_StoppedFlow
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: adsorber-beds
- kind: code
  what: "Temperature behind both beds with `energyDynamics = SteadyState`, humid air that is heated, forward and backward"
  reference: "Heat balance with the enthalpies of dry air and of steam from IAPWS formulations"
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_SteadyEnergy
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: K
  page: adsorber-beds
- kind: code
  what: "The same: rise of the enthalpy, and the start temperature that a bed keeps while nothing flows"
  reference: "Heat divided by the flow, and the start temperature given"
  test: TRANSFORMTest.Fluid.TraceSubstances.AdsorberBeds_SteadyEnergy
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: adsorber-beds
not_covered: |
  - The warming of the bed over time (`energyDynamics` other than `SteadyState`).
  - Trace substances in reverse flow, for which the models are not made.
---
## Choosing

| Case | Class |
| --- | --- |
| A few substances, decay data as vectors and a matrix | `TraceDecayAdsorberBed` |
| Many isotopes from a data record, with or without precursor groups of delayed neutrons | `TraceDecayAdsorberBed_sparseMatrix` |

## Equations

Substance $j$ stays in the bed for the residence time

$$\tau_j = \frac{K_j\, m_{ads}}{\dot V}$$

$K_j$ is the adsorption coefficient (`K`, volume of gas per mass of adsorber), $m_{ads}$ the mass of adsorber (`mAdsorber`) and $\dot V$ the volume flow at the inlet.

The bed is divided into $n$ volumes (`nV`). The flow $\dot n_{i,j}$ of substance $j$ that enters volume $i$ decays there for $\tau_j/n$ with the decay constant $\lambda_j$. The decays $d_{i,j}$ per second and the flow that goes on are

$$d_{i,j} = \dot n_{i,j} \left(1 - e^{-\lambda_j \tau_j/n}\right), \qquad \dot n_{i+1,j} = \dot n_{i,j} - d_{i,j} + \sum_k P_{jk}\, d_{i,k}$$

$P_{jk}$ is the number of atoms $j$ that form in one decay of $k$ (`parents`, row $j$ and column $k$).

Bed and gas share one temperature $T_i$ in each volume:

$$\frac{m_{ads}}{n}\, c_p\, \frac{d T_i}{d t} = \dot H_i - \dot H_{i+1} + \sum_j E_j\, d_{i,j} + \dot Q_i$$

$c_p$ is the heat capacity of the adsorber (`cp_adsorber`), $\dot H_i$ the flow of enthalpy into the volume, $E_j$ the energy per decay (`Qs_decay`) and $\dot Q_i$ the heat from the heat port.

## Assumptions and limits

- **Residence times follow the present flow.** After a change of flow, the outlet takes its new steady value at once.
- **All decay energy stays in the bed.** Give a smaller `Qs_decay` for gamma rays that escape.
- **The adsorption coefficient is an input.** It does not follow temperature, moisture or loading. A bed that warms up holds the gases for a shorter time; to include this, give `mAdsorber` and make `K` a function of a mean of `Ts_adsorber`. All volumes share one `K`.
- **Flow from `port_a` to `port_b` only.** In reverse flow the trace substances pass without decay, and a warning says so. The flow may stop: below `m_flow_small` ($10^{-9}$ kg/s) the residence times stop growing.
- **Pressure drop** in proportion to the mass flow, `R` times $\dot m$.

## Use

### Number of volumes

{{figure bed-volumes | Iodine-135 (half-life 6.6 h) enters a bed that holds it twice as long as its daughter xenon-135 (9.1 h). The figure uses the equations of the model; the exact solution is that of infinitely many volumes.}}

A substance without parents is exact with any number of volumes. A daughter decays only in the volumes after the one in which it forms, so with too few volumes its amount is wrong. In the figure, too much xenon leaves. With one volume, the default, a daughter that forms in the bed does not decay there at all.

### Size of the bed

- **A bed of known mass:** give `mAdsorber` and all `K`. The residence times then follow the flow.
- **A known residence time:** give `tau_res`, the residence time of the substance with the number `iC`. The model calculates the mass from the present flow. When the flow changes, the mass changes with it and the residence time does not, so this suits a constant flow only. For the other substances only the ratio of their `K` to that of `iC` matters. Leave `mAdsorber` at its default: a given value counts, also with `use_tau = true`.

### Decay data

- **`TraceDecayAdsorberBed`:** set `lambdas`, `parents` and `Qs_decay`, each in the order of `extraPropertiesNames` of the medium. Without `parents` no daughters form, and without `Qs_decay` the decay gives no heat. `Qs_decay` belongs to one unit of the substance: a value in J per decay needs concentrations in atoms per kg.
- **`TraceDecayAdsorberBed_sparseMatrix`:** choose the records `Data_PG` and `Data_ISO`. The medium must hold the precursor groups first and then the isotopes. The energies come from the records. Check `w_near_decay` and `w_far_decay` there: in the default records they are zero.

### Heat

- `use_HeatPort = true` adds one heat port for each volume, at the temperature of the adsorber.
- With `energyDynamics = SteadyState` the bed takes its final temperature at once. Without flow and without heat from its port, that is the start temperature. Otherwise it warms up with the heat capacity of the adsorber, from a straight line between `T_a_start` and `T_b_start`. With `FixedInitial` it starts exactly on this line; with one volume, at the mean.

## Example

Helium with iodine-135 passes a bed that holds xenon for 24 h and iodine for 48 h.

{{code trace-beds.mo}}

Of the iodine 0.65 % leaves. The xenon that leaves is 25.4 % of the iodine that entered; the exact value is 24.2 %. The bed holds 533 kg of adsorber, and the helium leaves 0.72 K warmer.
