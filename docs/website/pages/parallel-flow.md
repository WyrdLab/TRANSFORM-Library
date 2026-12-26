---
title: Link to one of several equal streams
class: TRANSFORM.Fluid.Pipes.parallelFlow
kind: component
summary: This link joins a total flow to one of several equal parallel flows. With one link at each end, a component that is modeled once stands for all of them.
limit: Place a link at both ends of the component. With one link only, a circuit loses or gains fluid at the link, and there is no message.
scope:
  code: Flow of 3.5 streams in both directions, trace substance in one
  validation: No measurement needed for a balance
not_applicable:
  calculation: The link evaluates algebraic balances. Nothing is divided in space or time.
  validation: The link holds no physical correlation. It only multiplies the flow.
checks:
- kind: code
  what: "Mass flow rate of one of 3.5 equal streams, forward and backward"
  reference: Total flow over the number of streams, by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[1]"]
  page: fitting-losses
- kind: code
  what: "Trace substance behind the link, flow from the single stream to the total"
  reference: Value of the source upstream, by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[4]"]
  page: fitting-losses
not_covered: |
  - A component between two links, against several components.
  - Specific enthalpy and composition, and trace substances that flow from the total to the single stream.
---
## Equations

`port_1` carries the total flow and `port_n` one of $N$ equal streams. $N$ is `nParallel`:

$$\dot m_1 + N\,\dot m_n = 0, \qquad p_1 = p_n$$

Specific enthalpy, composition and trace substances pass without a change, in both directions. The link holds no fluid.

## Assumptions and limits

- **Equal streams.** All $N$ streams have the same flow and the same state. If one stream is closed or blocked, model it apart.
- **`nParallel` above zero.** It may be a fraction. There is no message for zero or a negative value.
- **No pressure drop** in the link. Add the loss of headers and branches as separate components.

## Use

{{figure parallel-link | Equal valves between two headers, and the model with one valve between two links.}}

- Turn `port_1` to the side of the total flow at both ends, and give both links the same `nParallel`.
- **Data of one:** the component between the links gets the size, the nominal flow and the heat of **one** stream.
- **Components with their own `nParallel`,** such as the [pipe](GenericPipe_MultiTransferSurface.html), need no links. Their ports carry the total flow. Do not set `nParallel` twice for the same streams.
- **Heat:** the heat flow at a component between the links is that of one stream. To join it to a body that sees all streams, use the heat link `HeatAndMassTransfer.BoundaryConditions.Heat.ParallelFlow` with the same `nParallel`, its `port_1` at that body.
- **Fluid volume:** the volume between the links counts once in the model. The total mass of fluid is `nParallel` times the one shown.

## Example

Four equal valves share a flow of 12 kg/s. Each is rated for 5 kg/s at a pressure drop of 1 bar. Copy the model into a new file and run it.

{{code parallel-flow.mo}}

One valve carries 3.0 kg/s and drops 0.36 bar. By hand: 1 bar · (3/5)² = 0.36 bar. Without the links, one valve would take all 12 kg/s and drop 5.8 bar.
