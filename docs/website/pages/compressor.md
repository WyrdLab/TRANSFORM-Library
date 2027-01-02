---
title: Compressor
class: TRANSFORM.Fluid.Machines.Compressor
kind: component
summary: This model calculates flow, outlet enthalpy and torque of a compressor for a gas from its speed and the pressures at its ports. They follow a performance map, scaled to a nominal point that you set.
limit: It does not model the oscillation of a compressor in surge. Check that `surgeMargin` stays above 0.
scope:
  code: Points of the map at other inlet states
  calculation: No refinement of the time step recorded
  validation: One speed line of a fan stage, predicted from two others
none:
  calculation: No refinement of the time step has been recorded. The compressor has no division in space and stores nothing. In a transient, repeat the run with a tenfold smaller solver tolerance and compare flow and power.
checks:
- kind: code
  what: "Corrected mass flow rate of air at five points of the map, inlet from 0.8 to 3 bar and 260 to 310 K"
  reference: Values of the map
  test: TRANSFORMTest.Fluid.Machines.Compressor_MapPoints
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: compressor-energy-balance
- kind: code
  what: "Isentropic efficiency at the same points"
  reference: Values of the map
  test: TRANSFORMTest.Fluid.Machines.Compressor_MapPoints
  vars: ["unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]"]
  page: compressor-energy-balance
- kind: code
  what: "Mass flow rate through the standing machine, outlet pressure from 5 % below to 5 % above the inlet pressure"
  reference: Quadratic loss by hand
  test: TRANSFORMTest.Fluid.Machines.Compressor_BesideTheMap
  vars: ["unitTests.x[1]"]
  unit: kg/s
  page: compressor-energy-balance
- kind: code
  what: "Mass flow rate and isentropic efficiency at a nominal point of another pressure ratio and efficiency than those of the map"
  reference: The nominal point
  test: TRANSFORMTest.Fluid.Machines.Compressor_BesideTheMap
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: compressor-energy-balance
- kind: validation
  what: "Pressure ratio of a fan stage at 90 % speed, four flows from near stall on, with the map of 80 and 100 % speed"
  reference: Measured speed line [NASA1976]
  test: TRANSFORMTest.Fluid.Machines.Compressor_MeasuredStage
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  unit: "-"
  page: compressor-energy-balance
- kind: validation
  what: "Pressure ratio of the same stage near choke, where it changes steeply with the flow"
  reference: Measured speed line [NASA1976]
  test: TRANSFORMTest.Fluid.Machines.Compressor_MeasuredStage
  vars: ["unitTests.x[5]"]
  unit: "-"
  page: compressor-energy-balance
- kind: validation
  what: "Isentropic efficiency of the same stage, all five flows"
  reference: Measured speed line [NASA1976]
  test: TRANSFORMTest.Fluid.Machines.Compressor_MeasuredStage
  vars: ["unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]", "unitTests.x[10]"]
  unit: "-"
  page: compressor-energy-balance
not_covered: |
  - Measurements of a compressor with many stages, or with a gas other than air.
  - Flow below the surge line, and the loss of a real machine at rest or in reverse flow.
  - Speeds below 40 % of the nominal speed, and coasting down.
references:
- {key: NASA1976, text: "NASA TM X-3342. *Overall and Blade Element Performance of a 1.20 Pressure Ratio Fan Stage with Rotor Blades Reset -7°.* March 1976. Table VI, stage 55B-55."}
- {key: Dixon1998, text: "S. L. Dixon. *Fluid Mechanics and Thermodynamics of Turbomachinery*, 4th edition. Butterworth-Heinemann, 1998. Chapter 1."}
---
## Equations

The map gives flow, ideal enthalpy rise and efficiency over the relative speed $n$ and the position $x$ on a speed line, 0 at surge and 1 at choke. Speed and flow are divided by the speed of sound $a$ at the inlet, and the enthalpy rise by its square, as in the similarity rules for turbomachines [Dixon1998]:

$$n = \frac{N}{N_{nom}}\,\frac{a_{nom}}{a_{in}}, \qquad \frac{\dot m}{\rho_{in}\, a_{in}} = \frac{\dot m_{nom}}{\rho_{nom}\, a_{nom}}\; n\, f(n, x), \qquad \frac{\Delta h_{is}}{a_{in}^2} = \frac{\Delta h_{is,nom}}{a_{nom}^2}\; n^2\, g(n, x)$$

$f$ and $g$ are 1 at the nominal point. For an ideal gas $n$ and the left side of the flow equation are the corrected speed and the corrected mass flow rate. The pressures give $\Delta h_{is}$, and with it $x$ and the flow.

Outlet enthalpy and shaft power, with the efficiency $\eta_{is}(n, x)$:

$$h_{out} = h_{in} + \frac{\Delta h_{is}}{\eta_{is}}, \qquad \eta_m\, W = \dot m\, (h_{out} - h_{in})$$

## Assumptions and limits

- **Surge.** Beyond the surge line ($x < 0$) the pressure rises by about 2 % while the flow falls to 0. The efficiency keeps nearly its value of the surge line. A real compressor can oscillate there. `surgeMargin` is the flow over that of the surge line at the same speed, minus 1, and 0 at rest without flow. There is no message.
- **Falling pressure toward surge.** Where the pressure of a speed line falls toward the surge line, the model holds it nearly constant, so that each pressure belongs to one flow. Choose the nominal point at the highest pressure of its speed line or to the right of it: further left, this lowers the pressure of the whole map a little.
- **Choke.** Beyond the last point of a speed line ($x > 1$) the pressure falls fast with little more flow, and the work per mass of gas keeps its value. The machine never takes power from the gas.
- **Speeds outside the map.** Below the lowest and above the highest speed line the flow changes with the speed and the enthalpy rise with its square.
- **At rest and in reverse flow** the machine is a resistance. `K_rest` (tab Advanced) is the ideal enthalpy drop at rest at the nominal mass flow rate, over the nominal enthalpy rise. A real machine needs a value from its maker.
- **Another gas.** With a gas other than that of the map, or a nominal pressure ratio far from it, the map is an estimate.
- **No inertia and no volume.** Connect an inertia to a shaft. The pressures come from the parts at both ports.

## Use

### Data

- Give the nominal point: `p_inlet_nominal`, `T_inlet_nominal`, `p_outlet_nominal`, `m_flow_nominal`, `N_nominal` and `eta_is_nominal`. The inlet takes the start values by default, and pressure ratio and efficiency come from the map.
- The default map, `AxialFiveStage`, is that of an axial compressor with five stages and a pressure ratio of 5.2.
- For a map of your own, extend `PartialMap` in `BaseClasses.CompressorCharacteristics` with three tables: mass flow rate, pressure ratio and efficiency. Each row is a speed line, with the same number of points from surge to choke. Name the row and the column of the nominal point. The units of speed and flow do not matter. The run stops with a message when the speeds do not rise from row to row, or when a pressure ratio is not above 1.

### Connections

- A speed source, or an inertia and a drive, on `shaft_a` or `shaft_b`.
- When the drive stops, the gas behind the compressor flows back or out. Put a [check valve](../Fluid/Valves/CheckValve.html) behind it where the plant has one.
- `TRANSFORM.Fluid.Machines.Examples.GasTurbine_Test` has a compressor and a [turbine](Turbine_SinglePhase_Stodola.html) on one shaft.

## Example

A compressor for air at constant speed. The outlet pressure rises by 10 % in 10 s.

{{code compressor.mo}}

At a pressure ratio of 4 the compressor passes the nominal 20.0 kg/s and takes 3.35 MW. At 4.4 it passes 19.5 kg/s and takes 3.59 MW, and `surgeMargin` has fallen from 0.047 to 0.023.
