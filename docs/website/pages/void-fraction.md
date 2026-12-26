---
title: Void fraction
class: TRANSFORM.Fluid.ClosureRelations.VoidFraction.Homogeneous_wSlipVelocity
kind: correlation
summary: The void fraction is the share of the cross section of a pipe that vapor fills. This model calculates it from the steam quality, the densities of liquid and vapor, and the ratio of their velocities. The flow models of pipes use it for the density of a boiling mixture.
limit: You have to give the ratio of the velocities. With the default, equal velocities, the void fraction in upward flow often comes out too high.
scope:
  code: Slip ratio 1 to 4, quality 0.02 to 0.32
  validation: Seven heated tubes, 3.0 to 14.7 MPa, equal velocities
adverse:
  validation: No steam below boiling, where up to 0.36 was measured
not_applicable:
  calculation: The model evaluates a formula. Nothing is divided in space or time.
checks:
- kind: code
  what: "Void fraction of water at 2 m/s and steam at 2 to 8 m/s, quality 0.02 to 0.32, densities of 7 MPa"
  reference: Flow areas that the two mass flows need, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.VoidFraction_SlipRatio
  vars: ["unitTests.x[2]"]
  page: pipe-flow-models
- kind: code
  what: "The same at equal velocities, by the function"
  reference: Flow areas that the two mass flows need, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.VoidFraction_SlipRatio
  vars: ["unitTests.x[3]"]
  page: pipe-flow-models
- kind: code
  what: "The same: slip ratio"
  reference: Ratio of the velocities
  test: TRANSFORMTest.Fluid.ClosureRelations.VoidFraction_SlipRatio
  vars: ["unitTests.x[1]"]
  page: pipe-flow-models
- kind: validation
  what: "Void fraction along seven evenly heated tubes with water at about 1000 kg/(m²·s), 3.0 to 14.7 MPa, slip ratio 1"
  reference: Measured void fraction, good to 0.04 [Bartolomei1982]
  test: TRANSFORMTest.Experiments.SubcooledBoiling_SteamShare
  result: "Average enthalpy below boiling: 0 where up to 0.36 was measured. Quality 0 to 0.03: up to 0.26 too low. Above: 0.08 root mean square, 0.17 at most."
  page: experiments/subcooled-boiling
not_covered: |
  - A slip ratio other than 1 against a measurement.
  - Downward and horizontal flow, and flow without heating.
  - Fluids other than water.
references:
- {key: Bartolomei1982, text: "F. J. Collado, C. Monné, A. Pascau. *A New Heat Balance for Flow Boiling.* University of Zaragoza. Measurements of G. G. Bartolomei and others, Thermal Engineering 29, 132-135, 1982."}
---
## Choosing

| Case | Class |
| --- | --- |
| Void fraction in a pipe model | `Homogeneous_wSlipVelocity`, the default of the two-phase flow models |
| The same formula in an equation of your own | `alphaV_Homogeneous_wSlipRatio` |
| The slip ratio from two known velocities | `S_simpleVelocity` |

## Equations

$$\alpha = \frac{\rho_l\, x}{S\, \rho_v\, (1 - x) + \rho_l\, x}, \qquad S = \frac{v_v}{v_l}$$

$\alpha$ is the void fraction and $x$ the quality, the share of the vapor in the mass flow rate. $\rho_l$ and $\rho_v$ are the densities of liquid and vapor, $v_l$ and $v_v$ their velocities, and $S$ is the slip ratio (`S`). With $S = 1$ this is the homogeneous model.

The equation follows from the areas that the two mass flows need, $\dot m_l/(\rho_l v_l)$ and $\dot m_v/(\rho_v v_v)$. The density of the mixture is then

$$\rho = \alpha\, \rho_v + (1 - \alpha)\, \rho_l$$

In the classes the liquid is called the primary phase (`p`) and the vapor the secondary phase (`s`).

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Quality $x$ | 0 to 1. Pipes limit it themselves. | The function gives values below 0 or above 1, without a message |
| Slip ratio `S` | Above 0; above 1 where the vapor is faster | At 0 the void fraction is 1 for any quality above 0. No message. |
| Liquid velocity in `S_simpleVelocity` | Above 0 | The run stops with a message |

- **No formula for the slip.** `S` does not follow from pressure, flow or direction by itself.
- **No vapor in subcooled liquid.** Bubbles at a hot wall below the boiling enthalpy are not calculated.
- **Mass in the pipe.** In a pipe, `S` changes static head and friction only. The mass that the volumes hold stays that of equal velocities, so a transient that depends on it does not see the slip.

## Use

{{figure void-fraction | Void fraction of water and steam. The figure uses the equation of the model with densities from the library.}}

- **At low quality and low pressure** the void fraction rises steeply, and the slip ratio matters most.
- **In a pipe,** set the slip ratio inside the flow model, as in the example below. A pipe takes $x$ from the enthalpy of each volume.
- **Slip ratio that depends on the state.** Extend the model and give an equation for `S`. The inputs `rho_p`, `rho_s` and `x_abs` are at hand:

```
model SlipFromDensities
  extends TRANSFORM.Fluid.ClosureRelations.VoidFraction.Homogeneous_wSlipVelocity(
    S=(rho_p/rho_s)^(1/6));
end SlipFromDensities;
```

This equation is only an example. In a hand calculation for the seven tubes of the validation, it came closer to the measurement than $S = 1$, but only together with a formula for bubbles below boiling. See the [analysis](https://github.com/WyrdLab/TRANSFORM-UnitTests/blob/main/docs/validation/experiments/subcooled-boiling/README.md).

## Example

Water and steam at 70 bar with a quality of 0.10 rise 10 m through a pipe of 100 mm. The steam is twice as fast as the water.

{{code void-fraction.mo}}

The void fraction is 0.531 and the pressure drop 36.1 kPa, nearly all of it static head. At equal velocities (`S=1`) it is 0.694 and 24.9 kPa.
