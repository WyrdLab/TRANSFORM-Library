---
title: Choosing a heat exchanger
class: TRANSFORM.HeatExchangers
kind: package
group: Heat exchangers
summary: These models pass heat between two fluids. They differ in what you have to know, the geometry or only a conductance, and in whether they store heat.
---
## Choosing

**Start with `EffectivenessNTU_HX`** if you know the conductance and only the steady heat balance matters. If you know the geometry, start with `GenericDistributed_HX`.

| You know | You want | Take | Reason |
| --- | --- | --- | --- |
| Geometry | Temperatures in time, wall included | [`GenericDistributed_HX`](../HeatExchangers/GenericDistributed_HX.html) | Both fluids and the wall in volumes |
| Geometry, fouling as a resistance | The same, thin wall | [`GenericDistributed_HX_Rwall`](../HeatExchangers/GenericDistributed_HX.html) | The wall stores no heat |
| Geometry, tritium defined in both fluids | What passes through the wall | [`GenericDistributed_HX_withMass`](../HeatExchangers/GenericDistributed_HX.html) | Diffusion in the wall, off by default |
| Conductance, volume of the fluids | Temperatures in time | [`Simple_HX`](../HeatExchangers/Simple_HX.html) | Stored heat without a geometry |
| Conductance | Steady heat flow | [`EffectivenessNTU_HX`](../HeatExchangers/EffectivenessNTU_HX.html) | Also cross flow and several passes |
| Heat flow | Conductance | [`LMTD_HX_UA`](../HeatExchangers/LMTD_HX_UA.html) | From the four end temperatures |
| Heat flow, both coefficients | Area | [`LMTD_HX_A`](../HeatExchangers/LMTD_HX_UA.html) | The same method |
| Four temperatures, one flow, `U` | Area and the other flow | [`Sizing_EffectivenessNTU`](../HeatExchangers/EffectivenessNTU_HX.html) | Choose `Option2`, with the known flow as stream 2, and the flow arrangement |

If a fluid boils or condenses in a part of the exchanger, take `GenericDistributed_HX`. If it does so everywhere, `EffectivenessNTU_HX` works too, with a large heat capacity for that fluid.

### What fits together

| `GenericDistributed_HX` | Tube side | Shell side |
| --- | --- | --- |
| Water to water, shell with baffles | [`Nus_SinglePhase_2Region`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Nus_SinglePhase_2Region.html) | [`BaffledShell_BellDelaware`](../HeatAndMassTransfer/ClosureRelations/HeatTransfer/Functions/SinglePhase/ExternalFlow/Nu_BellDelaware_BaffledShell.html) for heat, and [the same name](../Fluid/ClosureRelations/PressureLoss/Models/DistributedPipe_1D/BaffledShell_BellDelaware.html) for pressure |
| Steam generator, boiling in the tubes | [`Alphas_TwoPhase_4Region`](../Fluid/ClosureRelations/HeatTransfer/Models/DistributedPipe_1D_MultiTransferSurface/Alphas_TwoPhase_4Region.html) with [`TwoPhase_Developed_2Region_NumStable`](../Fluid/ClosureRelations/PressureLoss/Models/DistributedPipe_1D/TwoPhase_Developed_2Region_NumStable.html) | `Nus_SinglePhase_2Region` |

- **Always choose** both media, `Material_tubeWall` and both heat transfer models. The default of these models has no resistance, and the heat flow comes out too high.
- **Boiling in the tubes:** the fluid speeds up. As in a [pipe](overview-pipes.html), set `use_I_flows = true` in the flow model, `m_flow_a_start_tube`, and `momentumDynamics` of the tube side, its second value, to `FixedInitial`.
- **Shape:** [`ShellAndTubeHX`](../Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/HeatExchanger/StraightPipeHX.html), `ConcentricTubeHX`, `CompactPlateHX` or `PrintedCircuitHX`. The default `nR = 1` is for thin walls; give a thick wall more nodes. The two Bell-Delaware models also need the same `BaffledShell` record.
- **Ports:** `port_a` gives a pressure and `port_b` a flow on both sides, as in a [pipe](../Fluid/Pipes/GenericPipe_MultiTransferSurface.html).
- **Heat loss of the shell:** [`WallAndInsulationHX`](../HeatExchangers/Components/WallAndInsulationHX.html) at `heatPorts_addShell[:,1]`, with `nSurfaces_shell = 2` and an area for the second surface.

### Not in this group

Condensers and feedwater vessels with a level are [volumes](overview-volumes.html). For one fluid beside a wall take a [pipe with walls](../Fluid/Pipes/GenericPipe_withWall.html).
