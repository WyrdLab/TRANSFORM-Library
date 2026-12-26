---
title: Several connections at one port
class: TRANSFORM.Fluid.FittingsAndResistances.MultiPort
kind: component
summary: This component joins several flows to one port of a volume or a pipe, at one common pressure. It has no volume and no loss. The leaving fluid has the state of the volume, whatever the other flows do.
limit: All the flows must have the same direction, into the volume or out of it. If some enter while others leave, energy and species are not conserved; a warning says so.
scope:
  code: Two streams that join and split, by hand balances
  validation: No measurement compared yet
not_applicable:
  calculation: The component solves balances without storage. Nothing is divided in space or time.
none:
  validation: No measurement has been compared. The component holds balances only and no empirical relation.
checks:
- kind: code
  what: "Mass flow rate where streams of 2 and 0.5 kg/s join, and where they split"
  reference: Mass balance by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[6]"]
  page: fitting-losses
- kind: code
  what: "Specific enthalpy after the junction where the streams join, and at the end of the second stream where they split"
  reference: Energy balance by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[7]", "unitTests.x[9]"]
  page: fitting-losses
- kind: code
  what: "Concentration of a trace substance after the junction where the streams join"
  reference: Balance by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[8]"]
  page: fitting-losses
- kind: code
  what: "Pressure of a volume that gets no flow and whose outlet is closed by a `MultiPort` without connections"
  reference: Its start pressure, which must stay
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Wye_Angles
  vars: ["unitTests.x[5]"]
  page: fitting-losses
not_covered: |
  - Fluids made of several species, and a trace substance where the flow splits.
  - The size of the error when flows oppose each other.
---
## Equations

$j$ counts the connections `ports_b`. $\dot m_j$ is the mass flow into the component there, and $\dot m_a$ that at `port_a`. The pressure is the same at all ports, and

$$\dot m_a + \sum_j \dot m_j = 0$$

The fluid that enters through `ports_b` arrives at `port_a` with the mixed specific enthalpy

$$h_{mix} = \frac{\sum_j \max(\dot m_j, 10^{-10})\, h_j}{\sum_j \max(\dot m_j, 10^{-10})}$$

$h_j$ is the specific enthalpy of the fluid that arrives there; $\dot m$ is in kg/s. Species and trace substances mix in the same way. Fluid that leaves through `ports_b` has the state of the component at `port_a`.

## Assumptions and limits

- **Opposed flows.** While fluid enters through some connections and leaves through others, the leaving fluid takes the state of the volume, but `port_a` carries only the net flow. The balance has an error. For water of 20 °C that enters with 2 kg/s, a second connection that takes 1.5 kg/s, and a volume at 60 °C, 251 kW appear from nowhere. A warning comes when the largest flow in and the largest flow out both reach $10^{-4}$ kg/s. Smaller ones break the balance too, without a warning.
- **One connection** for each element of `ports_b`. A second one stops the run with a message.
- **No connection.** With `nPorts_b = 0` the component closes the port: nothing flows.

## Use

- **When to use it.** For a volume or a pipe that offers only one port, when several components must be joined there and their flows go the same way.
- **When to use something else.** If the directions can differ, use a volume with as many ports as you need, such as the [mixing volume](../Volumes/MixingVolume.html), or a [tee](TeeJunctionVolumeLoss.html).
- **Compared with a direct connection.** Two components can also be connected to the same port of a volume. The table shows the difference.

| Flows | Direct connection | `MultiPort` |
| --- | --- | --- |
| All into the volume | Same result | Same result |
| All out of the volume | Same result | Same result |
| Opposed | Balances hold. The leaving fluid is a mixture of the entering flow and the volume. | The leaving fluid has the state of the volume. Balances do not hold. |

- **Direction of the component.** `port_a` belongs to the component with the volume. For a [pipe](../Pipes/GenericPipe_MultiTransferSurface.html), choose an end that exposes a state (`exposeState_a` or `exposeState_b`).
- **Number of connections.** `nPorts_b` counts up by itself when you draw a connection in the diagram. In text, set it.

## Example

Two streams of water, 2 kg/s at 20 °C and 0.5 kg/s at 80 °C, enter a volume of 10 liters through its only inlet.

{{code multiport.mo}}

The mixture arrives with 134.3 kJ/kg, and after 60 s the volume is at 305.17 K, which is 32.0 °C.
