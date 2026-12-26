---
title: Choosing shape, pressure drop and heat transfer of a pipe or volume
class: TRANSFORM.Fluid.ClosureRelations
kind: package
group: Closure models of pipes and volumes
summary: A closure model is a part that you choose inside a pipe, a volume or a heat exchanger. It gives the shape, the pressure drop, the heat transfer or a source in the fluid. This page says which parts go together.
---
## Choosing

**Start with the defaults for a liquid or a gas** and change one thing: set `use_HeatTransfer = true` and `HeatTransfer` to `Nus_SinglePhase_2Region`. The default, `Ideal`, has no resistance between wall and fluid.

| Flow in a pipe | `Geometry` | `FlowModel` | `HeatTransfer` |
| --- | --- | --- | --- |
| Liquid or gas in round tubes | [`StraightPipe`](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/StraightPipe.html) | [Default](../Fluid/ClosureRelations/PressureLoss/Models/DistributedPipe_1D/SinglePhase_Developed_2Region_NumStable.html) | [`Nus_SinglePhase_2Region`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Nus_SinglePhase_2Region.html) |
| Boiling in tubes | [`StraightPipe`](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/StraightPipe.html) | [`TwoPhase_Developed_2Region_NumStable`](../Fluid/ClosureRelations/PressureLoss/Models/DistributedPipe_1D/TwoPhase_Developed_2Region_NumStable.html) | [`Alphas_TwoPhase_4Region`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas_TwoPhase_4Region.html) |
| The same, flow slow or at rest | The same | The same | [`Alphas_TwoPhase_5Region`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas_TwoPhase_4Region.html) |
| Between two round walls | [`StraightAnnulus`](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/StraightPipe.html) | Default | `Nus_SinglePhase_2Region`; `surfaceArea` of the heated wall only |
| Along rods, or another section | `StraightPipe` with `crossArea` and `perimeter` | Default; `Ks_ab` for the grids | `Nus_SinglePhase_2Region`, not for slow steam |
| Liquid metal | By the channel | Default | `Nus_SinglePhase_2Region` with a [formula for liquid metals](../HeatAndMassTransfer/ClosureRelations/HeatTransfer/Functions/SinglePhase/ExternalFlow/LiquidMetal/Nu_Borishanskii.html) |
| Gas across a bank of tubes | `StraightDuct`, with the outside of the tubes as `surfaceArea` | Default; `Ks_ab` for the bank | [`FlowAcrossTubeBundles_Grimison`](../HeatAndMassTransfer/ClosureRelations/HeatTransfer/Functions/SinglePhase/ExternalFlow/Nu_Grimison_FlowAcrossTubeBanks.html) |
| Packed bed, loss known over the Reynolds number | By the channel | [`SinglePhase_ReynoldsRelation_NumStable`](../Fluid/ClosureRelations/PressureLoss/Models/DistributedPipe_1D/SinglePhase_Developed_2Region_NumStable.html), coefficients of one segment | [`Nus`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas.html) or `Alphas` |
| Shell with baffles, in a heat exchanger | [`ShellAndTubeHX`](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/HeatExchanger/StraightPipeHX.html) | [`BaffledShell_BellDelaware`](../Fluid/ClosureRelations/PressureLoss/Models/DistributedPipe_1D/BaffledShell_BellDelaware.html) | [`BaffledShell_BellDelaware`](../HeatAndMassTransfer/ClosureRelations/HeatTransfer/Functions/SinglePhase/ExternalFlow/Nu_BellDelaware_BaffledShell.html) |

The default Nusselt numbers are for heated round tubes; for another section or for cooling give your own. For boiling set `x_CHF`, the quality at dryout.

### Other parts of a pipe

By default the first three are off, and vapor is as fast as liquid. Heat made in the fluid: [`InternalHeatGen`](../Fluid/ClosureRelations/InternalVolumeHeatGeneration/Models/DistributedVolume_1D/GenericHeatGeneration.html). Conduction along a liquid metal at rest: [`FluidConduction`](../Fluid/ClosureRelations/FluidConduction/Models/DistributedVolume_1D/Conduction.html). Tritium between wall and fluid: [`TraceMassTransfer`](../Fluid/ClosureRelations/MassTransfer/Models/DistributedPipe_TraceMass_1D_MultiTransferSurface/Shs_SinglePhase_2Region.html). Faster vapor: [void fraction](../Fluid/ClosureRelations/VoidFraction/Homogeneous_wSlipVelocity.html) in the two-phase flow model.

### Which shape goes into which component

| Component | Shapes |
| --- | --- |
| Pipe; pipe with walls | [Pipe, annulus, duct](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/StraightPipe.html); [round wall, any flow section](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/Pipe_Wall/StraightPipe.html) |
| `SimpleVolume`, `MixingVolume` | [Shapes of a mixed volume](../Fluid/ClosureRelations/Geometry/Models/LumpedVolume/Cylinder.html) |
| `BoilerDrum`, `Deaerator`, `Condenser` | [Vessel with a level](../Fluid/ClosureRelations/Geometry/Models/TwoVolume_withLevel/Cylinder.html) |
| Heat exchanger divided along its length | [Both sides and the wall](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/HeatExchanger/StraightPipeHX.html) |

A pipe takes heat transfer models from `DistributedPipe_1D_MultiTransferSurface`. Those of `DistributedPipe_1D` are for the older `GenericPipe`.

### Not in this group

[Fuel rods with their coolant](../Nuclear/CoreSubchannels/Regions_3.html), [formulas without a pipe](overview-correlations.html), [losses of single fittings](overview-fittings.html), and the closure models of the [pressurizer](../Fluid/Volumes/Pressurizer.html), which are on its own page.
