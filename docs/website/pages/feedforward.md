---
title: Pump speed and valve opening for a wanted flow
class: TRANSFORM.Controls.FeedForward.getRPM_centrifugalPump
kind: component
summary: These two models turn the calculation of a pump and of a valve around. They give the speed or the opening that a wanted flow needs, from the data of the device and the pressure difference. The result serves as a feed forward signal, so that a controller only has to correct the rest.
limit: The result is as good as the data and the pressure difference you give. It has no limits, so an opening above 1 or a speed above the highest one of the pump comes out without a message.
scope:
  code: Opening and speed against the equations solved outside Modelica
  calculation: Not applicable
  validation: No measurement compared yet
none:
  validation: No measurement of a pump or valve has been compared yet. Compare the calculated speed or opening with operating points of your device.
not_applicable:
  calculation: The models solve one equation. Nothing is divided in space or time.
checks:
- kind: code
  what: "Speed of a pump with four points of its head curve, flow from 4 to 18 kg/s and pressure rise from 1 to 3 bar"
  reference: Parabola of least squares and affinity laws, solved for the speed outside Modelica
  test: TRANSFORMTest.Controls.FeedForward_Inverse
  vars: ["unitTests.x[3]"]
  page: pid-controllers
- kind: code
  what: "Speed of a second pump with `explicitCalculation = false`"
  reference: The same equations, solved outside Modelica
  test: TRANSFORMTest.Controls.FeedForward_Inverse
  vars: ["unitTests.x[4]"]
  page: pid-controllers
- kind: code
  what: "Opening of a valve with a linear characteristic, pressure drop from 1.5 times to a quarter of the nominal one"
  reference: Valve equation, solved outside Modelica
  test: TRANSFORMTest.Controls.FeedForward_Inverse
  vars: ["unitTests.x[1]"]
  page: pid-controllers
- kind: code
  what: "Opening of a valve with a quadratic characteristic and a Kv value, flow in the opposite direction, `b` = 1e-9"
  reference: Valve equation with the conversion of Kv in `Modelica.Fluid`
  test: TRANSFORMTest.Controls.FeedForward_Inverse
  vars: ["unitTests.x[2]"]
  page: pid-controllers
- kind: code
  what: "Speed of a third pump with `explicitCalculation = false`, from rest without flow and pressure rise"
  reference: "The same equations, solved outside Modelica"
  test: TRANSFORMTest.Controls.FeedForward_Inverse
  vars: ["unitTests.x[6]"]
  page: pid-controllers
- kind: code
  what: "Opening found from the flow of a `ValveIncompressible` with a Cv value, opening from 0.35 to 0.95, `b` = 1e-9"
  reference: "Opening given to the valve"
  test: TRANSFORMTest.Controls.FeedForward_Inverse
  vars: ["unitTests.x[5]"]
  page: pid-controllers
not_covered: |
  - A flow coefficient given as Av.
  - A valve near zero pressure drop.
  - The use together with a controller.
---
## Choosing

| Case | Class |
| --- | --- |
| Speed of a centrifugal pump in rpm | `getRPM_centrifugalPump` |
| Opening of a valve for liquids | `getOpening_ValveIncompressible` |

## Equations

### Pump speed

A parabola is fitted to the head curve by least squares, with the head $H$ (`head_nom`) over the volume flow $q$ (`q_nom`) at the speed $N_{nom}$ (`omega_RPM_nom`):

$$g\,H = A\,q^2 + B\,q + C$$

The affinity laws move it to the speed $N$. With the wanted mass flow $\dot m$ (`m_flow_ref`), the density $\rho$ (`d_inlet`) and the pressure rise $\Delta p$ (`dp`), the model solves for $N$ and takes the larger of the two solutions, if the fitted head at zero flow is positive:

$$\frac{\Delta p}{\rho} = A \left(\frac{\dot m}{\rho}\right)^2 + B\, \frac{\dot m}{\rho}\, \frac{N}{N_{nom}} + C \left(\frac{N}{N_{nom}}\right)^2$$

### Valve opening

With the characteristic $f$ of the valve, its flow coefficient $A_v$ and the density $\rho$ (`d`), the model solves for the opening $o$:

$$\dot m = f(o)\, A_v \sqrt{\rho\, \Delta p_{nom}}\; \frac{z}{\sqrt{|z| + b}}, \qquad z = \frac{\Delta p}{\Delta p_{nom}}$$

For $z$ much larger than $b$ this is $\dot m = f(o)\, A_v \sqrt{\rho\, \Delta p}$. The small number $b$ (`b`, 0.01 by default) keeps the root smooth near zero.

## Assumptions and limits

- **Steady state.** Inertia of the pump, a slow valve and the filling of volumes are not included.
- **Head curve as a parabola.** With more than three points it does not pass through all of them. With fewer than three different flows the parabola is not determined: the speed means nothing, and a warning says so.
- **Small pressure drop over the valve.** The factor $f(o)$ is too large by $\sqrt{1 + b/|z|}$. For a linear valve the opening is then 0.5 % too large at the nominal pressure drop, 5 % at a tenth of it and 41 % at a hundredth. Set `b` smaller if you need this range. At a pressure drop of 0 no opening is determined, and the run fails.
- **No speed exists** for some points with a negative pressure rise. The run then stops with a message.
- **Liquids.** The density at the inlet stands for the whole device. Boiling and choked flow in a valve are not included.

## Use

{{figure speed-for-flow | The pump of the example. The model finds the speed at which the head curve passes through the wanted point.}}

### Inputs

- Set the inputs `m_flow_ref`, `dp` and the density as modifiers of the component. They may change with time.
- For `dp`, give the difference that belongs to the wanted flow, in Pa: for a pump the rise, for example that of the static height plus the loss at that flow; for a valve the drop, with the same sign as the flow. The present `dp` of the pump belongs to the present flow. Using it makes the speed depend on the state of the circuit, and the loop may swing.
- The flow is that of one pump. For pumps in parallel, divide the total flow by their number.

### Data

- Always give `q_nom`, `head_nom` and `omega_RPM_nom`, with a point at zero flow and points on both sides of your operating range. The defaults belong to a small pump of 1 kg/s.
- For the valve use the data and the `valveCharacteristic` of the [control valve](../../Fluid/Valves/ValveIncompressible.html). `CvData` chooses between `Av`, `Kv`, `Cv` and the nominal point.
- With the nominal point (default), `m_flow_nom` is the flow of the **fully open** valve at `dp_nom`. If the valve has an `opening_nominal` below 1, this is more than its nominal flow. With the default `m_flow_nom = 0` the valve passes nothing and the run fails.

### Together with a controller

Give a [`LimPID`](../LimPID.html) the calculated value as feed forward. It adds its correction and limits the sum:

```
TRANSFORM.Controls.LimPID control(with_FF=true, yMax=1, yMin=0, k=0.02, Ti=5,
  controllerType=Modelica.Blocks.Types.SimpleController.PI);
equation
  connect(opening.y, control.u_ff);
```

## Example

A pump lifts water into a tank at a pressure 1 bar higher, through a line that loses 2 bar at 50 kg/s. The speed is calculated for a flow of 50 kg/s, and of 30 kg/s after 10 s.

{{code feedforward.mo}}

The speed is 1455 rpm and then 1051 rpm. The pump delivers 50.2 and 30.1 kg/s. The small differences remain because the pump draws a smooth curve through its four points, and the model fits a parabola to them.
