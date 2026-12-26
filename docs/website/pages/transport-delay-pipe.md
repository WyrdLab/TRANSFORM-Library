---
title: Pipe with transport delay
class: TRANSFORM.Fluid.Pipes.TransportDelayPipe
kind: component
summary: This model calculates when a change of temperature or composition at one end of a pipe arrives at the other end. The change travels with the flow and keeps its shape, in both directions of flow. The model also gives the pressure drop by friction, loss coefficients and height.
limit: The fluid exchanges no heat with a wall. Friction and static head follow the entering fluid at once, before that fluid has filled the pipe.
scope:
  code: Arrival in a flow that turns four times, static head
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
checks:
- kind: code
  what: "Specific enthalpy and trace substance that leave at both ends while the flow turns four times and the inlet values change with time"
  reference: 4000 water particles followed through the pipe, calculated outside Modelica
  test: TRANSFORMTest.Fluid.Pipes.TransportDelay_Reversal
  result: "Within 0.1 % in Dymola, except in the last 0.2 s before a front arrives, where Dymola smooths it. OpenModelica gives the value of the step before."
  page: pipe-energy-work
- kind: code
  what: Static head while gravity doubles
  reference: "$\\rho g \\Delta z$ by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_DymolaOnly
  vars: ["unitTests.x[1]"]
  scale: 100
  unit: "%"
  page: gravity
none:
  calculation: No refinement of the time step has been recorded. The pipe is not divided in space. To check a run, repeat it with a tenfold smaller solver tolerance and shorter output steps.
  validation: No measurement of a traveling change has been compared yet. A real front is smeared by mixing and by the heat stored in the wall. This model leaves out both.
not_covered: |
  - The loss coefficients. Friction is only compared by hand, in the example below.
  - Mixtures of several substances.
  - Gas with a density that changes along the pipe.
references:
- {key: Swamee1976, text: "P. K. Swamee, A. K. Jain. *Explicit equations for pipe-flow problems.* Journal of the Hydraulics Division, ASCE 102(5), 657-664, 1976."}
---
## Equations

### Transport

The fluid moves as a plug through the pipe of length $L$ and cross section $A$. The number of pipe volumes that have passed, $x$, follows from the mass flow rate $\dot m$:

$$\frac{dx}{dt} = \frac{\dot m}{\rho\, A\, L}$$

$\rho$ is the density of the entering fluid. What enters at time $t_0$ leaves at the time $t$ for which $x$ has changed by 1. For a constant flow of constant density the delay is

$$t - t_0 = \frac{\rho\, A\, L}{\lvert\dot m\rvert}$$

The specific enthalpy, the composition and the trace substances are transported in this way. If the flow turns around, fluid that is still in the pipe leaves again where it came in.

### Pressure

$$p_a - p_b = f\,\frac{L}{D}\,\frac{\rho\, v \lvert v\rvert}{2} + K\,\frac{\rho\, v \lvert v\rvert}{2} + \rho\, g\, \Delta z$$

$v$ is the velocity, $D$ the diameter of a circle with the area $A$ and $\Delta z$ the height `dheight` of `port_b` above `port_a`. $K$ is `K_ab` or `K_ba`, for the two directions of flow. `dp_add_ab` and `dp_add_ba` add a loss of your own. The friction factor $f$ is that of laminar flow below a Reynolds number of 2300 and the Swamee-Jain formula [Swamee1976] above 4000, with a smooth change between them. $\rho$ and the viscosity are those of the entering fluid.

## Assumptions and limits

- **No heat exchange and no mixing.** A step at the inlet is a step at the outlet.
- **Friction and height use the entering fluid.** When hot water enters a cold pipe, the static head changes at once as if the whole pipe were hot. Do not use this model for the vertical legs of a loop that is driven by density differences.
- **The same mass flow rate at both ends,** at any time. If hot fluid of density $\rho_1$ is pushed out by cold fluid of density $\rho_2$, the enthalpy flow at the outlet is wrong by the factor $\rho_2/\rho_1$. This is 1.03 for water of 20 °C behind water of 80 °C, and much more for gases.
- **No pressure waves** and no inertia of the fluid.
- **Round pipes.** For another cross section the friction is wrong, because the model takes the diameter of a circle of the same area.

## Use

### Which pipe

| Case | Model |
| --- | --- |
| Long pipe without heat loss, where the arrival of a change matters | `TransportDelayPipe` |
| Heat through a wall, heating, boiling, or flow driven by density differences | [`GenericPipe_MultiTransferSurface`](GenericPipe_MultiTransferSurface.html) |

### Connections

Set `Medium` first, because the default is not a complete medium. Both ends give the flow. Connect them to something that gives the pressure: a volume, a tank, a pressure boundary or a pipe end with `exposeState = true`. A flow source also works at one end.

### Start

{{figure delay-start | Water in a pipe of 10 m and 20 mm. The inlet is at 20 °C and steps to 40 °C at 10 s. The figure solves the equations of the model with constant density and heat capacity.}}

The pipe has no start values. At the start, its specific enthalpy and composition change linearly from what arrives at `port_a` to what the component at `port_b` would send back. The outlet therefore begins with the temperature **behind** the pipe and reaches that of the inlet only after one delay. For a pipe that starts at one temperature, give the components at both ends this temperature.

### Reading the result

- `port_b.h_outflow` is the specific enthalpy that leaves in forward flow, and `port_a.h_outflow` the one in reverse flow.
- `tau` is the delay at the present velocity, for forward flow only. It is not the true delay while the flow changes, and it stops growing below 1 mm/s.

## Example

Water flows at 0.1 kg/s through a pipe of 10 m and 20 mm. After 10 s the inlet steps from 20 to 40 °C. Copy the model into a new file and run it.

{{code transport-delay-pipe.mo}}

The outlet steps to 40 °C at 41.2 s. By hand, the delay is 992.3 kg/m³ · 3.142 · 10⁻⁴ m² · 10 m / 0.1 kg/s = 31.2 s. The pressure drop falls from 938 to 849 Pa at 10 s, when the warm water enters, and not while it fills the pipe.

## Implementation

- **Transport:** the Modelica operator `spatialDistribution` keeps the profile, separately for the enthalpy and each substance.
- **Output steps:** in OpenModelica the outlet value is that of one step before, of the output or of the solver. Keep the output step short compared with the delay.
- **Flow that turns:** in OpenModelica 1.27 the run can stop when the flow turns after it has flushed the pipe many times, or near rest. Just after a turn, the value that leaves at a port can also be wrong by orders of magnitude at a single output point, while the run goes on correctly. Both come from OpenModelica's operator and depend on the tolerance; another one, such as 1e-8, can help. Or use Dymola or a [`GenericPipe_MultiTransferSurface`](GenericPipe_MultiTransferSurface.html) with many volumes for such a case.
- **Near zero flow** the model blends the properties of the fluids at the two ends, within `m_flow_smooth` (0.001 kg/s) of zero. Reduce it if your normal flow is that small.
