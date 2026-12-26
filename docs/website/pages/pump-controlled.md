---
title: Pump with curves, flow from head
class: TRANSFORM.Fluid.Machines.Pump_Controlled
kind: component
summary: These models calculate a centrifugal pump in normal running from the curves of its data sheet. The flow follows from the head, so the pump acts like a resistance between two pressures. Two ideal pumps that only fix a flow or a pressure are on this page too.
limit: For normal pumping of liquids. Below 5 % of the nominal speed and in reverse flow, a warning says that the results are not those of a real pump.
scope:
  code: Flow and power curves, affinity laws, check valve, start from rest
  calculation: No refinement of the time step recorded
  validation: No measurement of a real pump compared yet
none:
  calculation: No refinement of the time step has been recorded. The pumps have no division in space, so only the error in time is left. Repeat a run with a tenfold smaller solver tolerance and compare speed and flow.
  validation: No measurement of a real pump has been compared yet. Compare flow and shaft power of your model with points of the data sheet that you did not enter.
checks:
- kind: code
  what: "Volume flow with the default curve: pressure rise up to 2 times, speed up to 4 times and diameter up to 3 times the nominal value"
  reference: Cubic through the three points and affinity laws by hand
  test: TRANSFORMTest.Fluid.Machines.PumpCurve_SplineExample
  vars: ["unitTests.x[1]"]
  page: pump-flow-curve-check-valve
- kind: code
  what: "Flow with a check valve: difference to the forward flow of the same pump without one, valve open and closed. Largest flow 18.6 kg/s"
  reference: The same pump without a check valve, and zero flow
  test: TRANSFORMTest.Fluid.Machines.Pump_Controlled_CheckValve
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  unit: kg/s
  page: pump-flow-curve-check-valve
- kind: code
  what: "Shaft power at 80 % speed with the default curves, flows from 0.1 to 1.4 of the similar flow"
  reference: Curves and affinity laws, calculated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_DefaultPower
  vars: ["unitTests.x[2]"]
  page: pump-power-curves
- kind: code
  what: "Head and power at half speed: deviation from the affinity laws"
  reference: Affinity laws, exponents 2 and 3
  test: TRANSFORMTest.Fluid.Machines.Pump_SpeedAffinity
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: "%"
  scale: 100
  page: pump-power-curves
- kind: code
  what: "Head and power with the impeller trimmed to 0.9: deviation from the trimming law"
  reference: Trimming law, exponents 2 and 3
  test: TRANSFORMTest.Fluid.Machines.Pump_ImpellerTrim
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  unit: "%"
  scale: 100
  page: pump-power-curves
- kind: code
  level: system
  what: "Speed, flow and shaft torque of Pump_Mechanical started from rest by a constant torque"
  reference: Balances of shaft and flow, integrated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_StartFromRest
  vars: ["unitTests.x[2]", "unitTests.x[4]", "unitTests.x[6]"]
  page: pump-energy-balance
- kind: code
  level: system
  what: "Speed and flow of Pump_Mechanical started from rest while water already flows forward or backward"
  reference: Balances of shaft and flow, integrated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_StartInFlow
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[7]", "unitTests.x[8]"]
  page: pump-energy-balance
- kind: code
  what: "Flow and trace substance through Pump_PressureBooster, forward and backward"
  reference: Balances by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[2]", "unitTests.x[4]"]
  page: fitting-losses
not_covered: |
  - Measurements of a real pump.
  - `Pump_SimpleMassFlow` on its own. It only passes on the flow that you set.
  - The heat balance with the optional ports against an outside reference.
  - `Pump_Mechanical` that holds zero flow while it turns, and a shaft that turns backward.
  - A volume (`V` above 0) with balances that start in steady state.
---
## Choosing

| Case | Class |
| --- | --- |
| The pump holds a speed, a flow, a pressure or a pressure rise, and speed and power matter | `Pump_Controlled` |
| A motor or another part drives the pump through a shaft, and it stays in normal running | `Pump_Mechanical` |
| Only the outlet pressure is known, and power and heating do not matter | `Pump_PressureBooster` |
| Only the flow is known, and power and heating do not matter | `Pump_SimpleMassFlow` |

For a trip, reverse flow or reverse rotation use the [four-quadrant pump](Pump_FourQuadrant.html). [`Pump`](Pump.html) does the same work with curves the other way round, head from flow.

## Equations

The characteristics hold the data of one pump at `N_nominal` and `diameter_nominal`. With $n = N/N_{nom}$, $d = D/D_{nom}$ and the head $H$:

$$H = \frac{p_b - p_a}{\rho_a\, g}, \qquad \dot V = n\, d^{\,3}\, f\!\left(\frac{H}{n^2 d^{\,2}}\right), \qquad \dot m = \rho_a \dot V$$

$f$ is the curve of flow over head and $\rho_a$ the density at `port_a`. With `impellerScaling = Trimmed` the exponent 3 becomes 1.

Shaft power $W$ of one pump, from the efficiency $\eta$ or from a power curve $f_W$ (`use_powerCharacteristic = true`):

$$W = \frac{|\dot m|\, (p_b - p_a)}{\rho_a\, \eta} \qquad \text{or} \qquad W = n^3 d^{\,5}\, \frac{\rho_a}{\rho_{nom}}\, f_W\!\left(\frac{\dot V}{n\, d^{\,3}}\right)$$

With `Trimmed` the exponent 5 becomes 3. All shaft power goes into the fluid: $h_b = h_a + W/\dot m$ in steady forward flow.

`Pump_Mechanical` gives one pump the torque $\tau = W/\omega$. Below $\omega_s$, 5 % of the nominal speed, it is $\tau = W \omega/\omega_s^2$, so that a shaft can start from rest. The fluid still takes $W$ then, more than the shaft gives.

`Pump_PressureBooster` sets $p_b$ and `Pump_SimpleMassFlow` sets $\dot m$. Both leave the enthalpy unchanged.

## Assumptions and limits

- **Normal running only.** A warning appears below 5 % of `N_nominal` and in reverse flow above `m_flow_small`, 1 % of the nominal flow. With a shaft and an efficiency it also appears near zero flow. The run goes on. The lowest set speed that the pump takes is 0.001 rpm.
- **Reverse flow without a check valve.** Above the head at zero flow, spline and table curves go on in a straight line into reverse flow. At low speed this flow gets far too large: against the nominal pressure rise it is 20 times the nominal flow at 5 % speed, and grows without limit towards zero speed. To stop the pump use `Flow.Quadratic` or a check valve.
- **Efficiency must stay above 0.** The run stops when the efficiency curve gives 0 or less. The default points of the quadratic curves give 0 at zero flow.
- **Near zero flow without a volume.** With `V = 0`, a power curve and a flow below `m_flow_small`, the outlet temperature is not physical. `W_lost` reports the power that the flow does not carry away. The same holds for heat through the heat port, with `Q_lost`.
- **Liquids.** The density at `port_a` stands for the whole pump. For gases use a compressor model.
- **No inertia and no cavitation.** Connect an inertia to `shaft`.

## Use

### Zero flow and check valve

{{figure shut-off-flow | Default curve of Flow.PerformanceCurve. Its flow is zero at twice the nominal pressure rise; this limit falls with the square of the speed.}}

### Data

- Give `dp_nominal`, `m_flow_nominal`, `N_nominal` and `d_nominal`. By default all but the speed follow the start values, and the start flow is 0 kg/s.
- `FlowChar` offers these curves. Each head must have one flow, and `checkValve` is a parameter of the curve:

| `FlowChar` | Data | Check valve |
| --- | --- | --- |
| `Flow.PerformanceCurve` | Points of head and volume flow, in rising order of head | `checkValve` |
| `Flow.PerformanceCurve_table` | The same as one table with two columns | `checkValve` |
| `Flow.CombiTableCurve` | The same table, read with another smooth curve. Empty by default | None |
| `Flow.Quadratic` | Head at zero flow, above the nominal one and by default 2 times that. The only curve that gives a stopped pump a resistance | `checkValve` |

- `EfficiencyChar` is by default a constant efficiency. `PowerChar` is by default a constant power of 0 W, so choose one if you set `use_powerCharacteristic = true`. The default points of `Power.PerformanceCurve` fit the default flow curve; with `Flow.Quadratic` they give an efficiency of up to 1.04.
- Curves of one pump class do not fit the other: these are in `Machines.BaseClasses.PumpCharacteristics`, those of `Pump` in `ClosureRelations.PumpCharacteristics.Models`.

### Set point

With `use_port = true` the set point comes in at `inputSignal` and is multiplied by `k_inputSignal`.

| `controlType` | Set point | Unit |
| --- | --- | --- |
| `"RPM"` | Speed | rpm |
| `"m_flow"` | Mass flow of one pump | kg/s |
| `"pressure_a"`, `"pressure_b"` | Pressure at that port | Pa |
| `"dp"` | Pressure rise | Pa |

The ideal pumps take their value from `p_nominal` (1 bar by default) or `m_flow_nominal` (0 kg/s by default), or with `use_input = true` from `in_p` in Pa or `in_m_flow` in kg/s.

### Connections

- With `V = 0` the pump holds no pressure. Place it between two components that do, such as volumes or boundaries. A pressure that `controlType` sets must not be fixed there a second time; with `"dp"`, one of the two pressures must be free.
- With `V` above 0 the pressure at `port_b` is that of the fluid inside: put a resistance or a pipe between the pump and a volume.
- `Pump_PressureBooster` fixes the pressure at `port_b`: put a resistance or a pipe there. `Pump_SimpleMassFlow` belongs between two components that hold their pressures.
- With `nParallel` pumps the flows at the ports are those of all pumps. The curves, the set point and `shaft` belong to one.

## Example

A pump holds 20 kg/s of water at 40 °C while the pressure behind it rises from 5 to 8 bar. The model finds the speed for it.

{{code pump-controlled.mo}}

The speed rises from 1380 to 1715 rpm and the shaft power from 10.8 to 18.8 kW.
