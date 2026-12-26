---
title: Tees and wyes
class: TRANSFORM.Fluid.FittingsAndResistances.TeeJunctionVolumeLoss
kind: component
summary: These models join three pipes in one small, well-mixed volume. One of them calculates the pressure losses of a tee or wye from its diameters, its angle and the split of the flow, one takes a resistance of your choice for each pipe, and one has no loss.
limit: In the model with calculated losses, port_1 must carry the sum of the two other flows at all times. If another port does, the losses are wrong, and a warning says so.
scope:
  code: Loss coefficients, wyes and a tee in water, dividing and combining
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The junction has no division in space, so only the error in time is left. For fast changes, repeat the run with a tenfold smaller solver tolerance.
  validation: No measured loss of a tee has been compared yet. The coefficients come from a handbook. Compare them with data of your fitting if the split of the flow depends on them.
checks:
- kind: code
  what: "Loss coefficients of tees (90°) and wyes (40°) with branches of 50 to 100 % of the pipe diameter, dividing and combining, with 10 to 90 % of the flow in the branch"
  reference: Equations and tables of the source, calculated outside Modelica [Crane2009]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Tees_Coefficients
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  unit: " "
  page: fitting-losses
- kind: code
  what: "Loss coefficient of the branch of two dividing wyes of 60°, branches of 100 and 80 % of the pipe diameter, with 20 to 80 % of the flow in the branch"
  reference: Equation and table of the source, by hand [Crane2009]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Bends_Wye_Angles
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  unit: " "
  page: fitting-losses
- kind: code
  what: "Pressure differences of a wye with a branch of 30 mm at 50° on a pipe of 40 mm: three flows that divide, 1.5 to 3.35 kg/s, and one that combines, 2.5 kg/s"
  reference: Equations of the source, calculated outside Modelica [Crane2009]
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Tees_Losses
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: fitting-losses
- kind: code
  what: "Pressure differences of a tee with a given resistance in each leg, same flows"
  reference: "Equations of the resistances, calculated outside Modelica [Rennels2012] [Idelchik1966]"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Tees_Losses
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: fitting-losses
- kind: code
  what: "Temperature of the junction: water of 300 K that divides, and 2 kg/s at 300 K with 0.5 kg/s at 360 K that combine, with calculated and with given losses"
  reference: Heat balance by hand
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Tees_Losses
  vars: ["unitTests.x[7]", "unitTests.x[8]"]
  page: fitting-losses
- kind: code
  what: "Concentration in the junction without losses after a step at the inlet, error in percent of the inlet value"
  reference: Exact answer for a well-mixed volume
  test: TRANSFORMTest.Fluid.TraceSubstances.Trace_Step
  vars: ["unitTests.x[3]"]
  scale: 100
  unit: "%"
  page: trace-substances
not_covered: |
  - Measurements of a tee.
  - The branch of a tee in dividing flow with a diameter of 67 to 99 % of the pipe, and angles between 60° and 90° in dividing flow.
  - The straight leg in combining flow at angles from 60° to 75°, and the step at 75°.
  - The time in which the flow turns around.
  - Flows in which `port_1` does not carry the sum of the two others.
references:
- {key: Crane2009, text: "Crane Co. *Flow of Fluids Through Valves, Fittings, and Pipe.* Technical Paper No. 410, 2009."}
- {key: Rennels2012, text: "D. C. Rennels, H. M. Hudson. *Pipe Flow: A Practical and Comprehensive Guide.* Wiley, 2012."}
- {key: Idelchik1966, text: "I. E. Idelchik. *Handbook of Hydraulic Resistance: Coefficients of Local Resistance and of Friction.* AEC-tr-6630, U.S. Atomic Energy Commission, 1966."}
---
## Choosing

| Case | Class |
| --- | --- |
| Tee or wye of round pipes whose losses matter for the split of the flow | `TeeJunctionVolumeLoss` |
| Junction without losses, or losses that you put into the pipes | `TeeJunctionVolume` |
| Junction with a resistance of your choice in each leg, for example for data of your fitting | `TeeJunctionVolume_withResistances` |
| Loss coefficients alone, flow that divides | `K_runDiverging_Crane`, `K_branchDiverging_Crane` |
| Loss coefficients alone, flows that combine | `K_runConverging_Crane`, `K_branchConverging_Crane` |

## Equations

**Volume.** All three models hold one well-mixed volume `V` with balances of mass, energy, species and trace substances. The fluid that leaves has the state of the volume.

**Losses of** `TeeJunctionVolumeLoss`. The pressure in the volume is that at `port_1`, the combined leg. To the straight leg (`port_2`) and to the branch (`port_3`), the pressure drops in flow that divides by

$$p_1 - p_j = K_j\, \frac{\dot m_1^2}{2\, \rho\, A^2}, \qquad j = 2, 3$$

$\dot m_1$ is the combined flow, $\rho$ the density in the volume and $A$ the cross section of the pipe, with the diameter `d_run`. In flow that combines, the same expression with its own coefficients is the drop from the leg to `port_1`.

The coefficients [Crane2009] depend on the share $q$ of the branch in the sum of the flows of both legs, the diameter ratio $\beta$ = `d_branch`/`d_run` and the angle $\theta$ of the branch (`angle`). With $x = q/\beta^2$, the velocity in the branch over that in the combined leg:

| Loss | $K$ |
| --- | --- |
| Branch, dividing | $G \left(1 + H x^2 - J x \cos\theta\right)$ |
| Straight leg, dividing | $M q^2$ |
| Branch, combining | $C \left(1 + x^2 - 2 (1 - q)^2 - F q^2/\beta^2\right)$ |
| Straight leg, combining, $\theta$ below 75° | $1 - (1 - q)^2 - F q^2/\beta^2$ |
| Straight leg, combining, $\theta$ from 75° | $1.55\, q - q^2$ |

| Factor | Value |
| --- | --- |
| $H$, $J$ | 1 and 2 for $\theta$ below 75° or $\beta$ up to 2/3; 0.3 and 0 otherwise |
| $G$ below 75°, $\beta^2$ up to 0.35 | $1.1 - 0.7 q$ up to $q = 0.4$, then 0.85 |
| $G$ below 75°, $\beta^2$ above 0.35 | $1 - 0.6 q$ up to $q = 0.6$, then 0.6 |
| $G$ from 75° | 1 for $\beta^2$ up to 2/3, then $1 + 0.3 q^2$ |
| $M$ | 0.4 for $\beta^2$ up to 0.4; otherwise $2 (2q - 1)$ up to $q = 0.5$, then $0.3 (2q - 1)$ |
| $C$ | 1 for $\beta^2$ up to 0.35; otherwise $0.9 (1 - q)$ up to $q = 0.4$, then 0.55 |
| $F$ | 1.74 at 30°, 1.41 at 45°, 1 at 60°, 0 at 90°, with straight lines between. For the straight leg, the line from 45° to 60° goes on up to 75°. |

{{figure tee-loss | Tee or wye (drawn to scale) and its loss coefficients. The figure uses the equations of the four functions.}}

## Assumptions and limits

- **Role of `port_1`.** The coefficients hold for flow from `port_1` into the other two, or from the other two into `port_1`. In any other case, such as flow from `port_1` and `port_2` into `port_3`, the results are wrong. A warning comes when `port_1` carries less than another port.
- **Pipes.** The combined and the straight leg have the same diameter, and the branch is not wider than the pipe. A wider branch runs without a warning.
- **Angle.** In flow that combines, the factors are tabulated from 30° to 90°. For smaller angles $F$ goes on along its last line, without a warning. In flow that divides, the source has wyes up to 60° and tees of 90°. The functions take the factors of a wye below 75° and those of a tee from there on.
- **Tee with a branch narrower than the pipe, dividing flow.** For a branch of more than two thirds of the diameter, the function takes $H = 0.3$ and $J = 0$, which the source gives for equal diameters. With the pair 1 and 2, the coefficient of a branch of 0.7 diameters that takes 90 % of the flow is 4.37 instead of 2.01.
- **Steps.** The factors change by steps at the limits of the table. At $\theta$ = 75°, equal diameters and half the flow in the branch, the coefficient of the branch in dividing flow rises from 0.69 to 1.16.
- **Negative coefficients.** A leg can gain pressure from the fast flow beside it. This belongs to the method.
- **Turbulent flow.** The coefficients do not depend on the Reynolds number.

## Use

- **Direction of the angle.** `angle` is the angle between the branch and the straight leg `port_2`. A branch that leans towards `port_2` has less than 90°. The source has no values for a branch that leans back towards the combined leg `port_1`.
- **What to connect.** Give each leg a component that sets its flow, such as a pipe, a resistance or a flow boundary. A given pressure directly at `port_2` or `port_3` may leave the start without a solution, because the pressure difference depends mainly on the combined flow.
- **One connection for each port.** Two connections at one port stop the run with a message, except in `TeeJunctionVolume_withResistances`, which does not check it. Use a [volume with several ports](../Volumes/MixingVolume.html) for four or more pipes.
- **Size of the volume.** `V` has no default. Take the volume of the real junction. A smaller one follows changes faster and can make the run slower.
- **Start.** `p_start` and `T_start` are guesses by default. Set `energyDynamics` to `FixedInitial` to start from them. `massDynamics` follows that choice; leave it at `DynamicFreeInitial` if a neighbor already gives the pressure.
- **Given resistances.** In `TeeJunctionVolume_withResistances`, choose `resistance_1` to `resistance_3`; the ones preset hold a fixed difference of 0.01 Pa in one direction, whatever the flow. The volume is at `port_b` of `resistance_1`, but at `port_a` of the other two. Enter values such as the diameters of an adaptor in that order.

## Example

A pipe of 50 mm brings 4 kg/s of water at 20 °C. A branch of 40 mm at 45° takes a quarter of it.

{{code tees.mo}}

The coefficient of the branch is 0.510, and the pressure falls by 1060 Pa along that way. The coefficient of the straight leg is -0.0625: the pressure rises by 130 Pa, because the water that goes on is slower than the water that arrives.

## Implementation

- **Change of direction.** Within `m_flow_reg` around zero combined flow, the pressure differences of the two directions are blended. `K_run` and `K_branch` in the results are blended too and do not give these differences there.
- **Start of the solver.** For the first solution the losses can be replaced by a linear resistance `Rnom`. It does not change the result. Its default takes 1 bar for each kg/s. If the start stops with a pressure below zero, lower `Rnom` until the flow times `Rnom` is a small part of the pressure, as in the example.
