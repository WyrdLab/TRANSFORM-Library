---
title: Pump with four-quadrant curves on a shaft
class: TRANSFORM.Fluid.Machines.TurboPump_homologouscurves
kind: component
summary: These models calculate head and torque of a centrifugal pump at any speed and any flow, from a rated point and a published set of four-quadrant curves. The speed follows a shaft. The two models hold the same data in two forms.
limit: For liquids. The curves are those of another pump, so the results hold as far as your pump resembles it.
scope:
  code: Both forms against the published curves, scaling with speed, start from rest
  calculation: No refinement of the time step recorded
  validation: No measurement of a pump in a plant compared yet
none:
  calculation: No refinement of the time step has been recorded. The pump has no division in space, so only the error in time is left. For a trip, repeat the run with a tenfold smaller solver tolerance and compare speed and flow.
  validation: The curves of the sets come from measurements. A trip or a start of a real pump has not been compared yet.
checks:
- kind: code
  what: "Relative head of the sets Semiscale and LOFT, all four quadrants, homologous form"
  reference: Published curves [TRACE2007]
  test: TRANSFORMTest.Fluid.Machines.PumpSets_SemiscaleLOFT
  vars: ["unitTests.x[1]", "unitTests.x[5]"]
  unit: of the rated head
  page: turbopump-homologous
- kind: code
  what: "The same: relative torque, density 1.25 times the rated one"
  reference: Published curves [TRACE2007]
  test: TRANSFORMTest.Fluid.Machines.PumpSets_SemiscaleLOFT
  vars: ["unitTests.x[2]", "unitTests.x[6]"]
  unit: of the rated torque
  page: turbopump-homologous
- kind: code
  what: "The same: head and torque of TurboPump"
  reference: Published curves [TRACE2007]
  test: TRANSFORMTest.Fluid.Machines.PumpSets_SemiscaleLOFT
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[7]", "unitTests.x[8]"]
  unit: of the rated value
  page: turbopump-homologous
  note: "Limit of the rated point. At the other points it is 0.005 for the head and 0.008 for the torque."
- kind: code
  what: "Relative head and torque of the sets Bingham and Westinghouse, both forms"
  reference: Published curves [TRACE2007]
  test: TRANSFORMTest.Fluid.Machines.PumpSets_BinghamWestinghouse
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  unit: of the rated value
  page: turbopump-homologous
  note: "Limit of the rated point. At the other points it is 0.005 for the head and 0.008 for the torque."
- kind: code
  what: "Head and torque of the sets Mixed and Axial at the rated point, both forms"
  reference: Rated point, density 1.25 times the rated one
  test: TRANSFORMTest.Fluid.Machines.PumpSets_MixedAxial
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  unit: of the rated value
  page: turbopump-homologous
- kind: code
  what: "Pressure rise with speed and flow together at 0.7 to 1.2 times the rated values, both models"
  reference: Affinity law, square of the speed
  test: TRANSFORMTest.Fluid.Machines.TurboPump_DefaultSpeed
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: turbopump-homologous
- kind: code
  what: "The same: shaft torque"
  reference: Affinity law, square of the speed
  test: TRANSFORMTest.Fluid.Machines.TurboPump_DefaultSpeed
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: turbopump-homologous
- kind: code
  level: system
  what: "Flow from rest to the rated speed in 5 s, in a loop with an orifice, both models. Up to 21.8 kg/s"
  reference: Affinity law and a point of the published set by hand
  test: TRANSFORMTest.Fluid.Machines.TurboPump_StartFromRest
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  unit: kg/s
  page: turbopump-homologous
- kind: code
  level: system
  what: "The same: shaft torque, up to 23.1 N·m"
  reference: Affinity law and a point of the published set by hand
  test: TRANSFORMTest.Fluid.Machines.TurboPump_StartFromRest
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  unit: N·m
  page: turbopump-homologous
not_covered: |
  - Measurements of a trip, a start or reverse flow of a real pump.
  - The published values of the sets `Mixed` and `Axial` away from the rated point.
  - The curves between their points.
  - `Bingham` without flow in reverse rotation: the relative head is -0.1 in the set and 0 in the source.
  - A volume (`V` above 0) with balances that start in steady state.
references:
- {key: Wylie1978, text: "E. B. Wylie, V. L. Streeter. *Fluid Transients.* McGraw-Hill, 1978. Radial, mixed and axial pumps."}
- {key: TRACE2007, text: "*TRACE V5.0 User's Manual, Volume 2: Modeling Guidelines.* U.S. Nuclear Regulatory Commission, 2007. Pump curves, Figures 2-51 to 2-67. [ML071720510](https://www.nrc.gov/docs/ML0717/ML071720510.pdf)"}
---
## Choosing

| Case | Class |
| --- | --- |
| Your curves are homologous, with eight tables each for head and torque | `TurboPump_homologouscurves` |
| Your curves are in the Suter form, with one table each over an angle | `TurboPump` |

For a new model use the [four-quadrant pump](Pump_FourQuadrant.html). It covers the same quadrants, joins your own pump curve to the reference set, and can hold a set point, inertia and friction. The two pumps of this page follow the published tables only.

## Equations

Speed $\omega$, volume flow $\dot V$, head $H$, torque $\tau$ and density $\rho$ at `port_a` are divided by their rated values (index R):

$$\alpha = \frac{\omega}{\omega_R}, \quad v = \frac{\dot V}{\dot V_R}, \quad h = \frac{H}{H_R}, \quad \beta = \frac{\tau}{\tau_R}, \quad \gamma = \frac{\rho}{\rho_R}$$

Homologous form, with the larger one of speed and flow in the denominator:

$$\frac{h}{\alpha^2} = \frac{H_A(v/\alpha)}{h_{CCF}}, \quad \frac{\beta}{\alpha^2} = \gamma\, \frac{B_A(v/\alpha)}{t_{CCF}} \qquad \text{for } |v| < |\alpha|$$

$$\frac{h}{v^2} = \frac{H_V(\alpha/v)}{h_{CCF}}, \quad \frac{\beta}{v^2} = \gamma\, \frac{B_V(\alpha/v)}{t_{CCF}} \qquad \text{for } |v| \ge |\alpha|$$

Suter form [Wylie1978]:

$$\frac{h}{\alpha^2 + v^2} = \frac{W_H(\theta)}{h_{CCF}}, \quad \frac{\beta}{\alpha^2 + v^2} = \gamma\, \frac{W_B(\theta)}{t_{CCF}}, \qquad \theta = \pi + \operatorname{atan2}(v, \alpha)$$

$h_{CCF}$ and $t_{CCF}$ belong to the set. They are the values of its curves at the rated point, for the Suter form twice these values, because $\alpha^2 + v^2 = 2$ there. At rest, without speed and flow, head and torque are zero. The rated torque follows from the rated efficiency:

$$\tau_R = \frac{\Delta p_R\, \dot V_R}{\eta_R\, \omega_R}, \qquad p_b - p_a = \rho\, g\, H, \qquad W = \omega\, \tau$$

All shaft power $W$ goes into the fluid, except near zero flow in a pump without a volume.

## Assumptions and limits

- **Another pump.** Set the rated point and the model takes everything else from the set. The head at zero flow and the efficiency at part load are not those of your pump.
- **Two forms, one set of data.** Between their points the forms differ, because the tables are coarse. For `LOFT` and `Bingham` the difference reaches 0.06 of the rated head and 0.16 of the rated torque, for `Westinghouse` 0.11 and 0.28.
- **`Westinghouse`** has only end points for forward flow through a pump that turns backward. Do not use it there.
- **Near zero flow without a volume.** With `V = 0` and a flow below `m_flow_small`, the outlet temperature is not physical. `W_lost` reports the power that the flow does not carry away.
- **Liquids.** The density at `port_a` stands for the whole pump. For gases use a compressor model.
- **No inertia, friction or cavitation.** Connect the inertia and the friction to `shaft`.

## Use

### Tables of the homologous form

{{figure homologous-tables | Set Radial. Every eighth of the map has its own table for the head (H) and for the torque (B). The marked field holds the point of the sliders.}}

### Data

- Give `dp_nominal`, `m_flow_nominal`, `d_nominal`, `omega_nominal` in rad/s and `eta_nominal`. All must be above 0. By default the first three follow the start values, which give no flow and no pressure rise.
- Choose the set in `HomoSet`, or in `NonDimCurve` for `TurboPump`. For the first three take the nearest specific speed $N \sqrt{\dot V}/H^{3/4}$, with rpm, m³/s and m:

| Set | Pump | Source |
| --- | --- | --- |
| `Radial` (default) | Specific speed 35 | [Wylie1978] |
| `Mixed` | Specific speed 147 | [Wylie1978] |
| `Axial` | Specific speed 261 | [Wylie1978] |
| `Semiscale`, `LOFT` | Pumps of two test facilities | [TRACE2007] |
| `Bingham`, `Westinghouse` | Reactor coolant pumps | [TRACE2007] |

### Connections

- The speed always follows `shaft`. For a trip, fix the start speed in the inertia and set the torque of the motor to zero.
- With `nParallel` pumps the flows at the ports are those of all pumps, but `shaft` is that of one.
- With `V` above 0 the pressure at `port_b` is that of the fluid inside: put a resistance or a pipe between the pump and a volume.

## Example

A pump drives water through a resistance between two boundaries of equal pressure. After 5 s the torque of its motor falls to zero.

{{code turbo-pump.mo}}

At 15 s, 10 s after the trip, the pump still turns at 52 % of its speed and delivers 130 kg/s of the 250 kg/s. By hand: head and torque fall with the square of the speed, so $\omega = \omega_R/(1 + t/T)$ with $T = J \omega_R/\tau_R$ = 10.9 s, which gives 52 % too.
