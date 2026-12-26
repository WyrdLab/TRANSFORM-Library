---
title: Heat and trace substances that form in the fluid
class: TRANSFORM.Fluid.ClosureRelations.InternalVolumeHeatGeneration.Models.DistributedVolume_1D.GenericHeatGeneration
kind: component
summary: These models add heat or trace substances to the fluid inside a pipe, in each of its volumes. They are used for fission heat in liquid fuel, for an evenly heated tube, and for substances that form or decay on their way.
limit: The two models with `Generic` in their name take the value of one volume, not of the pipe. The total then grows with the number of volumes.
scope:
  code: Four pipes in parallel, boiling tube, exact loss of neutrons
  validation: Flow in two oil loops, reactor after the stop of its fuel pump
not_applicable:
  calculation: A model gives one value for each volume. The error from dividing a pipe into volumes is shown on the page of the pipe.
checks:
- kind: code
  what: "Rise of the enthalpy along four parallel pipes, heat given per unit volume: difference from the exact value"
  reference: Heat balance of one pipe, by hand
  test: TRANSFORMTest.Fluid.Pipes.nParallel_SourcesAndWalls
  vars: ["unitTests.x[1]"]
  scale: 100
  unit: "%"
  page: parallel-components
- kind: code
  what: "The same for a trace substance given per unit volume"
  reference: Balance of the substance in one pipe, by hand
  test: TRANSFORMTest.Fluid.Pipes.nParallel_SourcesAndWalls
  vars: ["unitTests.x[2]"]
  scale: 100
  unit: "%"
  page: parallel-components
- kind: code
  what: "Steam share along six tubes with the heat given for each volume, 3 to 15 MPa; difference of the shares"
  reference: Heat balance, by hand
  test: TRANSFORMTest.Experiments.SubcooledBoiling_SteamShare
  vars: ["p30.alpha", "p44.alpha", "p68.alpha", "p147.alpha", "q044.alpha", "q170.alpha"]
  scale: 100
  unit: "%"
  page: experiments/subcooled-boiling
- kind: code
  level: system
  what: "Reactivity lost with delayed neutrons that drift out of a core with liquid fuel; their precursors form and decay as trace substances"
  reference: Exact calculation for flow without mixing
  test: TRANSFORMTest.Experiments.MoltenSalt_PumpStartStop
  vars: ["channels.loss", "vessel.loss"]
  page: experiments/molten-salt-pump
- kind: validation
  level: system
  what: "The same reactor: share of the loss that is left 5 to 70 s after the fuel pump stops; difference of the shares"
  reference: Measurement in the Molten Salt Reactor Experiment
  test: TRANSFORMTest.Experiments.MoltenSalt_PumpStartStop
  vars: ["share_channels"]
  scale: 100
  unit: "%"
  page: experiments/molten-salt-pump
- kind: validation
  level: system
  what: "Flow in the upper of two oil loops driven by heat alone; heater and losses are given for each volume"
  reference: Measurement at the CIET facility
  test: TRANSFORMTest.Experiments.CoupledLoops_NaturalCirculation
  vars: ["m_flow_upper"]
  page: experiments/coupled-loops
- kind: validation
  level: system
  what: "The same: flow in the lower loop"
  reference: Measurement at the CIET facility
  test: TRANSFORMTest.Experiments.CoupledLoops_NaturalCirculation
  vars: ["m_flow_lower"]
  page: experiments/coupled-loops
not_covered: |
  - `q_ppps` and `mC_ppps`, values per unit volume that differ from volume to volume.
  - Steam in water that is on average too cold to boil. The model has none, while the measured tubes hold up to 36 %.
---
## Choosing

| You know | Heat | Trace substance |
| --- | --- | --- |
| The amount in each volume | `GenericHeatGeneration` | `GenericTraceGeneration` |
| The amount per m³ of fluid | `VolumetricHeatGeneration` | `VolumetricTraceGeneration` |

The heat models are choices for `InternalHeatGen` of a [pipe](../../../../Pipes/GenericPipe_MultiTransferSurface.html), the others for `InternalTraceGen`. A single volume such as `SimpleVolume` has the inputs `Q_gen` and `mC_gen` for the same purpose.

## Equations

$\dot Q_i$ is the heat that forms in volume $i$, $\dot n_{i,j}$ the amount of trace substance $j$ per second, and $V_i$ the volume of the fluid, all for the parallel pipes together:

- Generic: $\dot Q_i$ = `Q_gens[i]` and $\dot n_{i,j}$ = `mC_gens[i,j]`
- Volumetric: $\dot Q_i = q'''_i\, V_i$ with `q_ppps[i]`, and $\dot n_{i,j} = \dot n'''_{i,j}\, V_i$ with `mC_ppps[i,j]`

Each input is an array with one entry for each volume. Its default repeats a single value: `Q_gen`, `q_ppp`, `mC_gen` or `mC_ppp`, zero unless set.

## Assumptions and limits

- **The heat goes into the fluid at once** and evenly over a volume. Nothing passes through the wall.
- **Heat and substances are not linked.** Decay does not heat the fluid by itself; give the heat too.
- **Negative values take away.** For heat use `GenericHeatGeneration`; `VolumetricHeatGeneration` is declared for positive values only. A fixed negative rate goes on when nothing is left, and the concentration becomes negative. Make the rate depend on the amount, as in the example.
- **Unit of a substance:** the one in which the concentration counts, per second. For atoms per kg of fluid give atoms per second.

## Use

- **A total for the pipe:** divide it by the number of volumes, `Q_gen = Q_total/nV`. This is even heating if all volumes have the same size.
- **A profile along the pipe:** give the array. The generic models take the amount in each volume, the volumetric ones the mean over it.
- **Parallel pipes:** `Q_gen` and `mC_gen` hold for all `nParallel` pipes together. Values per m³ need no change.
- **Decay:** add `-lambda*pipe.mCs[i,j]*nParallel` to `mC_gens[i,j]`. `mCs` is the amount in volume $i$ of one pipe, and `lambda` the decay constant.
- **A daughter** gets the decays of its parent with a plus sign in its own column.
- **An electric heater outside the tube** gives the same fluid temperature as heat in the fluid, once the wall is warm and if it loses nothing. For the wall itself, use the heat ports and a heat transfer model.

## Example

Water passes 50 parallel channels at 1 kg/s each. It is heated with 100 MW per m³. In each volume 10¹² atoms of nitrogen-16 per second form, for all channels together, and decay with a half-life of 7.13 s.

{{code internal-generation.mo}}

The water leaves at 308.2 K, 15.0 K warmer. It holds 1.93·10¹¹ atoms per kg; without decay it would be 2·10¹¹.
