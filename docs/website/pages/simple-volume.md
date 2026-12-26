---
title: Mixed fluid volume
class: TRANSFORM.Fluid.Volumes.SimpleVolume
kind: component
summary: This model stores mass and energy of a fluid in one volume with one pressure and one temperature. Use it for a full vessel, a gas space, a header or a mixing point. It can also take up heat, species of a mixture and trace substances.
limit: Everything that enters is mixed at once with the whole content. Layers, and a change that travels through a long vessel, are not calculated.
scope:
  code: Mixing, heating, filling, compression, static head, trace substances
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The volume is not divided, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare. The figure under Assumptions and limits shows how much a division into more volumes would change.
  validation: No measurement has been compared yet. The balances hold for any fluid. What a measurement would test is the assumption of complete mixing, and that depends on your vessel.
checks:
- kind: code
  what: "Temperature of a full volume flushed with warmer water, after 0, 50 and 100 s"
  reference: Exponential of a mixed volume, by hand
  test: TRANSFORMTest.Fluid.Volumes.Annulus_Volume
  vars: ["unitTests.x[2]"]
  page: lumped-volume-annulus
- kind: code
  what: "Temperature of water, heated with 50 kW, while more flows in than out"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Volumes_SteadyEnergy
  vars: ["unitTests.x[1]"]
  page: volume-energy-balance
- kind: code
  what: "Pressure of the same water, which rises from 10 to 265 bar"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Volumes_SteadyEnergy
  vars: ["unitTests.x[2]"]
  page: volume-energy-balance
- kind: code
  what: "Temperature and pressure of air in `MixingVolume` that fills and then empties"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Volumes_SteadyEnergy
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: volume-energy-balance
- kind: code
  what: "Temperature and pressure of air at 20 bar that a rising liquid compresses"
  reference: Change of state at constant entropy
  test: TRANSFORMTest.Fluid.Volumes.GasVolume_Compression
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: volume-energy-balance
- kind: code
  what: "Pressure and enthalpy of wet steam in a `MixingVolume` that grows from 2 to 3 m³ and shrinks to 1 m³"
  reference: Change of state at constant entropy, steam properties of another code
  test: TRANSFORMTest.Fluid.Volumes.GasVolume_Compression
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: volume-energy-balance
- kind: code
  what: "Start temperature of air and water that start from a given enthalpy"
  reference: By hand, and steam properties of another code
  test: TRANSFORMTest.Fluid.Volumes.Volume_EnthalpyStart
  vars: ["unitTests.x[1]", "unitTests.x[3]"]
  page: volume-energy-balance
- kind: code
  what: "Pressure difference over the height of all three models, 2 m high, while gravity doubles"
  reference: "$\\rho g \\Delta z$ by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_FittingsAndVolumes
  vars: ["unitTests.x[2]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Concentration of a trace substance after a step at the inlet, `SimpleVolume` and `MixingVolume`"
  reference: Exponential of a mixed volume, by hand
  test: TRANSFORMTest.Fluid.TraceSubstances.Trace_Step
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  scale: 100
  unit: "% of the inlet value"
  page: trace-substances
not_covered: |
  - How well a real vessel mixes.
  - `heatPort` and `traceMassPort` as a boundary of the volume. The checks give the heat with `Q_gen`.
  - The balances of `SimpleVolume_1Port` with flow. Only its pressure at the port is checked.
---
## Choosing

| Case | Class |
| --- | --- |
| One inlet and one outlet | `SimpleVolume` |
| One connection, such as a closed branch or a gas space | `SimpleVolume_1Port` |
| Several streams that meet or part | `MixingVolume` |

A vessel with a liquid level needs another model: a [tank](ExpansionTank.html) for a liquid under a gas, a [boiler drum](BoilerDrum.html) or a [pressurizer](Pressurizer.html) for water under steam.

## Equations

The volume $V$ holds the mass $m$ with the density $\rho$ and the specific internal energy $u$. $\dot m_i$ is the mass flow rate into the volume at port $i$.

$$m = \rho V, \qquad \frac{d m}{d t} = \sum \dot m_i$$

$$\frac{d (m u)}{d t} = \sum \dot m_i h_i + Q - p \frac{d V}{d t}$$

$h_i$ is the specific enthalpy of what flows in. What flows out has the enthalpy of the volume. $Q$ is the heat at `heatPort` plus `Q_gen`. The last term is the work of a volume that changes in time. For a medium with `singleState = true`, whose internal energy does not follow the pressure, $\rho (h - u)$ of the fluid in the volume takes the place of $p$: a liquid that enters at the temperature of the volume does not change it. Species and trace substances have a balance of the same form as the mass.

The pressure $p$ is that at half height. The ports differ from it by the weight of half the fluid column, with $\Delta z$ = `dheight` of the geometry:

$$p_a = p + \tfrac{1}{2} \rho g \Delta z, \qquad p_b = p - \tfrac{1}{2} \rho g \Delta z$$

## Assumptions and limits

{{figure mixing-volumes | A jump of the inlet temperature, seen at the outlet, for a constant flow of a liquid without heat loss. All volumes together hold the same mass.}}

- **Complete mixing.** The outlet reacts at once to a change at the inlet. For a long vessel or a tank with layers, use several volumes in a row, a [pipe](../Pipes/GenericPipe_MultiTransferSurface.html), or a [thermocline tank](Thermocline.html).
- **Boiling** is allowed with a two-phase medium. Liquid and vapor then share one temperature, and the outlet carries the mixture of both, not the liquid or the vapor alone.
- **No flow resistance and no kinetic energy.** Add an inlet or outlet loss as its own component.
- **No wall.** Connect a wall model to `heatPort` if the heat capacity of the vessel matters.
- **A liquid of constant density in a closed volume** has no way to give when more flows in than out. One port must then lead to a component that sets the pressure.

## Use

- **Size:** always set `V` in `Geometry`, or choose a shape there and set its sizes, such as `crossArea` and `length` of `Cylinder`. Without them the volume is zero: the model then stores nothing, and a warning says so.
- **Height:** `dheight` is the height of `port_b` above `port_a`. In `SimpleVolume_1Port` the port is half of `dheight` below the middle; a negative value puts it at the top.
- **Connections:** a port gives the pressure of the volume. Connect it to a component that gives a flow, such as a valve, a pump, or the end of a pipe with `exposeState` off. If two volumes are joined without a resistance, the pressures at the joined ports are equal, and the start pressures cannot both hold. A pressure boundary connected directly sets the pressure at that port.
- **`MixingVolume`:** each connection takes one element of `port_a` or `port_b`. A graphical editor sets `nPorts_a` and `nPorts_b` when you connect; in text, set them yourself.
- **Heat and trace substances:** set `use_HeatPort` or `use_TraceMassPort`. `Q_gen` and `mC_gen` add a source without a port. `traceMassPort` counts in mol: set the molar masses `MMs`, which are 1 by default.

### Start

| `energyDynamics` | Start |
| --- | --- |
| `DynamicFreeInitial` (default) | `p_start` and `T_start` are guesses. A connected component may change them. |
| `FixedInitial` | Exactly `p_start` and `T_start`; only `T_start` for a liquid of constant density. Fails if a connected component also fixes the pressure: then choose `massDynamics = DynamicFreeInitial`. |
| `SteadyStateInitial` | Pressure and temperature (or enthalpy) of the volume do not change at the start. |

- To start from an enthalpy, for example from boiling water, set `use_T_start = false` and `h_start`.
- With `energyDynamics = SteadyState` and another `massDynamics` the volume still stores energy, because its mass can change. Only if both are `SteadyState` does it store nothing. `massDynamics = SteadyState` alone stops the run with a message, except for a liquid of constant density.

## Example

A closed vessel of 2 m³ holds air at 1 bar and 20 °C. A compressor adds 0.02 kg/s of air at 20 °C. No heat is lost. Copy the model into a new file and run it.

{{code simple-volume.mo}}

After 100 s the vessel holds 4.38 kg of air at 2.18 bar and 346.7 K. The air is 53 K warmer than the air that enters, because the compressor also does the work of pushing it in.

## Implementation

- **Trace substances** are solved as a concentration with the nominal value `C_nominal` of the medium, but at most 1. Set `C_nominal` to the size you expect, or small concentrations are lost in the tolerance of the solver.
