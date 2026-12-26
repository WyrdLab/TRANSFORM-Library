---
title: Orifice and perforated plate
class: TRANSFORM.Fluid.FittingsAndResistances.Orifice
kind: correlation
summary: These classes calculate the permanent pressure loss of a thin plate across a round pipe, with one hole in the middle or with many holes. The loss follows from the open share of the pipe area.
limit: For a thin plate with sharp edges in turbulent flow. The result is the permanent loss, not the larger pressure difference that a flow meter reads at the taps next to an orifice.
scope:
  code: One orifice and two plates in turbulent water
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate a formula. Nothing is divided in space or time.
none:
  validation: No measured loss has been compared yet. Compare the coefficient with data of your plate if it makes up a large part of the pressure loss of your circuit.
checks:
- kind: code
  what: "Pressure drop of an orifice with a bore of 18 mm in a pipe of 30 mm, water from 1.2 kg/s forward to 0.8 kg/s backward"
  reference: Equation of the source, calculated outside Modelica [Idelchik1966]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Cones_Plates
  vars: ["unitTests.x[3]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of a plate with 30 holes of 4 mm in the same pipe, same flows"
  reference: Equation of the source, calculated outside Modelica [Idelchik1966]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Cones_Plates
  vars: ["unitTests.x[4]"]
  page: fitting-losses
- kind: code
  what: "Pressure drop of a plate with an open share of 0.4 in the same pipe, same flows"
  reference: Equation of the source, calculated outside Modelica [Idelchik1966]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Cones_Plates
  vars: ["unitTests.x[5]"]
  page: fitting-losses
not_covered: |
  - Measurements of an orifice or a plate.
  - Open shares of the area other than 0.36, 0.40 and 0.53, and 0.56 as part of a [tee](TeeJunctionVolumeLoss.html).
  - Laminar flow, thick plates, rounded edges, and gas flow with a large pressure drop.
references:
- {key: Idelchik1966, text: "I. E. Idelchik. *Handbook of Hydraulic Resistance: Coefficients of Local Resistance and of Friction.* AEC-tr-6630, U.S. Atomic Energy Commission, 1966, p. 139."}
- {key: Idelchik1994, text: "I. E. Idelchik. *Handbook of Hydraulic Resistance*, 3rd edition, 1994. Diagram 4-14."}
---
## Choosing

| Case | Class |
| --- | --- |
| A plate with one hole, as a component with two fluid ports | `Orifice` |
| A plate with many holes, such as a flow distributor, as a component | `PerforatedPlate` |
| The loss coefficient alone, for a pipe model or a model of your own | `K_thinOrifice` |

## Equations

$a$ is the open area of all holes over the area $A$ of the full pipe. The loss coefficient is [Idelchik1966]

$$K = \left(\frac{1 + 0.707 \sqrt{1 - a} - a}{a}\right)^2$$

and the pressure drop from `port_a` to `port_b`, with the mass flow $\dot m$ and the density $\rho$,

$$\Delta p = K\, \frac{\dot m\, |\dot m|}{2\, \rho\, A^2}$$

$K$ refers to the velocity in the **full pipe**, not in the hole. The jet behind a hole becomes narrower than the hole and then mixes with the slow fluid around it. That mixing makes the loss.

For the orifice, $a = (d/D)^2$ with the bore $d$ (`diameter_orifice`) and the pipe diameter $D$ (`dimension`). For the plate, $a$ is `porosity`, or $n\,(d/D)^2$ from the number $n$ of holes (`nHoles`) and their diameter $d$ (`diameter_hole`).

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Open share $a$ | Above 0, up to 1 | Above 1, a hole larger than the pipe: the run stops with a message about a square root |
| Flow | Turbulent | The same coefficient at any flow, without a warning |
| Plate | Thin, sharp edges | The thickness and the shape of the edge cannot be entered |

- **Two editions of the source.** The third edition has $(1-a)^{0.375}$ in place of the square root [Idelchik1994]. It gives a loss that is 5 % larger at a bore of 0.6 pipe diameters and 15 % larger at 0.8.
- **Liquid and slow gas.** One density is used for the whole plate, that of the fluid at the port with the higher pressure. A gas expands in the hole, and its flow cannot grow without limit. The models know neither. Do not use them where the pressure drop of a gas is a large part of its pressure.
- **No boiling in the jet.** The pressure in the jet is lower than behind the plate. A liquid close to its boiling point can form vapor there. The models give no warning.
- **One plate alone.** The effect of a bend, a valve or a second plate close by is not calculated.

## Use

{{figure orifice-loss | Orifice (drawn to scale) and its loss coefficient. The vertical scale is logarithmic: a small change of the bore changes the loss a lot. The figure uses the equation of the function.}}

- **Bore for a wanted loss.** Calculate the wanted coefficient from $K = 2 \rho A^2 \Delta p / \dot m^2$, and read the bore in the figure.
- **Holes of the plate.** `PerforatedPlate` uses `porosity`, with the default 0.3, unless you set `use_porosity = false`. Without that setting, `nHoles` and `diameter_hole` do nothing, and no message says so.
- **In a pipe model.** The flow model of the [pipe](../Pipes/GenericPipe_MultiTransferSurface.html) has the inputs `Ks_ab` and `Ks_ba`, which can take the value of `K_thinOrifice`. They are arrays with one element for each flow segment: set one element for each plate.
- **Direction of flow.** The loss is the same in both directions.
- **Flow meter.** To compare with a meter, use the discharge equation of the meter. The pressure at the tap behind the plate is lower than the pressure further downstream, because the jet is still fast there.

## Example

Water of 20 °C flows at 2 kg/s through a pipe of 50 mm, first through an orifice with a bore of 30 mm and then through a plate with 60 holes of 4 mm.

{{code orifice.mo}}

The orifice has a coefficient of 11.2 and loses 5828 Pa. The plate has an open share of 0.384, a coefficient of 9.30, and loses 4832 Pa.

## Implementation

- **Small openings.** An open share below $10^{-6}$ is taken as $10^{-6}$. A closed orifice therefore still passes a small flow.
- **Properties.** Within `dp_smooth` around equal pressures the fluid states of the two sides are blended.
- **Reversal.** The sign of the loss changes without an event at zero flow.
