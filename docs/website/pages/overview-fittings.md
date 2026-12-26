---
title: Choosing a fitting, a valve or a pressure loss
class: TRANSFORM.Fluid.FittingsAndResistances
kind: package
group: Friction and loss functions, fittings
summary: This group holds components that cause a pressure loss, valves, junctions, and the functions behind them. Most hold no fluid. Two components remove trace substances from a stream.
---
## Choosing

**Start with `NominalLoss`** if you know one pressure drop and its flow, and with `ValveIncompressible` for a valve in liquid.

| Case | Take | Reason |
| --- | --- | --- |
| Part with one known operating point | [`NominalLoss`](../Fluid/FittingsAndResistances/SpecifiedResistance.html) | Needs drop, flow and density of that point |
| Resistance for a test, or laminar flow | [`SpecifiedResistance`](../Fluid/FittingsAndResistances/SpecifiedResistance.html) | Loss in proportion to the flow |
| Bend, sharp joint | [`Elbow`](../Fluid/FittingsAndResistances/Elbow.html), `MiterBend` | Loss from angle and radius |
| Change of the pipe diameter | [`SharpEdgedAdaptor`](../Fluid/FittingsAndResistances/SharpEdgedAdaptor.html), `SmoothAdaptor` | Only the loss, not the change of velocity |
| Pipe that starts or ends at a vessel | [`Entrance`](../Fluid/FittingsAndResistances/Entrance.html), `Exit` | You give the loss coefficient |
| Orifice, perforated plate, spacer grid | [`Orifice`](../Fluid/FittingsAndResistances/Orifice.html), `PerforatedPlate`, [`SpacerGrid`](../Fluid/FittingsAndResistances/SpacerGrid.html) | Loss from the open or blocked area |
| Three pipes that meet | [`TeeJunctionVolume`](../Fluid/FittingsAndResistances/TeeJunctionVolumeLoss.html) | `TeeJunctionVolumeLoss` if the losses set the split and `port_1` always has the whole flow |
| Valve in liquid | [`ValveIncompressible`](../Fluid/Valves/ValveIncompressible.html) | `ValveVaporizing` if the liquid may boil |
| Valve in steam or gas | [`ValveCompressible`](../Fluid/Valves/ValveIncompressible.html) | Knows choking |
| Valve with one known point, no curve | [`ValveLinear`](../Fluid/Valves/ValveLinear.html) | Flow in proportion to the drop |
| No reverse flow | [`CheckValve`](../Fluid/Valves/CheckValve.html) | Closes when the flow would turn |
| Height without a pipe | [`ElevationChange`](../Fluid/FittingsAndResistances/ElevationChange.html) | Weight of the fluid column |
| Substances taken out of a stream | [`TraceSeparator`](../Fluid/TraceComponents/TraceSeparator.html), `SimpleSeparator` | You give the share |

### What fits together

- **Ports:** fittings and valves without a volume give a flow at both ends. Place them between two parts that give a pressure, such as volumes, tanks and boundaries. Several in a row work.
- **Tees** hold a small volume. Give each leg a part that sets its flow, such as a pipe or a resistance.
- **Losses inside a pipe:** put the coefficient of a function such as `K_smoothBend` or `K_thinOrifice` into `Ks_ab` and `Ks_ba` of the `flowModel` of the [pipe](../Fluid/Pipes/GenericPipe_MultiTransferSurface.html), in the segment where the fitting is. No extra component is needed. Do not count a loss in both places.
- **Four or more pipes:** a [`MixingVolume`](../Fluid/Volumes/SimpleVolume.html). `MultiPort` holds only while all flows go the same way.

### Not in this group

Friction along a pipe belongs to the [flow model of the pipe](overview-closures.html). The [friction factors](../Fluid/ClosureRelations/PressureLoss/Functions/TubesAndConduits/SinglePhase/fRe2_SinglePhase_2Region.html) and [friction functions](../Fluid/ClosureRelations/PressureLoss/Functions/TubesAndConduits/SinglePhase/LaminarTurbulent_MSLDetailed/dp_DP.html) of this group are for equations of your own.
