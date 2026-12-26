---
title: Steam separators
class: TRANSFORM.Fluid.Volumes.Separator
kind: component
summary: These models are volumes of wet steam that take out a part of the liquid that flows in. You give the fraction that is separated. Use `MoistureSeparator` for a separator whose efficiency you know, for example behind a high-pressure turbine.
limit: In `Separator` and `Separator_2phaseOnly`, `eta_sep` counts the liquid at the steam quality of the volume, which is drier than the inflow. In steady flow they separate less than `eta_sep` says, 5.0 instead of 9.5 kg/s in the example below.
scope:
  code: Flow of the separated liquid, static head
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The volume is not divided, so only the error in time is left. In a steady state there is none.
  validation: No measurement of a separator has been compared yet. The separated fraction is input, so take it from data of your separator.
checks:
- kind: code
  what: "Flow at `port_Liquid` of all three classes, first with inflow on both sides, then with one side turned to outflow"
  reference: Fraction of the liquid that flows in, by hand
  test: TRANSFORMTest.Fluid.Volumes.Separators_TwoInflows
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: volume-energy-balance
- kind: code
  what: "Pressure at the inlet of `MoistureSeparator` above that in the middle, while gravity doubles"
  reference: "$\\rho g$ times half the height, by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Vessels
  vars: ["unitTests.x[5]"]
  scale: 100
  unit: "%"
  page: gravity
not_covered: |
  - The quality of the steam that leaves. The state of the volume hardly changes in the test.
  - `portMixed = true`.
  - A volume that dries out or fills with liquid.
  - Trace substances and heat in a separator.
references: []
---
## Choosing

| Case | Class |
| --- | --- |
| A separator of known efficiency in a steam line | `MoistureSeparator` |
| A mixed volume that loses liquid, with several connections; the steam leaves as wet as the volume is | `Separator` |
| The same, and the run has to stop when the volume is all liquid | `Separator_2phaseOnly` |
| A drum or vessel with a level | [`BoilerDrum`](BoilerDrum.html), [`Deaerator`](Deaerator.html) |

## Equations

The volume is mixed. It has balances of mass and energy like a [simple volume](SimpleVolume.html), with one more port. With the steam quality $x$ of the volume and the separated fraction $\eta$ = `eta_sep`, the flow out of `port_Liquid` is

$$\dot m_{liq} = \eta\, (1 - x) \sum \max(\dot m_i, 0)$$

where $\dot m_i$ are the flows into the volume at the other ports. As long as the volume holds steam, the liquid leaves with the enthalpy $h_l$ of saturated liquid.

**Outlet.** From `Separator` the rest leaves with the specific enthalpy $h$ of the volume. From `MoistureSeparator` it leaves at `port_b` with

$$h_b = \frac{h - \eta (1 - x) h_l}{1 - \eta (1 - x)}$$

**In steady flow** without heat, `MoistureSeparator` has the steam quality $x_{in}$ of its inflow, so it separates the fraction $\eta$ of the liquid. `Separator` becomes drier than its inflow, because the liquid is taken out of a volume from which the wet steam leaves too. Its wetness $w = 1 - x$ follows from

$$1 - x_{in} = (1 + \eta)\, w - \eta\, w^2$$

{{figure separator-dryness | Steady flow with one inlet and one outlet. With eta_sep = 1 the steam from Separator still holds liquid.}}

## Assumptions and limits

- **The separated fraction is constant.** Its change with steam velocity, pressure and wetness is not calculated. In `Separator` and `MoistureSeparator` it is an input, so you can give an expression.
- **No storage of liquid as a layer.** The models have no level, and liquid does not drain when nothing flows in.
- **All liquid:** `MoistureSeparator` and `Separator_2phaseOnly` stop with a message. `Separator` goes on.
- **Changes of the inflow:** all three classes use the quality of the volume, which follows the inflow with a delay. Nothing is separated while the volume is superheated.
- **Pressure loss** is not included, apart from the static head for a `dheight` of the `Geometry`.

## Use

- **Direction:** let the steam enter `MoistureSeparator` at `port_a` and leave at `port_b`. Steam that leaves at `port_a` is not dried.
- **`port_Liquid`** gives a flow. Connect it to a component that holds a pressure, such as a volume, a tank or a boundary. The pressure there has no effect on the flow, also when it is higher.
- **`port_a` and `port_b`** give a pressure. Connect them to components that give a flow, such as a pipe, a valve or a resistance.
- **`Medium`** has no default. Choose a two-phase medium such as `Modelica.Media.Water.StandardWater`.
- **Start:** set `p_start`, `use_T_start = false` and an `h_start` of wet steam. The default start is cold liquid, and `MoistureSeparator` and `Separator_2phaseOnly` then stop.
- **Volume:** set `V` or the dimensions in `Geometry`. It changes how fast the state follows the inflow, not the steady state.
- **Several inlets and outlets on one side of `Separator`:** its ports are arrays, set `nPorts_a` and `nPorts_b`. Each inflow counts on its own. With `portMixed = true` only the net inflow of `port_a`, and of `port_b`, counts.

## Example

100 kg/s of steam with a quality of 0.9 enter a moisture separator at 10 bar that takes out 95 % of the liquid. Copy the model into a new file and run it.

{{code steam-separators.mo}}

9.50 kg/s of liquid leave at `port_Liquid`, and 90.5 kg/s of steam at `port_b`. The steam leaves with 2766 kJ/kg, a quality of 0.994. By hand, 0.5 kg/s of the 10 kg/s of liquid stay in the steam, 0.55 % of 90.5 kg/s. `Separator` with the same data takes out 5.0 kg/s, and its steam has a quality of 0.947.
