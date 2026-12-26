---
title: Point kinetics of a reactor
class: TRANSFORM.Nuclear.ReactorKinetics.PointKinetics_L1_powerBased
kind: component
summary: This model calculates the fission power of a reactor from its reactivity, with delayed neutrons, temperature feedback, decay heat and fission products such as xenon. It is for fuel that stays in place. A second model on this page is for fuel that flows, such as a molten salt.
limit: One value of power stands for the whole core. Its shape in space stays as you give it, also when a control rod moves.
scope:
  code: Steps of reactivity, feedback, absorbers, neutron source, decay heat
  calculation: No refinement of the time step recorded
  validation: Delayed neutrons lost by flowing fuel, one reactor
none:
  calculation: No refinement of the time step has been recorded. Nothing is divided in space, so only the error in time is left. Repeat the run with a tenfold smaller solver tolerance and compare the power.
checks:
- kind: code
  what: "Fission power up to 10 s after a step of reactivity of +0.0025 and of -0.005, six groups of precursors"
  reference: Exact solution, the seven roots of the inhour equation
  test: TRANSFORMTest.Nuclear.ReactorKinetics.PointKinetics_Inhour
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: reactor-kinetics
- kind: code
  what: "The same with `PointKinetics_L1_atomBased_external` and precursors in four volumes of seven parallel channels"
  reference: The same exact solution
  test: TRANSFORMTest.Nuclear.ReactorKinetics.PointKinetics_Inhour
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: reactor-kinetics
- kind: code
  what: "Fission power after a step of +0.0025 that two feedbacks make together"
  reference: The same exact solution
  test: TRANSFORMTest.Nuclear.ReactorKinetics.PointKinetics_ReactivityTerms
  vars: ["unitTests.x[1]"]
  page: reactor-kinetics
- kind: code
  what: "The same step made by an input and an absorber beside the fuel, with the xenon of long operation present"
  reference: The same exact solution, which leaves out the small change of the xenon in 10 s
  test: TRANSFORMTest.Nuclear.ReactorKinetics.PointKinetics_ReactivityTerms
  vars: ["unitTests.x[2]"]
  page: reactor-kinetics
- kind: code
  what: "Fission power, and power with the decay heat of eleven groups, over 40 s with xenon, a feedback, a neutron source and changed fraction of delayed neutrons and generation time"
  reference: The same balances, integrated outside Modelica
  test: TRANSFORMTest.Nuclear.ReactorKinetics.PointKinetics_SparseAndDense
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: reactor-kinetics
- kind: code
  what: "Reactivity with two absorbers in the coolant beside the fuel"
  reference: Absorption over neutrons from fission, by hand
  test: TRANSFORMTest.Nuclear.ReactorKinetics.CoolantAbsorber_FuelVolume
  vars: ["unitTests.x[5]"]
  page: reactor-kinetics
- kind: code
  what: "Share of the delayed neutrons still to come 0 to 100 s after the fissions, `precursorGroups_6_FLiBeFueledSalt`"
  reference: ENDF/B-VII.0, as tabulated in [Zhou2015]
  test: TRANSFORMTest.Nuclear.ReactorKinetics.DataRecords_Sources
  vars: ["unitTests.x[1]"]
  page: reactor-kinetics
- kind: code
  what: "The same, `precursorGroups_6_TRACEdefault`"
  reference: The groups of Keepin, as tabulated in [Zhou2015]
  test: TRANSFORMTest.Nuclear.ReactorKinetics.DataRecords_Sources
  vars: ["unitTests.x[2]"]
  page: reactor-kinetics
- kind: code
  what: "Largest relative difference of precursors and decay heat after a power history that contains the decay heat: a rise with two ramps, a shutdown after a year, steady power"
  reference: The same equations, integrated outside Modelica
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Functions.PowerHistory_DecayHeat
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: reactor-kinetics
- kind: code
  what: "The same after a history of the fission power with a rise in 0.5 s and a step"
  reference: The same equations, integrated along the history
  test: TRANSFORMTest.Nuclear.ReactorKinetics.Functions.PowerHistory_Steps
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: reactor-kinetics
- kind: code
  level: system
  what: "`PointKinetics_L1_atomBased_external` in a circuit of molten salt: reactivity lost because the salt carries precursors out of the core"
  reference: Exact solution for salt that flows without mixing
  test: TRANSFORMTest.Experiments.MoltenSalt_PumpStartStop
  vars: ["channels.loss", "vessel.loss"]
  page: experiments/molten-salt-pump
- kind: validation
  level: system
  what: "The same circuit near zero power, only the graphite channels counted as core: share of the loss that is left 5 to 70 s after the fuel pump stops"
  reference: Movement of the control rod in the Molten Salt Reactor Experiment [ORNL4233]
  test: TRANSFORMTest.Experiments.MoltenSalt_PumpStartStop
  vars: [share_channels]
  scale: 100
  unit: "% of the loss with the pump running"
  page: experiments/molten-salt-pump
- kind: validation
  level: system
  what: "The same circuit with the pump running: reactivity lost"
  reference: Measured loss, 0.212 % [ORNL4233]
  test: TRANSFORMTest.Experiments.MoltenSalt_PumpStartStop
  result: "0.284 % when only the graphite channels count as core, 0.117 % when the plenums count fully as well. After the pump starts, the calculated loss comes about 3 s too early."
  page: experiments/molten-salt-pump
not_covered: |
  - A power transient of a reactor, against a measurement.
  - Decay heat of `decayHeat_11_TRACEdefault`, against a standard or a measurement.
  - A step of reactivity above the fraction of delayed neutrons.
references:
- {key: Zhou2015, text: "H. Zhou and others. *Measurements of effective delayed neutron fraction in a fast neutron reactor using the perturbation method.* arXiv:1510.06276, 2015. Table 5."}
- {key: ORNL4233, text: "B. E. Prince, S. J. Ball, J. R. Engel, P. N. Haubenreich, T. W. Kerlin. *Zero-Power Physics Experiments on the Molten-Salt Reactor Experiment.* ORNL-4233, Oak Ridge National Laboratory, 1968. Section 3.6, Table 2, Figures 22 to 24."}
---
## Choosing

| Case | Class |
| --- | --- |
| Fuel that stays in place | `PointKinetics_L1_powerBased`: the model balances precursors, decay heat and fission products itself |
| Fuel that flows | `PointKinetics_L1_atomBased_external`: the fluid volumes balance precursors, fission products and tritium |
| Fuel that stays in place, start from a changing power before time 0 | `use_history = true`, which calls the function `Initial_powerBased_powerHistory` |

The other classes are data. Choose them as `Data` and `Data_DH`:

| Record | Content |
| --- | --- |
| `precursorGroups_6_TRACEdefault` | Default. Six groups, fraction of delayed neutrons 0.006488, shortest-lived group first |
| `precursorGroups_6_FLiBeFueledSalt` | Six groups of U-235, 0.0065, longest-lived group first. Nothing in it depends on the salt. |
| `precursorGroups_1_userDefined` | One group with your values |
| `decayHeat_0` | Default. No decay heat |
| `decayHeat_11_TRACEdefault` | Eleven groups, together 7.0 % of the fission power after long operation |

## Equations

### Power and delayed neutrons

The fission power $Q$ follows the reactivity $\rho$. Precursors are fission products that give off a delayed neutron when they decay. They are sorted into groups $j$ with the fraction $\beta_j$ and the decay constant $\lambda_j$:

$$\frac{d Q}{d t} = \frac{\rho - \beta}{\Lambda}\, Q + \sum_j \lambda_j C_j + \frac{Q_{ext}}{\Lambda}$$

$$\frac{d C_j}{d t} = \frac{\beta_j}{\Lambda}\, Q - \lambda_j C_j$$

$\beta$ (`Beta`) is the effective fraction of all delayed neutrons and $\Lambda$ (`Lambda_start`) the prompt neutron generation time. $C_j$ (`Cs`) is the amount of precursors, in watts. A source of $S$ neutrons per second enters as $Q_{ext} = S\, w_f/\bar\nu$ (`Q_external`), with the energy $w_f$ and the number of neutrons $\bar\nu$ of one fission.

### Reactivity

$$\rho = \rho_{input} + \sum_k \alpha_k (x_k - x_{k,ref}) + \sum_i (\rho_i - \rho_{i,start}) + \sum_m \rho_m$$

The terms are the input `rho_input`, linear feedbacks (`alphas_feedback`, `vals_feedback`, `vals_feedback_reference`), the fission products $i$ with their change from the value at `mCs_start`, and other absorbers $m$, such as boron in the coolant, with their full value.

### Decay heat

$$\frac{d E_n}{d t} = f_n Q - \lambda_n E_n, \qquad Q_{total} = Q + \sum_n \lambda_n E_n$$

$f_n$ is the share of the group $n$, given as a fraction of the fission power.

### Fuel that flows

$N_{ij}$ (`mCs`) are the atoms of the precursor group $j$ in the volume $i$ of the core, and $s_i$ (`SF_Q_fission`) is the share of this volume in the power:

$$\frac{d Q}{d t} = \frac{\rho - \beta}{\Lambda}\, Q + \frac{w_f}{\Lambda \bar\nu} \Big( \sum_{i,j} \lambda_j N_{ij} + S \Big)$$

$$G_{ij} = \beta_j \frac{\bar\nu}{w_f}\, s_i Q - \lambda_j N_{ij}$$

The source $G_{ij}$ (`mC_gens`) goes to the fluid volumes, which add what the flow brings and takes away.

## Assumptions and limits

- **One point.** A rod that moves changes the power of the whole core by the same factor. The local peak beside it is not calculated.
- **Constant coefficients.** `Beta`, `Lambda` and the feedback coefficients do not change with burnup or temperature unless you change them through the inputs (`dBeta`, `dLambda`, `alphas_feedback`).
- **Same worth everywhere.** With flowing fuel, a delayed neutron counts the same in every volume that you give to the model.
- **Shares.** The shares `alphas` of the groups, `SF_Q_fission`, and the shares of fissile isotopes and fission types must each add up to 1. Only for `alphas` there is no warning at the start.
- **Decay heat data.** `decayHeat_11_TRACEdefault` has no groups for U-239 and Np-239, which add heat in fuel with U-238.

## Use

### Size of a step

{{figure reactivity-step | Power after a step of reactivity from a steady state without feedback, with the default data `precursorGroups_6_TRACEdefault`. 1 pcm is a reactivity of 0.00001. The figure uses the exact solution of the equations.}}

For a step well below `Beta`, the power first rises within milliseconds by about the factor $\beta/(\beta - \rho)$, the dashed line. After that the delayed neutrons set the pace. Close to `Beta` and above it this estimate fails, and the generation time decides: use the right `Lambda_start` and an output interval that shows the rise.

### Settings for the reactivity

- `rho_input` is a plain fraction. 100 pcm is 0.001, and one dollar is the value of `Beta`.
- A feedback with a negative coefficient lowers the reactivity when its value rises. The default reference value is 1, so set `vals_feedback_reference` for every feedback. For a steady start it is the value at the start power.
- An absorber in `mCs_add` counts in full from the start. Give a `rho_input` that offsets it.
- Fission products need `V`, the volume of the fuel, and `SigmaF_start`, the macroscopic fission cross-section in it. Both have defaults that belong to no reactor. See [fission products](Reactivity/FissionProducts.html).

### Start

The history and the start values of long operation belong to `PointKinetics_L1_powerBased`. With flowing fuel, the fluid volumes set the precursors and products at the start, and `Q_fission_start` is `Q_nominal` by default.

- Set `energyDynamics = FixedInitial`. The run then begins at `Q_fission_start` with the precursors, the decay heat and the fission products of long operation at this power. It is steady if `rho` is 0 and no source is present. With `precursorGroups_6_TRACEdefault` and no feedback a slow fall remains, by the factor e in 150 days, because its shares add up to 0.999999.
- Do not use `SteadyStateInitial` without a neutron source or a feedback that depends on the power. Nothing else sets the level of the power, and it can start at zero, with a warning.
- **After a change of power:** set `use_history = true` and list time in s and fission power in W in `history`. If the power contains the decay heat, set `includeDH = true`. Let the history begin long before the event, because it starts without precursors and decay heat. Set `Q_fission_start` to its last fission power. Give steps as two rows with the same time. Times that fall stop the run with a message. The history does not set the fission products: give their atoms in `mCs_start`.
- **Slow transients:** `energyDynamics = SteadyState` with `traceDynamics = FixedInitial` replaces the fast jump by its end value. Set `decayheatDynamics` too, because both follow `energyDynamics` by default.

### Heat

- `Q_nominal` contains the decay heat: in `PointKinetics_L1_powerBased` the fission power starts by default at `Q_nominal/(1 + sum(efs))`. Heat the fuel with `Q_total`. With `specifyPower = true`, `Q_fission_input` is the fission power alone, and its default is all of `Q_nominal`.
- With decay heat groups, `w_f_start` must be the energy of a fission without the decay heat. With the usual 200 MeV and the eleven groups, enter 200/1.07 = 187 MeV. Otherwise the calculated neutron flux is about 7 % too low.
- Decay energies in the fission product data are not added to `Q_total`.

### Connection to the salt

- Add `mC_gens`, `fissionProducts.mC_gens` and `fissionProducts.mC_gens_TR` to the volumes of the core. They already contain the decay. Volumes outside the core need the decay from you.
- Give `mCs`, `mCs_FP`, `mCs_TR` and `Vs` for all parallel channels together.
- Take `Beta` without the loss by the flow; the balances of the volumes add this loss. The steady reactivity is then above zero, because some delayed neutrons are born outside the core. Fission products count in full here, not with their change.
- `Qs` contains the fission power and the part of the decay heat that stays in place. Add `fissionProducts.Qs_far`, the gamma rays, where they are absorbed. Leave this decay heat out of `w_f_start`.
- The library has a worked circuit, `TRANSFORM.Nuclear.ReactorKinetics.Examples.PointKinetics_Drift_Test_flat`. It also shows how the medium gets the names of its substances in a way that works in OpenModelica.

## Example

A control rod adds 100 pcm to a reactor of 100 MW at 10 s. The fuel becomes hotter, and its negative temperature coefficient ends the rise. Copy the model into a new file and run it.

{{code point-kinetics.mo}}

The power jumps to 118.7 MW within half a second and settles at 112.5 MW, with the fuel at 940 K. By hand: the feedback makes up for the rod at a fuel temperature 0.001/0.000025 = 40 K higher, and 360 K instead of 320 K between fuel and coolant carry 12.5 % more power.

## Implementation

- **Stiffness.** The prompt neutrons react within `Lambda/(Beta - rho)`, about 1.5 ms with the default values, the precursors within seconds to minutes. Use a stiff solver, such as DASSL.
- **Power history.** Between two points of the history the fission power is linear, also with `includeDH = true`, and the function uses the exact solution for it.
