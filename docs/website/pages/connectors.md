---
title: Connectors
class: TRANSFORM.Fluid.Interfaces.FluidPort_Flow
kind: component
summary: Connectors are the ports of the components. There are ports for fluid, heat, trace substances and electrical power, each in two looks that show what the component sets there.
limit: The look is a guide and not a check. A tool connects any two ports of the same kind, also where the model then cannot be solved.
scope:
  code: Mixing and signs at connections of fluid, heat and electrical power
none:
not_applicable:
  calculation: A connection is a balance. Nothing is divided in space or time.
  validation: A connection is a balance of mass and energy. There is nothing to measure.
checks:
- kind: code
  what: "Fluid: specific enthalpy where streams of water join in one connection: two streams that stop, with equal states, and flow back, and three streams that keep flowing"
  reference: Balance of mass and energy, by hand
  test: TRANSFORMTest.Fluid.Sensors.Sensors_ZeroFlow
  vars: ["unitTests.x[4]", "unitTests.x[7]"]
  page: utilities-and-sensors
- kind: code
  what: "Fluid: trace substance where three streams join in one connection"
  reference: Balance of the substance, by hand
  test: TRANSFORMTest.Fluid.Sensors.Sensors_ZeroFlow
  vars: ["unitTests.x[8]"]
  page: utilities-and-sensors
- kind: code
  what: "Heat: heat flow at two of three given temperatures. One of them is joined to the other two, each through a resistance; its heat flow turns"
  reference: Temperature difference over resistance, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.Sensors_HeatAndTemperature
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: utilities-and-sensors
- kind: code
  what: "Electrical power: power at a boundary that is connected to four units and a load"
  reference: Power balance, by hand
  test: TRANSFORMTest.Electrical.PowerSource_ParallelUnits
  vars: ["unitTests.x[1]"]
  page: generators
not_covered: |
  - The connection of ports for trace substances (`MolePort`).
  - The look of the ports of each component.
---
## Choosing

| Connection | Component sets the state: white center | Component sets the flow: filled |
| --- | --- | --- |
| Fluid, blue circle | `FluidPort_State`: pressure `p` | `FluidPort_Flow`: mass flow `m_flow` |
| Heat, red square | `HeatPort_State`: temperature `T` | `HeatPort_Flow`: heat flow `Q_flow` |
| Trace substances, green square | `MolePort_State`: concentration `C` | `MolePort_Flow`: molar flow `n_flow` |
| Electrical power, red circle | `ElectricalPowerPort_State`: frequency `f` | `ElectricalPowerPort_Flow`: power `W` |

`FluidPorts_State`, `HeatPorts_Flow` and the other names with `Ports` have the same variables and a long icon for several connections. `FluidPort`, `HeatPort`, `MolePort` and `ElectricalPowerPort` have no icon; do not use them in a model. The packages `Records` hold groups of parameters that components of the library extend.

## Equations

At a connection the states are equal and the flows add up to zero:

$$p_1 = p_2 = \dots = p_n, \qquad \sum_{i=1}^{n} \dot m_i = 0$$

The same holds for $T$ and $\dot Q$, $C$ and $\dot n$, and $f$ and $W$. Storage and losses belong to the components, not to the connection.

**Every flow is positive into the component** that owns the port. At a pipe, `port_a.m_flow` is positive when fluid enters there, and `port_b.m_flow` is negative when fluid leaves there. A heater that gives off 10 W has `port.Q_flow = -10`, and a generator that supplies power has a negative `W`.

### What the fluid carries

A fluid port also has the specific enthalpy `h_outflow`, the mass fractions `Xi_outflow` and the trace substances `C_outflow`, per kilogram of fluid. They belong to the fluid that **would leave** the component through this port, also while fluid enters.

| Wanted | Read |
| --- | --- |
| The fluid that enters, or would enter | `inStream(port.h_outflow)` |
| The fluid that passes, in either direction | `actualStream(port.h_outflow)` |
| Energy that enters with the fluid, in W | `port.m_flow*actualStream(port.h_outflow)` |

`inStream` answers for the port that asks. If the other ports of the connection supply several streams $j$, it gives their mixture, without the fluid of the asking port:

$$h_{mix} = \frac{\sum \dot m_j\, h_j}{\sum \dot m_j}$$

## Assumptions and limits

- **Pressure without velocity.** `p` is the thermodynamic pressure. The connection does not carry kinetic energy, and joins two cross sections of any size without a loss. Use a [fitting](../FittingsAndResistances/SharpEdgedAdaptor.html) for the loss.
- **Mixing is perfect and without storage.** At a connection of three or more ports without flow the mixture is not defined.
- **One fluid.** Connected ports need the same `Medium`.
- **Trace substances at a `MolePort`** are counted in mol/m³ and mol/s and have no names. Element `i` must be the same substance on both sides, and `nC` the same number. A connection makes the concentrations equal; for a jump between a fluid and a wall place `SolubilityInterface` in between and set its coefficients. With the default values the concentrations stay equal.
- **Electrical power** has a frequency and an active power only: no voltage, current, phase or reactive power.

## Use

### Which port to which

{{figure port-looks | Two components and their ports. Choose what each one sets.}}

- **White to filled** is the recommended connection. Volumes and most tanks are white. Resistances and valves are filled. `Thermocline` is filled because it sets the flows of its ports.
- **White to white:** two fixed values, such as two pressure boundaries, do not translate. Two volumes share one pressure. With different fixed start pressures the run stops at the start; with free ones the tool drops one of the two. Put a resistance between them.
- **Filled to filled:** two resistances in a row work. The pressure between them is calculated from the balance of the flows. Two fixed flows do not translate.
- **Pipes can switch.** `exposeState_a` and `exposeState_b` choose what the ends of a pipe set. The pipe draws a white oval behind the port while the switch is on.
- **Every group of connected ports needs one side that sets the state,** at least on the far side of a resistance.

### Which sign, which temperature

{{figure port-signs | Two components without storage in the middle of a line. Hot water comes from the left and cold water from the right.}}

Reading `port.h_outflow` where `inStream` or `actualStream` is meant gives the enthalpy of the wrong side while fluid enters. There is no message. `actualStream` jumps when the flow turns. Multiply it by the flow, or use it for display only.

### Ports of the Modelica Standard Library

Fluid and heat ports also connect to the ports of `Modelica.Fluid` and `Modelica.Thermal`. Those have two looks as well, but there the look marks the design direction: `port_a` is filled and `port_b` has a white center. It says nothing about state and flow.

### An own component

Extend no class: declare the ports with the look that fits your equations, and write one balance for mass, energy and each substance. For each port there must be an equation for `h_outflow`, `Xi_outflow` and `C_outflow`. For ports in an array write the size yourself, such as `FluidPorts_State ports[3]`.

## Example

The first model is a component with two fluid ports. The second one uses it between hot water at 3 bar and cold water at 2 bar. Copy both into one file and run `OwnComponent`.

{{code connectors.mo}}

`loss.port_a.m_flow` is 10 kg/s and `loss.port_b.m_flow` is -10 kg/s. `T_enters` is 80 °C. `T_outflow`, read without `actualStream`, is 20 °C, although the water that passes is hot.
