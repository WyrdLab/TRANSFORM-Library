---
title: Height and buoyancy without a pipe
class: TRANSFORM.Fluid.FittingsAndResistances.ElevationChange
kind: component
summary: One model gives the pressure difference of a fluid column between two heights. Two others give the flow through a passage that is driven by the density difference between its ends, with a given or a calculated friction factor.
limit: "In the two buoyancy models the pressure difference between the ports does not drive the flow, and a flow goes on against it. Use them only where the lower fluid is the lighter one."
scope:
  code: Column of oil, helium and water at given densities
  validation: No measurement compared yet
not_applicable:
  calculation: The models evaluate formulas. Nothing is divided in space or time.
none:
  validation: No measured flow has been compared yet. For natural circulation in a circuit, use pipes with volumes; their pages list the comparisons with measurements.
checks:
- kind: code
  what: "Pressure difference of an oil column of 2 m while gravity doubles (`ElevationChange`)"
  reference: Density times gravity times height, by hand
  test: TRANSFORMTest.Fluid.Gravity.Gravity_FittingsAndVolumes
  vars: ["unitTests.x[1]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Flow of helium up a passage of 2 m between 600 and 500 °C while gravity doubles, given friction factor, with the density the model takes"
  reference: Balance of buoyancy and friction, by hand
  test: TRANSFORMTest.Fluid.Gravity.Gravity_FittingsAndVolumes
  vars: ["unitTests.x[3]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "The same with a calculated friction factor: friction against buoyancy"
  reference: Balance of buoyancy and friction, with the friction factor and the density of the model
  test: TRANSFORMTest.Fluid.Gravity.Gravity_FittingsAndVolumes
  vars: ["unitTests.x[4]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Flow of water through a passage of 50 mm and 1 m between 325 K and 300 to 350 K, friction calculated in one passage and given in the other"
  reference: "The same balance by hand, with the friction factor of Swamee and Jain or the given one [Swamee1976]"
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Buoyancy_Reversal
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: fitting-losses
not_covered: |
  - Measurements of a buoyancy-driven flow.
  - The direction of the flow where the lighter fluid is on top. The test compares with the same balance, not with a physical case.
  - Buoyancy models with different pressures at their two ends, and laminar flow in the one that calculates its friction factor.
  - `ElevationChange` with a different fluid at each end and reversed flow.
references:
- {key: Swamee1976, text: "P. K. Swamee, A. K. Jain. *Explicit equations for pipe-flow problems.* Journal of the Hydraulics Division, ASCE 102(5), 657-664, 1976."}
---
## Choosing

| Case | Class |
| --- | --- |
| Two components at different heights, joined without a pipe | `ElevationChange` |
| Flow between a warm lower and a cold upper space, friction factor known | `Buoyancy_specifyFriction` |
| The same, friction factor of a round pipe from the Reynolds number | `Buoyancy_withFriction` |
| Natural circulation in a circuit | Pipes with volumes, such as the [pipe](../Pipes/GenericPipe_MultiTransferSurface.html). They include the weight of the fluid in each part. |

## Equations

**Column.** $\Delta z$ is the height of `port_b` above `port_a` (`dheight`), $\rho$ the density of the fluid and $g_n$ gravity:

$$p_a - p_b = \rho\, g_n\, \Delta z$$

**Buoyancy.** The density difference between the two ends drives, friction and the loss coefficient $K$ resist:

$$\left(f\, \frac{L}{D} + K\right) \frac{\rho\, v\, |v|}{2} = g_n\, \Delta z\, (\rho_b - \rho_a), \qquad \Delta z = L \sin(\mathtt{angle})$$

$v$ is the velocity, positive from `port_a` to `port_b`, $L$ the length (`length`) and $D$ the diameter (`dimension`). $\rho_a$ and $\rho_b$ are the densities of the fluid that waits at the two ports. The mass flow is $\rho v \pi D^2/4$. With the viscosity $\mu$, $Re = 4 |\dot m|/(\pi D \mu)$. The friction factor $f$ is given, or it is $64/Re$ below `Re_lam`, the equation of [Swamee1976] above `Re_turb`, and a smooth change between them.

## Assumptions and limits

- **The pressure difference does not drive.** The pressures at the ports count only for density and viscosity in the buoyancy models. A closed space that receives the flow fills up without resistance.
- **One flow in one direction.** An open shaft between two closed rooms has warm fluid going up and cold fluid coming down at the same time. The models give one net flow. The way back must be another path in your model.
- **Lighter fluid on top.** Such a layering is at rest in reality. The buoyancy models still give a flow, from `port_b` to `port_a`, and no message.
- **Two buoyancy models in one loop.** Each sets a flow of its own, from the full density difference and its own losses alone. The two flows contradict each other, or both are too large. Use one model, and give it the losses of the whole loop.
- **Column without friction.** `ElevationChange` has no resistance. It does not set the flow, so another component of the same path must.
- **Density of the column.** `ElevationChange` uses the fluid that arrives at `port_a`, also when the flow comes from `port_b`. For water of 90 °C that flows down to a space with water of 20 °C, the pressure difference is 3.4 % too large.
- **Density of the moving fluid.** The buoyancy models take $\rho$ from the port with the higher pressure, and at equal pressures the mean state of both ends. The direction of the flow does not count. Between air of 20 and 40 °C the flow changes by up to 3 % with it.

## Use

{{figure shaft-flow | Air at 1 bar rises through a shaft of 300 mm between two rooms. The way back is not drawn. The figure uses the equation of Buoyancy_specifyFriction with a friction factor of 0.025.}}

- **Direction.** With the lighter fluid below, the flow goes from `port_a` to `port_b`, whichever of them is lower. For warm fluid that rises, put `port_a` at the lower end.
- **Angle.** `angle` is measured from the horizontal and positive when `port_b` is above `port_a`; a vertical passage has $\pi/2$. The default 0 gives no flow at all.
- **Pressures.** Join both ends of a buoyancy model to components that set the pressure, such as volumes. The model does not set one.
- **Sizes.** The defaults of `length` and `dimension` are 1 m. Set both. `f` and `K` must not both be 0.
- **Given density.** `d` of `ElevationChange` can be replaced by a value of your own, for example the mean of the two ends.
- **Gravity** comes from `systemTF`, unless you set `g_n` in the component.

## Example

Warm air of 40 °C rises through a vertical shaft of 300 mm and 3 m into a space at 20 °C. Beside it, water is pumped into a tank that is 8 m higher.

{{code height-and-buoyancy.mo}}

The air flows with 0.121 kg/s and 1.49 m/s. The water column takes 78 315 Pa.

## Implementation

- **Small density differences.** The flow grows with the root of the density difference, so it changes fast near zero. In `Buoyancy_withFriction` the laminar friction makes the start smooth. In `Buoyancy_specifyFriction` the slope has no limit there.
- **Reversal.** The sign changes without an event.
