---
title: Choosing controllers, signals, electrical parts and motors
class: TRANSFORM.Controls
kind: package
group: Controls, blocks, electrical, mechanics
summary: This group holds controllers, blocks for signals and tables, and models of a grid, a generator, a battery and a motor. They connect to the signal inputs and the shafts of the fluid components.
---
## Choosing

**Start with `LimPID` for a controller**, with `controllerType` set to `PI`. For the electrical side of a plant, start with `Generator` and `Grid`.

| Case | Take | Reason |
| --- | --- | --- |
| Hold a temperature, a flow or a level | [`LimPID`](../Controls/LimPID.html) | Its output can have limits, like a real valve |
| Burner that cannot run at low power | [`LimPID_Hysteresis`](../Controls/LimPID_Hysteresis.html) | Also switches it on and off |
| Drain that is only open or closed | [`TankLevelControl`](../Controls/PI_Control.html) | Works between two levels |
| Speed or opening for a wanted flow | [Feed forward models](../Controls/FeedForward/getRPM_centrifugalPump.html) | The controller corrects only the rest |
| Trip, interlock, time since an event | [`Latch`](../Blocks/OffTimer.html), `OffTimer` | Keep a state, count time |
| Ramp or switch without corners | [`EasingRamp`](../Blocks/SmoothTransition.html), `SmoothTransition` | Easier for the solver |
| Measure a frequency response | [`PRBS`](../Blocks/Noise/PRBS.html) | Many frequencies in one run |
| Data that several components share | [`DataTable`](../Blocks/DataTable.html) | One place for the numbers |
| Turbine that supplies a grid or a load | [`Generator`](../Electrical/PowerConverters/Generator.html) | Joins shaft and electrical port |
| Other end of the electrical line | [`Grid`](../Electrical/Grid.html), `PowerSource` | Sets the frequency or the power |
| Storage of electrical energy | [`SimpleBattery`](../Electrical/Batteries/SimpleBattery.html) | Limits of power and energy, no losses |
| Pump or fan that starts and stops | [`SimpleMotor`](../Mechanics/SimpleMotor.html) | Speed follows from motor and load |

### What fits together

- **Controller:** a [sensor](../Fluid/Sensors/TemperatureTwoPort.html) gives `u_m`. The output `y` goes to `inputSignal` of a [pump](../Fluid/Machines/Pump_FourQuadrant.html) (`Pump_FourQuadrant` with `use_shaft = false`) or `Q_flow_ext` of a [heat source](../HeatAndMassTransfer/BoundaryConditions/Heat/Temperature.html), both with `use_port = true`, to `opening` of a [valve](../Fluid/Valves/ValveIncompressible.html) with `yMin = 0` and `yMax = 1`, or as a voltage to `inPort` of the motor.
- **Turbine:** `shaft_b` of a [steam turbine](../Fluid/Machines/SteamTurbine.html) to `shaft` of `Generator`, and its `port` to `Grid`. Without a grid, a generator with inertia can supply a `PowerSource` with negative power, the load.
- **Motor:** `flange_b` to `shaft` of a [`Pump_FourQuadrant`](../Fluid/Machines/Pump_FourQuadrant.html) with `use_shaft = true`.

### Not in this group

Filters, comparisons, inertia and gears are in `Modelica.Blocks` and `Modelica.Mechanics.Rotational`; they connect directly. For the power of a reactor see the [nuclear models](overview-nuclear.html). Generator and grid know only power and frequency, no voltage and no reactive power.
