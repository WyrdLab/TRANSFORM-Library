---
title: Deaerator
class: TRANSFORM.Fluid.Volumes.Deaerator
kind: component
summary: This model calculates pressure, temperature and liquid level of a vessel in which steam heats feedwater to its boiling point. Water leaves at the bottom as saturated liquid, steam at the top as saturated vapor. The wall of the vessel stores heat and can lose it to the outside.
limit: Steam and water are always in balance at one temperature, and dissolved gases are not removed. The model calculates the heating of the water, not the deaeration.
scope:
  code: Pressure, level, wall heat, trace substance, static head
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The vessel is not divided, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare pressure and level.
  validation: No measurement of a deaerator has been compared yet, neither a steady state nor a change of load.
checks:
- kind: code
  what: "Pressure while steam enters and water is drained, without and with `use_VaporMass`"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Vessels_VaporMass
  vars: ["unitTests.x[1]", "unitTests.x[3]"]
  page: volume-energy-balance
- kind: code
  what: "Level in the same two vessels"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Vessels_VaporMass
  vars: ["unitTests.x[2]", "unitTests.x[4]"]
  page: volume-energy-balance
- kind: code
  what: "Temperatures of water and wall, and level, in a closed vessel that its hot wall warms and the outside cools"
  reference: Energy balances of water and wall, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Deaerator_WallHeat
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: vessel-wall-heat
- kind: code
  what: "Wall temperature and heat loss of a wall that only cools to the outside"
  reference: Exponential cooling, by hand
  test: TRANSFORMTest.Fluid.Volumes.Deaerator_Summary
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: volume-energy-balance
- kind: code
  what: "Concentration of a trace substance while steam fills the vessel"
  reference: Mixing of the start mass and the inflow, by hand
  test: TRANSFORMTest.Fluid.TraceSubstances.Trace_Filling_Deaerator
  vars: ["unitTests.x[1]"]
  scale: 100
  unit: "% of the inlet value"
  page: trace-substances
- kind: code
  what: "Pressure at the drain above that of the steam, while gravity doubles"
  reference: "$\\rho g$ times the level, by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Vessels
  vars: ["unitTests.x[2]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Pressure in `Deaeratorold`, lying and standing, with changing feed and heat"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Deaeratorold_LevelAndPressure
  vars: ["unitTests.x[1]", "unitTests.x[4]"]
  page: volume-energy-balance
- kind: code
  what: "Level in the same two vessels"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Deaeratorold_LevelAndPressure
  vars: ["unitTests.x[2]", "unitTests.x[5]"]
  scale: 1000
  unit: mm
  page: volume-energy-balance
- kind: code
  what: "Level of a standing and a lying `Deaerator` at a given pressure of 2 bar, and the steam that 4 kg/s of cold feedwater draw in the standing one"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Vessels_GivenPressure
  result: "Within 0.05 %."
  page: volume-energy-balance
not_covered: |
  - Wall heat while fluid flows through the ports.
  - The stops at an empty and at a full vessel.
references: []
---
## Choosing

| Case | Class |
| --- | --- |
| New models | `Deaerator` |
| Old models with built-in dimensions, or a vessel with a heat port | `Deaeratorold` |

Steam and water at different temperatures need a [pressurizer](Pressurizer.html) or a [boiler drum](BoilerDrum.html).

## Equations

The fluid has one saturated state with the pressure $p$, the temperature $T$ and the steam quality $x$. Its mass $m$ and internal energy $U$ change with everything that flows in and out, and with the heat from the wall of the temperature $T_w$:

$$\frac{d m}{d t} = \sum \dot m_i, \qquad \frac{d U}{d t} = \sum \dot m_i h_i + \alpha_i A_i (T_w - T)$$

$\dot m_i$ is the flow into the vessel at `feed`, `steam` and `drain`, and $h_i$ its specific enthalpy. What leaves at `drain` or `feed` is saturated liquid, what leaves at `steam` is saturated vapor. The liquid volume $(1 - x)\, m / \rho_l$ sets the level $L$ through the geometry, and with $L$ counted from the bottom

$$p_{drain} = p + \rho_l\, g L$$

with the density $\rho_l$ of the liquid. The wall with the heat capacity $C_w$ loses heat to the outside at $T_o$:

$$C_w \frac{d T_w}{d t} = -\alpha_i A_i (T_w - T) - \alpha_o A_o (T_w - T_o)$$

$\alpha_i$ is `alpha_internal`, $\alpha_o$ is `alpha_external`, and $A_i$ and $A_o$ are the inner and outer area.

**In a steady state** without heat loss, the steam flow follows from the feedwater flow $\dot m_f$:

$$\dot m_{steam} = \dot m_f \frac{h_l - h_f}{h_{steam} - h_l}$$

$h_l$ is the enthalpy of saturated liquid, $h_f$ that of the feedwater.

## Assumptions and limits

- **Balance at all times.** Cold feedwater condenses steam at once and lowers the pressure of the whole vessel. A real vessel follows more slowly.
- **Dissolved gases** are not driven out of the water. A trace substance has the same concentration in water and steam, and leaves with both.
- **No separate vent.** A vent joined to the steam supply at `steam` takes steam from the supply, not from the vessel. For a vent, lead the heating steam to `feed`; `steam` is then free for it.
- **`Deaeratorold`** has no wall. It has `heatPort` at the temperature of the fluid, and always counts the mass of the vapor.
- **Empty or full:** `Deaerator` stops the run with a message. `Deaeratorold` has no message for this.

## Use

- **Pressure:** it is a result. Hold it with the steam supply, for example a steam line with a valve or a resistance, as in the example.
- **Connections:** each port gives a pressure, so connect it to a component that gives a flow, such as a valve, a pump or a resistance. A pressure boundary connected directly to `steam` sets the pressure of the vessel. Then set `massDynamics = DynamicFreeInitial` if `energyDynamics` is `FixedInitial`: otherwise `p_start` sets the same pressure again, and the start can fail. Several streams can join at `feed`.
- **Pressure during a fast change:** set `use_VaporMass = true`. By default the vapor above the liquid holds no mass and no energy. The effect is large with little liquid: a standing vessel of 31 m³ with a level of 0.2 m at 2 bar that takes in 1 kg/s of steam of 2900 kJ/kg, gives off 0.5 kg/s of water and loses no heat to its wall reaches 16.5 bar after 100 s, and 6.2 bar with the vapor. Steady states are the same.
- **Wall:** set `d_wall`, `cp_wall` and the wall thickness `th_wall` of the `Geometry`, all above zero. By default the wall has no heat capacity, and with `energyDynamics = FixedInitial` the run then stops with a message. `alpha_external` is 0, so the vessel loses no heat until you set it.
- **Geometry:** set `length` and `r_inner`. `orientation` is `"Vertical"` unless you change it.
- **Level signal:** `level` counts from the bottom, `geometry.level_meas` from half the height unless you set `level_0`. See [shape of a vessel with a level](../ClosureRelations/Geometry/Models/TwoVolume_withLevel/Cylinder.html).

### Start

- `energyDynamics = FixedInitial` starts at `p_start`, at `level_start` and at `Twall_start`, as long as `massDynamics` keeps its default and follows it. By default the start is only a guess. With `SteadyStateInitial` the vessel starts at `level_start` and at the pressure that stays constant with the flows of the start, as long as `use_VaporMass` is off.
- A wall that starts at the default of 20 °C condenses steam until it is warm. Set `Twall_start` near the boiling temperature.
- **`Deaeratorold`** counts `level_start` from half the height and is at `level_start` only with `energyDynamics = FixedInitial`. Set `rint` and `L`; their defaults are zero.

## Example

90 kg/s of feedwater at 120 °C enter a lying vessel. A steam line at 5 bar supplies the steam that is needed, and the feed pump takes 95 kg/s. Copy the model into a new file and run it.

{{code deaerator.mo}}

After 20 minutes the vessel is at 4.95 bar and 151 °C, and draws 5.35 kg/s of steam. The level is 1.51 m and still rises slowly. By hand, heating 90 kg/s from 504 to 638.4 kJ/kg with steam of 2900 kJ/kg takes 5.35 kg/s.
