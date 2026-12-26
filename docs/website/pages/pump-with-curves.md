---
title: Pump with curves, head from flow
class: TRANSFORM.Fluid.Machines.Pump
kind: component
summary: These models calculate a centrifugal pump in normal running from the curves of its data sheet. The head follows from the flow, and the affinity laws scale the curves to other speeds and impeller diameters. The pump holds a set point or follows a shaft.
limit: For normal pumping of liquids. Below 5 % of the nominal speed and in reverse flow, a warning says that the results are not those of a real pump.
scope:
  code: Head and power curves, affinity laws, energy balance, start from rest
  calculation: No refinement of the time step recorded
  validation: No measurement of a real pump compared yet
none:
  calculation: No refinement of the time step has been recorded. The pump has no division in space, so only the error in time is left. Repeat a run with a tenfold smaller solver tolerance and compare speed and flow.
  validation: No measurement of a real pump has been compared yet. Compare head and shaft power of your model with points of the data sheet that you did not enter.
checks:
- kind: code
  what: "Shaft power at 80 % speed with the default head and power curves, flows from 0.1 to 1.4 of the similar flow"
  reference: Curves and affinity laws, calculated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_DefaultPower
  vars: ["unitTests.x[1]"]
  page: pump-power-curves
- kind: code
  what: "Efficiency in the same run"
  reference: Hydraulic power over shaft power, calculated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_DefaultPower
  vars: ["unitTests.x[3]"]
  page: pump-power-curves
- kind: code
  what: "Head and power of a similar pump, 1.2 times larger: deviation from the affinity laws"
  reference: Affinity laws, exponents 2 and 5
  test: TRANSFORMTest.Fluid.Machines.Pump_DiameterAffinity
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: "%"
  scale: 100
  page: pump-power-curves
- kind: code
  what: "Head, power and efficiency with the impeller trimmed to 0.9: deviation from the trimming law"
  reference: Trimming law, exponents 2, 3 and 0
  test: TRANSFORMTest.Fluid.Machines.Pump_ImpellerTrim
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[6]"]
  unit: "%"
  scale: 100
- kind: code
  what: "Volume flow and heat rise with a saturated and a subcooled inlet: deviation from the values with the density at the outlet pressure"
  reference: Mass and energy balance by hand
  test: TRANSFORMTest.Fluid.Machines.Pump_OutletDensity
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  unit: "%"
  scale: 100
- kind: code
  what: "Heat rise of one pump and of two in parallel: deviation from the pressure rise over density and efficiency"
  reference: Energy balance by hand
  test: TRANSFORMTest.Fluid.Machines.Pump_ParallelPower
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: "%"
  scale: 100
- kind: code
  what: "Pressure held with controlType = pressure, at the inlet and at the outlet: deviation from the set point"
  reference: Set point
  test: TRANSFORMTest.Fluid.Machines.Pump_PressureControl
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: "%"
  scale: 100
- kind: code
  what: "Flow with the quadratic head curve, running and stopped, over the nominal flow, nominal and 1.2 times larger impeller"
  reference: Quadratic curve by hand
  test: TRANSFORMTest.Fluid.Machines.Pump_ZeroSpeed
  vars: ["unitTests.x[2]", "unitTests.x[5]"]
- kind: code
  level: system
  what: "Speed, flow and shaft torque of Pump_wShaft started from rest by a constant torque"
  reference: Balances of shaft and flow, integrated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_StartFromRest
  vars: ["unitTests.x[1]", "unitTests.x[3]", "unitTests.x[5]"]
  page: pump-energy-balance
- kind: code
  level: system
  what: "Speed and flow of Pump_wShaft started from rest while water already flows forward"
  reference: Balances of shaft and flow, integrated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_StartInFlow
  vars: ["unitTests.x[1]", "unitTests.x[5]"]
  page: pump-energy-balance
not_covered: |
  - Measurements of a real pump.
  - Shaft power in reverse flow, and a shaft that turns backward.
  - A volume (`V` above 0) with balances that start in steady state.
  - Media with several substances.
---
## Choosing

| Case | Class |
| --- | --- |
| The pump holds a speed, a flow, a pressure or a pressure rise | `Pump` |
| A motor, a turbine or another part drives the pump through a shaft, and it stays in normal running | `Pump_wShaft` |

For a trip, reverse flow or reverse rotation use the [four-quadrant pump](Pump_FourQuadrant.html). [`Pump_Controlled`](Pump_Controlled.html) does the same work with curves the other way round: flow from head.

## Equations

The three characteristics hold the data of one pump at `N_nominal` and `diameter_nominal`. The affinity laws are on the page of the [characteristics](../ClosureRelations/PumpCharacteristics/Models/Head/PerformanceCurve.html).

$$\dot V = \frac{\dot m}{\rho_b}, \qquad p_b - p_a = \rho_b\, g\, H(\dot V, N, D)$$

$\rho_b$ is the density at the pressure of `port_b` and the enthalpy of the fluid in the pump. $\dot m$ is the flow of one pump.

The shaft power $W$ of one pump follows from the efficiency $\eta$, in either flow direction, or is read from the power curve (`use_powerCharacteristic = true`):

$$W = \frac{|\dot m|\,(p_b - p_a)}{\rho_b\, \eta}$$

All shaft power goes into the fluid. In steady forward flow:

$$h_b = h_a + \frac{W}{\dot m}$$

`Pump_wShaft` gives one pump the torque $\tau = W/\omega$. Below $\omega_s$, 5 % of the nominal speed, it is $\tau = W \omega/\omega_s^2$, so that a shaft can start from rest.

## Assumptions and limits

- **Normal running only.** A warning appears below 5 % of `N_nominal`, in reverse flow, and at zero flow when a shaft drives a pump with an efficiency. The run goes on.
- **Efficiency must stay above 0.** The run stops when the efficiency curve gives 0 or less. The default points of the quadratic curve give 0 at zero flow.
- **Power below the hydraulic power.** A warning appears when the power curve gives an efficiency above 1.
- **Near zero flow without a volume.** With `V = 0` and a flow below `m_flow_small`, 1 % of the nominal flow, the outlet temperature is not physical. `W_lost` reports the power that the flow does not carry away.
- **Liquids.** The density at the outlet stands for the whole pump. For gases use a compressor model.
- **No inertia and no cavitation.** Connect an inertia to `shaft`.

## Use

### Operating point

{{figure operating-point | Pump of the example on a line whose loss is 2 bar at 50 kg/s. The pump runs where its curve meets that of the line.}}

### Data

- Give `dp_nominal`, `m_flow_nominal`, `N_nominal` and `d_nominal`. By default `d_nominal` is the density of the start values, so that a new start value changes the pump.
- `FlowChar` is the head curve, by default a line through 2, 1 and 0 times the nominal head. Enter your points as volume flow in m³/s and head in m, in rising order of flow.
- `EfficiencyChar` is by default a constant efficiency of 1. `PowerChar` is by default a constant power of 0 W, so choose one if you set `use_powerCharacteristic = true`.
- Set `useSpeedScaling = true` in `Efficiency.QuadraticCurve` when the speed changes. Without it the efficiency is read at the flow itself, not at the similar flow.

### Set point

With `use_port = true` the set point comes in at `inputSignal` and is multiplied by `k_inputSignal`.

| `controlType` | Set point | Unit |
| --- | --- | --- |
| `"RPM"` | Speed | rpm |
| `"m_flow"` | Mass flow of one pump | kg/s |
| `"pressure"` | Pressure at `port_a`, or at `port_b` with `exposeState_a = false` and `exposeState_b = true` | Pa |
| `"dp"` | Pressure rise | Pa |

### Connections

- With `V` above 0 the pump holds a fluid mass, whose pressure is that at `port_a`: put a resistance or a pipe between that port and a volume. For the pressure at `port_b` set `exposeState_a = false` and `exposeState_b = true`. Both at `true` stops the run.
- With `V = 0` the pump holds no pressure. Place it between components that do, such as volumes or boundaries.
- With `nParallel` pumps the flows at the ports are those of all pumps. The curves, the set point and `shaft` belong to one.
- `checkValve = true` stops reverse flow.

## Example

A pump moves water at 20 °C between two tanks at 2 and 3 bar and slows down from 1450 to 1160 rpm.

{{code pump-with-curves.mo}}

At 1450 rpm the pump delivers 49.9 kg/s and takes 18.7 kW. At 1160 rpm, 80 % of the speed, it delivers 35.9 kg/s, 72 % of the flow, and takes 9.28 kW.
