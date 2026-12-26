---
title: Pressure drop in pipe models, boiling and condensing
class: TRANSFORM.Fluid.ClosureRelations.PressureLoss.Models.DistributedPipe_1D.TwoPhase_Developed_2Region_NumStable
kind: correlation
summary: This flow model calculates the pressure difference between two neighboring volumes of a pipe that holds liquid, vapor or a mixture of both. Friction is that of a single fluid with the density and viscosity of the mixture. The page also covers the friction functions and the multiplier behind it.
limit: With a steady momentum balance, the default, the pressure drop that speeds up the flow as it boils is left out. In a heated tube it can be of the same size as the friction.
scope:
  code: Friction from liquid through mixture to vapor, both directions
  validation: No measured pressure drop compared yet
none:
  calculation: No refinement of the number of volumes has been recorded with a limit. Density changes fast where boiling starts, so repeat the run with twice the volumes and compare the pressure drop.
  validation: No measured pressure drop of a two-phase flow has been compared yet. If it matters for your result, compare the model with a measurement at your pressure and flow first.
checks:
- kind: code
  what: "Pressure drop from the flow, quality 0 to 1, forward and reversed, 1000 kg/(m²·s) in a 12 mm pipe, fixed properties near 70 bar"
  reference: Swamee-Jain with the density and viscosity of the mixture, calculated outside Modelica
  test: TRANSFORMTest.Fluid.ClosureRelations.TwoPhaseFriction_Homogeneous
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: pipe-flow-models
- kind: code
  what: "Flow from a pressure drop of 10 kPa per meter, both directions, quality 0 to 1, same pipe and properties"
  reference: Colebrook with the density and viscosity of the mixture, calculated outside Modelica
  test: TRANSFORMTest.Fluid.ClosureRelations.TwoPhaseFriction_Homogeneous
  vars: ["unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  page: pipe-flow-models
- kind: code
  what: "Pressure drop of a pipe at 70 bar with `TwoPhase_Developed_2Region_NumStable_alternate`: boiling water, reversed flow, and superheated steam"
  reference: Hand calculation with other water properties (CoolProp)
  test: TRANSFORMTest.Fluid.ClosureRelations.TwoPhaseFriction_Homogeneous
  vars: ["unitTests.x[9]", "unitTests.x[10]"]
  page: pipe-flow-models
- kind: code
  what: "Mass flow rate for a given pressure drop: 1 bar from liquid to a quality of 0.02; 70 bar from liquid to superheated steam, reversed flow, mean properties"
  reference: Colebrook with the density and viscosity of the mixture and other water properties (CoolProp)
  test: TRANSFORMTest.Fluid.ClosureRelations.TwoPhaseFriction_StartOfBoiling
  vars: ["unitTests.x[1]", "unitTests.x[3]"]
  page: pipe-flow-models
- kind: code
  what: "Friction and static head between cold and warm water, 0.2 kg/s up to 0.16 kg/s down, `continuousFlowReversal = true`, both models"
  reference: Swamee-Jain and the weight of the water, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.Friction_ColdAndWarmEnd
  result: "Within 0.01 %"
  page: pipe-flow-models
- kind: code
  what: "Mass and energy held in a pipe at 70 bar with a slip ratio of 2, `use_slipMass = true`"
  reference: Energy balance of each volume and saturated water of IAPWS-IF97, by hand
  test: TRANSFORMTest.Fluid.Pipes.SlipRatio_HeldMass
  result: "3.907 kg and 5.046 MJ, within 0.01 %"
  page: pipe-energy-work
not_covered: |
  - Measured pressure drop of a two-phase flow.
  - Static head of a mixture. The comparisons with a mixture are for horizontal pipes.
  - `TwoPhaseFrictionMultiplier` as a function.
  - The pressure drop from the change of velocity while the fluid boils.
  - Two-phase flow that turns around during a run.
  - A slip ratio other than 1 together with friction.
references:
- {key: Collier1996, text: "J. G. Collier, J. R. Thome. *Convective Boiling and Condensation*, 3rd edition, 1996. Chapter 2 and Table 2-1."}
---
## Choosing

| Case | Class |
| --- | --- |
| Pipe with a fluid that boils or condenses | `TwoPhase_Developed_2Region_NumStable` |
| An older model that already contains it | `TwoPhase_Developed_2Region_NumStable_alternate`, with the same results |
| A model of your own, with the density and viscosity of the mixture | Functions `dp_DP` and `dp_MFLOW` of `TwoPhase.LaminarTurbulent_MSLDetailed`, or with static head `dp_DP_staticHead` and `dp_MFLOW_staticHead` |
| The viscosity of the mixture for these functions | `homogeneousViscosity` |
| Friction of the flow as liquid is known, that of the mixture is wanted | `TwoPhaseFrictionMultiplier` |

The records `dp_IN_con` and `dp_IN_var` hold the inputs of the friction functions. `dp_fric_of_m_flow` and `m_flow_of_dp_fric` are internal parts of them.

## Equations

Liquid and vapor flow as one fluid, the homogeneous model [Collier1996]. $x$ is the quality, the share of the vapor in the mass flow rate. The index $l$ is boiling liquid and $v$ is dry vapor.

$$\frac{1}{\rho} = \frac{x}{\rho_v} + \frac{1 - x}{\rho_l}, \qquad \frac{1}{\mu} = \frac{x}{\mu_v} + \frac{1 - x}{\mu_l}$$

The density $\rho$ comes from the [void fraction](../../../VoidFraction/Homogeneous_wSlipVelocity.html) and is the one above if both phases have the same velocity, the default. Below boiling and above dryness, $\rho$ and $\mu$ are those of the fluid.

Friction and static head follow from these two values by the equations of the [single-phase flow model](SinglePhase_Developed_2Region_NumStable.html). The loss coefficients `Ks_ab` and `Ks_ba` use the density that the medium gives, which is that at equal velocities.

**Multiplier.** The same friction can be written as that of the whole flow as liquid times a factor [Collier1996]:

$$\phi^2 = \left( 1 + x\, \frac{\rho_l - \rho_v}{\rho_v} \right) \left( 1 + x\, \frac{\mu_l - \mu_v}{\mu_v} \right)^{-1/4}$$

This holds for turbulent flow in a smooth pipe, with a friction factor in proportion to $Re^{-1/4}$, and for $x$ from 0 to 1.

## Assumptions and limits

- **Same velocity and temperature** of liquid and vapor in the friction. Layers of liquid under vapor, and films on the wall, are not calculated.
- **Change of velocity.** The fluid speeds up as it boils, and this needs pressure. The model includes it only with `use_I_flows = true`; see [Heated and cooled pipes](#heated-and-cooled-pipes).
- **Subcooled boiling** is not included. Vapor counts from the enthalpy of boiling liquid on.
- **Fluid.** The medium must have saturation properties. Above the critical pressure `x_abs` is 1 and density and viscosity are those of the medium. The model still asks the medium for saturation properties there. `Modelica.Media.Water.StandardWater` runs up to 260 bar; try another medium first.
- **Shape of the duct and transition** from laminar to turbulent flow: as in the single-phase model.

## Use

Set `FlowModel` of the pipe to `TwoPhase_Developed_2Region_NumStable`. The default of the pipes, the single-phase model, runs with boiling water as well and gives no message, but the viscosity it takes for a mixture has no physical meaning.

{{figure two-phase-friction | Friction of boiling water at 1000 kg/(m²·s) in a tube of 12 mm with a roughness of 25 µm. Solid is `dp_DP` with the properties of the mixture; dashed is `dp_DP` for the liquid, times the multiplier. Saturation properties are from the library.}}

### Heated and cooled pipes

Where the quality changes along the pipe, set `use_I_flows = true` in the flow model and `momentumDynamics = FixedInitial` in the pipe, with the flow at the start in `m_flow_a_start`, 0 by default. With a steady momentum balance, a start whose pressures drive flow in at both ends can have no solution, and the run then stops in the first moments. Example: water that starts to boil at 70 bar and leaves a horizontal tube of 12 mm and 2 m with a quality of 0.30, at 1000 kg/(m²·s) and 20 volumes. The pressure drop is 10.7 kPa with the default and 18.1 kPa with these settings.

### Multiplier

Multiply friction calculated with the density and viscosity of the **liquid** by $\phi^2$. Do not multiply the result of the flow model or of the functions of this page, which hold the effect already.

### Slip

To let the vapor move faster than the liquid, set the [void fraction model](../../../VoidFraction/Homogeneous_wSlipVelocity.html). This makes the mixture heavier and, in this model, also lowers its friction. Loss coefficients do not change. Also set `use_slipMass = true` in the pipe, so that its volumes hold the heavier mixture.

### Slow or reversing flow

Set `useUpstreamScheme = false`, as in the single-phase model. The values are then the mean of the two volumes.

## Example

Boiling water at 70 bar with a quality of 0.22 rises through a tube of 12 mm and 2 m.

{{code flow-models-two-phase.mo}}

The pressure drop is 17 147 Pa. The mixture weighs 141 kg/m³, so 2767 Pa of it is static head and the rest friction.

## Implementation

- **Start of boiling and dryness.** Friction has no step there. Its slope changes, which makes the solver take shorter time steps.
- **Direction of calculation.** `from_dp` chooses between the equations of Colebrook and of Swamee and Jain, as in the single-phase model.
- **`homogeneousViscosity`** returns its input `mu` at a quality of 0 and 1 and outside this range. Give it the viscosity of the fluid.
- **Inputs without effect.** The record `dp_IN_var` of the two-phase functions also asks for saturation properties and qualities. The functions do not read them.
