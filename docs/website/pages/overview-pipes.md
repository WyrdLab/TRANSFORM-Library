---
title: Choosing a pipe, a boundary or a sensor
class: TRANSFORM.Fluid.Pipes
kind: package
group: Pipes and boundaries
summary: This group holds the pipes, the boundaries that end a fluid system, sensors, connectors and the settings for a whole model. You complete a pipe with a medium, a shape, a pressure drop model and a heat transfer model.
---
## Choosing

**Start with `GenericPipe_MultiTransferSurface`** between a mass flow source at `port_a` and a pressure boundary at `port_b`. Every model needs one [`SystemTF`](../Fluid/SystemTF.html).

| Case | Take | Reason |
| --- | --- | --- |
| Pipe or channel, also heated or boiling | [`GenericPipe_MultiTransferSurface`](../Fluid/Pipes/GenericPipe_MultiTransferSurface.html) | You choose shape and heat transfer |
| Wall that stores heat, heaters outside | [`GenericPipe_withWall`](../Fluid/Pipes/GenericPipe_withWall.html) | Heaters need `use_HeatTransferOuter = true` |
| Insulated pipe that loses heat | [`GenericPipe_withWallAndInsulation`](../Fluid/Pipes/GenericPipe_withWall.html) | Contains wall and insulation |
| Steam generator tube, both fluids | [`GenericDistributed_HX`](../HeatExchangers/GenericDistributed_HX.html) | Contains tube, wall and shell |
| The same tube, outside given | [`GenericPipe_withWall`](../Fluid/Pipes/GenericPipe_withWall.html) | Calculates only the fluid inside |
| Only the time of arrival matters | [`TransportDelayPipe`](../Fluid/Pipes/TransportDelayPipe.html) | A change keeps its shape |
| Tritium that enters the wall | [`GenericPipe_wWall_wTraceMass`](../Fluid/Pipes/GenericPipe_withWall.html) | Heat and diffusion in the wall |
| Pressure known at an end | [`Boundary_pT`](../Fluid/BoundaryConditions/Boundary_pT.html) | `Boundary_ph` for wet steam |
| Flow known at an end | [`MassFlowSource_T`](../Fluid/BoundaryConditions/MassFlowSource_T.html) | A negative flow makes it a sink |
| Value in a line | [`TemperatureTwoPort`](../Fluid/Sensors/TemperatureTwoPort.html) | Reads the fluid before it mixes |

### What a pipe is made of

{{figure overview-pipe | The parts of a pipe with four volumes.}}

| Part | Usual choice |
| --- | --- |
| `Medium` | `Modelica.Media.Water.StandardWater`, or one of the [fluids](overview-materials.html) |
| `Geometry` | [`StraightPipe`](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/StraightPipe.html) with `dimension`, `length` and `nV` |
| `FlowModel` | The default; for boiling [`TwoPhase_Developed_2Region_NumStable`](../Fluid/ClosureRelations/PressureLoss/Models/DistributedPipe_1D/TwoPhase_Developed_2Region_NumStable.html), with `use_I_flows = true`, because the fluid speeds up |
| `HeatTransfer`, with `use_HeatTransfer = true` | [`Nus_SinglePhase_2Region`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Nus_SinglePhase_2Region.html); for boiling [`Alphas_TwoPhase_4Region`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas_TwoPhase_4Region.html) with your `x_CHF`, the quality at dryout |

The default of `HeatTransfer` has no resistance between wall and fluid. With `use_I_flows` set `momentumDynamics = FixedInitial` in the pipe, or the run can stop at the start, and `m_flow_a_start`, the flow it starts with, 0 by default. With a slip ratio other than 1 in the flow model set `use_slipMass = true`. For more cases see the [closure models](overview-closures.html).

### Which port to which

`port_a` fits a flow source, a valve or a pump. `port_b` fits a pressure boundary, a volume, a tank or the next pipe. For another order change `exposeState_a` and `exposeState_b`; see [connectors](../Fluid/Interfaces/FluidPort_Flow.html).

### Not in this group

[Bends, tees and valves](overview-fittings.html), [tanks and vessels](overview-volumes.html), [pumps and turbines](overview-machines.html). Equal parts in parallel: `nParallel` of the pipe, or the [link](../Fluid/Pipes/parallelFlow.html) for a part that does not have it.
