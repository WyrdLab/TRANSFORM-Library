---
title: Tanks with a liquid level
class: TRANSFORM.Fluid.Volumes.ExpansionTank
kind: component
summary: These models calculate level and temperature of the liquid in an upright tank. Its surface is at a pressure that you give, for example that of the air or of a gas cushion. Use them for expansion, storage, drain and dump tanks.
limit: The gas above the liquid is not part of the model. Nothing evaporates at the surface, and a rising level compresses no gas unless you connect a gas volume.
scope:
  code: Mass, energy, species, trace substances, static head
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The liquid is not divided, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare level and temperature.
  validation: No measurement has been compared yet. What a measurement would test is the assumption that the liquid is mixed, and that depends on your tank.
checks:
- kind: code
  what: "Temperature rise of a tank that is heated, filled and emptied: water in `ExpansionTank_1Port`, air in `ExpansionTank`, a liquid of constant density in `DumpTank`"
  reference: Balance of enthalpy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Tanks_SurfaceWork
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: volume-energy-balance
- kind: code
  what: "Level in the same three tanks"
  reference: Balance of mass, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Tanks_SurfaceWork
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: volume-energy-balance
- kind: code
  what: "Level and energy of water in a closed vessel below air at 20 bar"
  reference: Change of state of the air at constant entropy, and the energy of the water that enters
  test: TRANSFORMTest.Fluid.Volumes.GasVolume_Compression
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: volume-energy-balance
- kind: code
  what: "Temperature and enthalpy in `DumpTank` with a steady balance of energy, of mass, and of both"
  reference: Balances solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.DumpTank_SteadyBalances
  vars: ["unitTests.x[1]", "unitTests.x[3]", "unitTests.x[5]", "unitTests.x[7]"]
  page: volume-energy-balance
- kind: code
  what: "Water content of humid air in the three tanks while they fill"
  reference: Mixing of the start mass and the inflow, by hand
  test: TRANSFORMTest.Fluid.Volumes.Tanks_Species
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: volume-energy-balance
- kind: code
  what: "Concentration of a trace substance in the three tanks while they fill"
  reference: Mixing of the start mass and the inflow, by hand
  test: TRANSFORMTest.Fluid.TraceSubstances.Trace_Filling
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  scale: 100
  unit: "% of the inlet value"
  page: trace-substances
- kind: code
  what: "Pressure at the port of each tank above that of the surface, while gravity doubles"
  reference: "$\\rho g$ times the height of liquid above the port, by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Tanks
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  scale: 100
  unit: "%"
  page: gravity
not_covered: |
  - Layers of different temperature in the liquid.
  - `heatPort` and `traceMassPort` as a boundary of the tank. The checks give the heat with `Q_gen`.
  - The start through a direct connection to another volume, beyond the case under Use.
---
## Choosing

| Case | Class |
| --- | --- |
| Liquid flows in and out at the bottom | `ExpansionTank` |
| One line at the bottom, also with the tank above the loop | `ExpansionTank_1Port` |
| Liquid enters at the surface and leaves at the bottom | `DumpTank` |

{{figure tank-ports | Water at 20 °C with a surface at 1.00 bar. The height of the tank above the port, dheight, is a parameter of ExpansionTank_1Port only.}}

Two layers, hot above cold, need the [thermocline tank](Thermocline.html). Water under its own steam needs a [pressurizer](Pressurizer.html) or a [boiler drum](BoilerDrum.html).

## Equations

The liquid fills the volume $V$ up to the level $L$ above the bottom. $A$ is the cross-section and $V_0$ a volume below the zero of the level:

$$V = V_0 + A L, \qquad m = \rho V, \qquad \frac{d m}{d t} = \sum \dot m_i$$

$$\frac{d (m u)}{d t} = \sum \dot m_i h_i + Q - p_s \frac{d V}{d t}$$

$\dot m_i$ is the mass flow rate into the tank, $h_i$ the specific enthalpy of what flows in, $u$ the specific internal energy and $Q$ the heat from `heatPort` and `Q_gen`. The last term is the work of the rising surface against the surface pressure $p_s$; it is left out for a medium with `singleState = true`. What flows out has the enthalpy of the tank. Species and trace substances have a balance of the same form as the mass.

The pressure at the bottom and at the port of `ExpansionTank_1Port`, with $\Delta z$ = `dheight`:

$$p_b = p_s + \rho g L, \qquad p_{port} = p_s + \rho g (L + \Delta z)$$

`port_a` of `DumpTank` is at $p_s$ at every level.

## Assumptions and limits

- **The liquid is mixed.** Hot liquid that enters heats all of it at once.
- **Constant cross-section.** For a lying cylinder or a round bottom, use a model with a `Geometry`, such as [`BoilerDrum`](BoilerDrum.html).
- **No height of the tank.** The level can rise without end. Compare `level` with the height of your tank after the run.
- **An empty tank** ends the run with a message.
- **Evaporation, boiling and gas dissolved in the liquid** are not calculated.

## Use

- **Surface pressure:** `p_surface` is an input that can change in time. Its default is `p_start`.
- **Gas cushion:** connect a gas volume through equations, as in the example: the gas volume gives `p_surface`, and its `V` is the vessel minus the volume `V` of the tank.
- **Connections:** a port gives a pressure. Connect it to a component that gives a flow: a pipe end with `exposeState` off, a valve, a pump or a resistance.
- **Wall and heat loss:** set `use_HeatPort` and connect a wall model or a heat resistance.

### Start

- For a start at exactly `level_start` and `T_start`, set `massDynamics = FixedInitial`; in `DumpTank` set `energyDynamics = FixedInitial`. The default takes them as guesses.
- **Tank connected directly to a component that holds a pressure,** such as a volume or a pipe end that exposes its state: set `massDynamics = DynamicFreeInitial` there and start the tank fixed. Otherwise the tank may take over the start pressure of the other component as its level.
- `DumpTank` with `massDynamics = SteadyState` lets the same mass flow in and out. The level then follows from the pressure at `port_b`.

## Example

A closed vessel of 1 m³ is half full of water, with air at 2 bar above it. Water enters at 1 kg/s for 200 s. No heat passes between water and air. Copy the model into a new file and run it.

{{code tanks.mo}}

The level rises from 1.00 to 1.40 m. The air is compressed to 4.09 bar and 360 K. By hand, with $p V^{1.4}$ constant, it is 4.10 bar and 360 K.
