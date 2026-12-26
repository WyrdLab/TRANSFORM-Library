---
title: Four-quadrant pump
class: TRANSFORM.Fluid.Machines.Pump_FourQuadrant
kind: component
summary: This model calculates head and torque of a centrifugal pump at any speed and any flow. It covers normal pumping, zero flow, flow that is pushed back, and a pump that the flow drives as a turbine. It can stand for several equal pumps in parallel.
limit: For liquids. Outside the operating points you give, the results are those of a reference pump, a radial one unless you choose another.
scope:
  code: Affinity laws, efficiency, a published pump trip
  calculation: No refinement of the time step recorded
  validation: No measurement of a real pump compared yet
none:
  calculation: No refinement of the time step has been recorded. The pump has no division in space, so only the error in time is left. For a trip or a start, repeat the run with a tenfold smaller solver tolerance and compare speed and flow.
  validation: No measurement of a real pump has been compared yet, neither in normal pumping nor in reverse.
checks:
- kind: code
  what: "Flow at 100 % and 60 % speed. The circuit has no static head, and its loss grows with the square of the flow."
  reference: Affinity law, flow proportional to speed
  test: TRANSFORMTest.Fluid.Machines.Pump_FourQuadrant_RatedPoint
  vars: ["unitTests.x[1]"]
  page: pump-four-quadrant
- kind: code
  what: "The same: head"
  reference: Affinity law, head proportional to the square of speed
  test: TRANSFORMTest.Fluid.Machines.Pump_FourQuadrant_RatedPoint
  vars: ["unitTests.x[2]"]
  page: pump-four-quadrant
- kind: code
  what: "The same: shaft power"
  reference: Affinity law, power proportional to the cube of speed
  test: TRANSFORMTest.Fluid.Machines.Pump_FourQuadrant_RatedPoint
  vars: ["unitTests.x[3]"]
  page: pump-four-quadrant
- kind: code
  what: "Same circuit: speed that the pump finds for a given flow, and for a given discharge pressure"
  reference: Affinity law
  test: TRANSFORMTest.Fluid.Machines.Pump_FourQuadrant_RatedPoint
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: pump-four-quadrant
- kind: code
  what: "Hydraulic power over shaft power at rated speed, for flows of 0.52 to 1.4 times the rated one, with an efficiency curve that includes friction"
  reference: Efficiency of the curve, 0.8
  test: TRANSFORMTest.Fluid.Machines.Pump_FourQuadrant_Efficiency
  vars: ["unitTests.x[1]"]
  page: pump-four-quadrant
- kind: code
  level: system
  what: "Pump trip with a closing valve and a bypass, 0 to 6.6 s"
  reference: Printed calculation of a textbook [Wylie1978]
  test: TRANSFORMTest.Fluid.Machines.Pump_FourQuadrant_Wylie
  result: "Largest differences: 0.1 % of the rated speed and 0.7 % of the rated flow. Neither flow nor rotation reversed."
  page: pump-four-quadrant
not_covered: |
  - Measurements of a real pump.
  - Published data with reverse flow or reverse rotation.
  - `nParallel` above 1, and an impeller diameter other than the rated one.
  - `checkValve` together with a shaft or with `nParallel` above 1.
  - Your own four-quadrant tables, `Degradation` and `Monitoring`.
references:
- {key: Wylie1978, text: "E. B. Wylie, V. L. Streeter. *Fluid Transients.* McGraw-Hill, 1978. Reference curves; pump power failure of Appendix E."}
---
## Equations

### Map of head and torque

Speed $\omega$, volume flow $\dot V$, head $H$, hydraulic torque $\tau_{hyd}$ and density $\rho$ are divided by their rated values (index R). Flow and torque are those of one pump.

$$\alpha = \frac{\omega}{\omega_R}, \quad v = \frac{\dot V}{\dot V_R}, \quad h = \frac{H}{H_R}, \quad \beta = \frac{\tau_{hyd}}{\tau_R}, \quad \gamma = \frac{\rho}{\rho_R}$$

The angle $\theta$ stands for the ratio of flow to speed. One curve over this angle gives the head and one the torque [Wylie1978]:

$$\theta = \pi + \operatorname{atan2}(v, \alpha)$$

$$h = (\alpha^2 + v^2)\, W_H(\theta), \qquad \beta = \gamma\, (\alpha^2 + v^2)\, W_B(\theta)$$

There is no division and no switch between regions, so the pump can stop, turn around and start again.

For an impeller of diameter $D$ in place of the rated $D_R$, the rated flow is multiplied by $(D/D_R)^3$, the head by $(D/D_R)^2$ and the torque by $(D/D_R)^5$. With `impellerScaling = Trimmed` the exponents are 1, 2 and 3.

### Pressure, shaft and heat

$$p_b - p_a = \rho\, g\, H$$

$$\tau_{shaft} = J \frac{d \omega}{d t} + \tau_{hyd} + \tau_{friction}, \qquad W = \omega\, (\tau_{hyd} + \tau_{friction})$$

$\rho$ is the density at the pressure of `port_b` with the enthalpy of the fluid at `port_a`. $W$ is the power for the fluid; what happens to it near zero flow is said under [Assumptions and limits](#assumptions-and-limits). The rest of the shaft power speeds up the inertia $J$. A closed check valve carries the pressure difference that the pump does not make.

## Assumptions and limits

- **Liquids only.** For gases use a compressor model.
- **Reference curves.** Outside the data you give, the pump follows the reference set. There are sets for radial (default), mixed and axial pumps. `suggestedSet` names the nearest one by specific speed; choose it yourself in `NonDimCurve`.
- **Heating near zero flow.** With `V = 0` the pump holds no fluid that could warm up. Below `m_flow_small` the outlet temperature is then not physical, and `W_lost` reports the power that the flow cannot carry away. Set `V` if this temperature matters.
- **Efficiency** is reported in normal pumping only and is 0 elsewhere.
- **Cavitation** is not calculated. `Monitoring.NPSH` reports the available net positive suction head of a fluid with a saturation pressure; to lower head or torque, write your own `Degradation` model.
- **Friction of the shaft** is 0 unless you set it, and needs `use_shaft = true`. Rated data and curves already hold the losses of bearings and seals. If you add friction to a curve, set `curveIncludesFriction = true`; otherwise these losses count twice.

## Use

### Operating regions

{{figure pump-map | Radial reference set, all values in % of the rated values. The figure reads the curves of the library with straight lines between their points; the pump uses a smooth curve through the same points.}}

### Data

| Given | From your data | From the reference set |
| --- | --- | --- |
| Rated point only | Scale of the map | Everything else |
| Curve at rated speed, with `use_curve = true` | From the first to the last point of the curve; at other forward speeds, the same ratios of flow to speed | Reverse rotation and turbine, with a smooth join |
| Own tables in `NonDimCurve` | Everything | Nothing |

- Give the shaft power (`use_powerCurve = true`) if you need the power at zero flow. An efficiency curve says nothing about it. Points with reverse flow always need the shaft power.
- Enter `omega_nominal` in rad/s.
- Set `d_nominal`, the density that belongs to the rated point. By default it is the density of the start values.
- Own tables run from 0 to $2\pi$ with equal values at both ends. If a value at $5\pi/4$, the rated point, is not 0.5, set `hCCF` or `tCCF` to twice that value. Otherwise the pump misses its rated head or torque without a message.

### Drive

- `use_shaft = true` (default): the speed follows the mechanical port `shaft`. Use it for a motor, a trip or a coast-down. For a trip, connect motor and inertia to `shaft`, fix the start speed in the inertia, and set the torque of the motor to zero at the time of the trip. The inertia `J` inside the pump is 0 unless you set it. The library has a worked case, `TRANSFORM.Fluid.Machines.Examples.Pump_FourQuadrant_Trip`.
- `use_shaft = false`: the pump holds the set point that `controlType` names. With `use_port = true` the set point comes in at `inputSignal`.

| `controlType` | Set point | Unit |
| --- | --- | --- |
| `"RPM"` | Speed | rpm |
| `"m_flow"` | Mass flow of one pump | kg/s |
| `"pressure_a"`, `"pressure_b"` | Pressure at that port | Pa |
| `"dp"` | Pressure rise | Pa |

### Connections

- With `nParallel` pumps, the flows at the ports are those of all pumps, but `shaft` is that of one: give the motor and the inertia of one pump.
- `V` is the fluid volume of all parallel pumps together. With `V` above 0 the pressure at `port_b` is that of the fluid inside: put a resistance or a pipe between the pump and a volume.
- `checkValve = true` stops all reverse flow. A pump that turns against the closed valve heats the fluid it holds, so give it a realistic `V`. A set point of flow or pressure that needs reverse flow makes the run fail.

## Example

A pump lifts water into a tank at a pressure 1 bar higher and slows down from 1500 to 900 rpm. Copy the model into a new file and run it.

{{code pump.mo}}

At 1500 rpm the pump delivers 50.0 kg/s. At 900 rpm, 60 % of the speed, it delivers only 9.3 kg/s, because the higher tank takes most of the smaller head.

## Implementation

- **Join of curve and reference set.** At the ends of your curve, head and torque go on with the same value and slope and pass to the reference set over the rest of the quadrant.
- **Efficiency near zero flow.** With an efficiency curve that starts at zero flow, the torque passes smoothly to that of the reference set. This happens below the second point of the curve, or below half the rated flow if that is less.
- **Check valve.** It opens and closes at events, at which the solver stops and starts again.
