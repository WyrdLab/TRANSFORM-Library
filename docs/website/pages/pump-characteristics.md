---
title: Pump characteristics, head from flow
class: TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Models.Head.PerformanceCurve
kind: correlation
summary: These models give head, efficiency and shaft power of one centrifugal pump from its volume flow. They hold the curves of the data sheet and scale them to other speeds and impeller diameters with the affinity laws. You choose them inside Pump and Pump_wShaft.
limit: For forward flow at more than 5 % of the nominal speed. Beyond its first and last point a curve goes on without a warning, and not as that of your pump.
scope:
  code: Head, power and efficiency curves, affinity laws, flow past the curve
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate formulas. Nothing is divided in space or time.
none:
  validation: The curves pass through the points that you give, and between and beyond these points no measurement has been compared yet. Compare the curves with points of the data sheet that you did not enter.
checks:
- kind: code
  what: "Spline curve Math.PerformanceCurve over the values 10, 8 and 1, as a share of 10: relative speed from 0.9 to -0.2, smoothed below 0.2, also beyond the points"
  reference: Cubic, calculated outside Modelica
  test: TRANSFORMTest.Math.RegFun3_PerformanceCurve
  vars: ["unitTests.x[8]"]
  relative_to: 10
  unit: "%"
  page: mathematical-functions
- kind: code
  what: "Shaft power of Pump with Head.PerformanceCurve and Power.PerformanceCurve at 80 % speed, flows from 0.1 to 1.4 of the similar flow"
  reference: Curves and affinity laws, calculated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_DefaultPower
  vars: ["unitTests.x[1]"]
  page: pump-power-curves
- kind: code
  what: "Efficiency from Efficiency.QuadraticCurve with its default points"
  reference: Quadratic through the three points by hand
  test: TRANSFORMTest.Fluid.Machines.Pump_DefaultPower
  vars: ["unitTests.x[5]"]
  page: pump-efficiency-curves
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
  page: pump-power-curves
- kind: code
  what: "Power with useDensityScaling over the power without it, water from 20 to 80 °C: deviation from the density ratio"
  reference: Density over nominal density
  test: TRANSFORMTest.Fluid.Machines.Pump_PowerCurveOptions
  vars: ["unitTests.x[3]"]
  unit: "%"
  scale: 100
  page: pump-power-curves
- kind: code
  what: "Flow of Pump with Head.PerformanceCurve past the ends of the curve while the speed falls to zero, against 12 m and with 9 m of head. Flows up to 50 l/s"
  reference: Straight line and flow resistance, calculated outside the library
  test: TRANSFORMTest.Fluid.Machines.Pump_FlowPastCurve
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  unit: l/s
  page: pump-flow-curve-check-valve
- kind: code
  what: "Flow of Pump with Head.Quadratic at nominal speed, half speed and at rest, 0.5 bar against a pump of 2 bar, also with a 1.2 times larger impeller"
  reference: Affinity laws and flow resistance by hand
  test: TRANSFORMTest.Fluid.Machines.Pump_ZeroSpeed
  vars: ["unitTests.x[2]", "unitTests.x[5]"]
  page: pump-flow-curve-check-valve
- kind: code
  what: "`Efficiency.QuadraticCurve` while speed and flow fall together to zero, with a constant flow driven through a pump that slows down, and with speed and flow both backwards"
  reference: Affinity laws and the parabola through three points, by hand
  test: TRANSFORMTest.Fluid.Machines.PumpEfficiency_LowSpeed
  vars: ["unitTests.x[1]", "unitTests.x[4]", "unitTests.x[5]"]
  page: pump-efficiency-curves
not_covered: |
  - Measurements of a real pump.
  - A head curve that first rises with flow.
  - `power_quadraticCurve` against an outside reference.
---
## Choosing

| You have | Class |
| --- | --- |
| Points of head over flow | `Head.PerformanceCurve` |
| The nominal point and the head at zero flow | `Head.Quadratic` |
| Three points of efficiency | `Efficiency.QuadraticCurve` |
| One efficiency | `Efficiency.Constant` |
| Points of shaft power over flow | `Power.PerformanceCurve` |
| One shaft power at all flows and speeds | `Power.Constant` |
| A pump model of your own and three points of power | `power_quadraticCurve` |
| A pump model of your own that needs the head or the flow past the ends of a curve | `headPastEnds`, to add to the head of the straight line; `flowPastEnds`, the flow itself |

`Functions.PerformanceCurve` and `Functions.PerformanceCurve_der` are the old names of the functions in `TRANSFORM.Math` and will be removed.

`Pump_Controlled` and `Pump_Mechanical` need the flow from the head. Their curves are in `Machines.BaseClasses.PumpCharacteristics`, see [their page](../../../../Machines/Pump_Controlled.html).

## Equations

With $n = N/N_{nom}$ and $d = D/D_{nom}$, for a pump of similar shape:

$$H = n^2 d^{\,2}\, f_H(\dot V'), \qquad W = n^3 d^{\,5}\, f_W(\dot V'), \qquad \eta = f_\eta(\dot V'), \qquad \dot V' = \frac{\dot V}{n\, d^{\,3}}$$

With `impellerScaling = Trimmed` the exponent 3 of $d$ in $\dot V'$ becomes 1, and the 5 becomes 3.

- **`PerformanceCurve`.** $f$ is a piecewise cubic through your points. When the points only rise or only fall, the curve between them does so too.
- **Past the ends of a head curve.** With $x$ the head and $y$ the flow past the end, both positive, $s$ the flow gained per head lost there at the speed of the pump, and $k$ the resistance of the pump:

$$x = \frac{y}{s} + k \max(0,\ y - a)^2, \qquad a = \frac{1}{2ks}, \qquad k = \frac{H_1 - H_2}{\dot V_2^2 - \dot V_1^2}\, d^{-4}$$

  $(\dot V_1, H_1)$ and $(\dot V_2, H_2)$ are the first and the last point. With `Trimmed` $d^{-4}$ becomes 1. If the curve begins above zero flow, $a$ is there at least the first flow, so that the straight line goes on to zero flow.

- **`Head.Quadratic`.** $H_0$ is the head at zero flow. The curve needs no division by the speed:

$$H = H_0\, n |n|\, d^{\,2} - k\, \frac{\dot V |\dot V|}{d^{\,4}}, \qquad k = \frac{H_0 - H_{nom}}{\dot V_{nom}^2}$$

  With `Trimmed` the exponent 4 becomes 0. $H_0$ must be above $H_{nom}$. Below `V_flow_small`, 1 % of the nominal flow, the second term becomes linear in the flow.

- **`Efficiency.QuadraticCurve`.** $f_\eta$ is the quadratic through three points. The efficiency is kept between 0 and 1. With `useSpeedScaling = false` it is read without the division by $n$ and without these limits.
- **`Power.PerformanceCurve`.** With `useDensityScaling = true`, $W$ is also multiplied by $\rho/\rho_{nom}$, with the density of the fluid in the pump.

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Flow, `Head.PerformanceCurve` | First to last point | A straight line, further away a flow resistance |
| Flow, `Power.PerformanceCurve` | First to last point | A straight line with the slope at the end |
| Flow, `Efficiency.QuadraticCurve` | First to last point | The value at the end. With the default points this is 0 at zero flow, and the pump stops the run with a message |
| Flow, `power_quadraticCurve` | First to last point | The tangent at the end, never below 0 |
| Speed, spline curves | Above 5 % of nominal | The curve is not read at the similar flow. At zero speed the pump is a flow resistance in both directions |
| Speed, `Head.Quadratic` | All | At zero speed a resistance in both directions |
| Impeller trimmed | Small cuts | The law is an approximation. Use the curve for the trimmed diameter |

- **Curves that do not fit together.** The efficiency follows from head and power. `Power.PerformanceCurve` with its default points fits the default head curve only. With `Head.Quadratic` it gives an efficiency of up to 1.02.
- **Highest efficiency.** A warning appears when the quadratic rises above 1 between its points.

## Use

### Speed and impeller diameter

{{figure affinity-laws | Default curve of Head.PerformanceCurve. Similar is a larger or smaller pump of the same shape, Trimmed the same pump with its impeller cut down.}}

### Data

- Enter volume flow in m³/s, head in m and shaft power in W, of one pump at nominal speed and diameter. The flow must rise from point to point.
- Give points over the whole range of flow that the pump will see in normal running.
- The default points are not those of a real pump. The nominal point is the only one that follows from your data.

| Class | Default points at 0, 1 and 1.5 times the nominal flow |
| --- | --- |
| `Head.PerformanceCurve` | 2, 1 and 0 times the nominal head |
| `Efficiency.QuadraticCurve` | 0, 1 and 0.75 |
| `Power.PerformanceCurve` | 1.5, 1 and 0.75 times the nominal hydraulic power |

- `Efficiency.Constant` is 1 and `Power.Constant` is 0 W unless you set them.
- Set `useDensityScaling = true` when the density of the fluid changes.

## Example

The same data sheet in `Pump` and in `Pump_Controlled`, both at 80 % of the nominal speed against 1.5 bar. The curves of `Pump_Controlled` take the points in rising order of head.

{{code pump-characteristics.mo}}

`Pump` delivers 51.0 kg/s and takes 10.13 kW. `Pump_Controlled` delivers 51.4 kg/s and takes 10.14 kW. Both curves pass through the same points, but between them a smooth curve of head over flow differs a little from one of flow over head.
