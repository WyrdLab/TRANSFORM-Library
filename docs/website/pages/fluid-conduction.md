---
title: Heat conduction along the fluid in a pipe
class: TRANSFORM.Fluid.ClosureRelations.FluidConduction.Models.DistributedVolume_1D.Conduction
kind: component
summary: This model adds heat conduction from one volume of a pipe to the next, through the fluid itself. It matters for liquid metals at little or no flow.
limit: The conduction ends at the ports of the pipe. A column of fluid that is split into two pipes conducts no heat from one to the other.
scope:
  code: Four library examples, without limits yet
none:
  code: "No comparison has an automatic limit yet. The library holds examples with exact solutions next to the result, in `TRANSFORM.Fluid.Pipes.Examples.FluidConduction`. In `ClosedPipe_Test`, run in OpenModelica, a temperature step in sodium at rest evens out. The two parts of the temperature profile that the example compares follow the exact solution of the divided pipe within 10⁻⁷ of the step."
  calculation: No refinement has been recorded. The figure below shows the error of the division into volumes for one case.
  validation: No measurement has been compared yet.
not_covered: |
  - Two-phase fluid.
  - A conductivity that changes strongly from one volume to the next.
---
## Choosing

| Case | Choice of `FluidConduction` in the pipe |
| --- | --- |
| Heat moves with the flow. This holds for most pipes | `None` (default) |
| Liquid metal at rest or in slow flow, or a mixing that you describe as a conductivity | `Conduction` |
| Another formula | Your own model that extends `PartialFluidConduction` |

## Equations

The heat flow from volume $i$ to volume $i+1$ passes half of each volume:

$$\dot Q_{i} = \frac{T_i - T_{i+1}}{\dfrac{\Delta z_i}{2 k_i A_i} + \dfrac{\Delta z_{i+1}}{2 k_{i+1} A_{i+1}}}, \qquad k_i = \lambda_i + k_{add,i}$$

$T$ is the temperature of a volume, $\Delta z$ its length, $A$ its cross section and $\lambda$ the conductivity of the fluid at the state of the volume. $k_{add}$ (`k_add`, zero by default) is an added conductivity, for example for mixing. Keep the sum positive: the model does not check it. The pipe adds $\dot Q_{i-1} - \dot Q_i$ to the energy balance of volume $i$.

## Assumptions and limits

- **Single-phase fluid.** In a mixture of liquid and vapor the volumes have nearly the same temperature, and the conductivity is what the medium gives.
- **The medium must provide a conductivity.** Otherwise the model does not run.
- **Not in the wall.** Conduction along the wall belongs to the wall model.
- **Change of cross section.** Each half counts with its own area. The heat that spreads sideways at a sudden change is not calculated.
- **`k_add` acts in both directions,** also where warm fluid lies above cold fluid and nothing would mix.

## Use

### When it matters

{{figure conduction-upstream | Pipe of 1 m whose last volume is held hot while cold fluid flows toward it. The temperature is shown as a share of the difference between the hot end and the inlet. The figure uses the equations of the pipe with constant properties: sodium 71 W/(m·K), water 0.6 W/(m·K).}}

Conduction carries heat against the flow over a distance of about $\lambda/(\rho\, c_p\, v)$, with the density $\rho$, the heat capacity $c_p$ and the velocity $v$. For sodium at 1 mm/s that is 66 mm, at 1 m/s less than 0.1 mm. If you do not need temperatures or heat flows on so short a scale, leave conduction off.

**Flow smears out the temperature too.** In a pipe model the fluid is fully mixed in each volume. That acts like a conductivity of about $\rho\, c_p\, v\, \Delta z/2$. Conduction shows its real effect only if the volumes are short compared with the distance above.

### Setting it up

```modelica
redeclare model FluidConduction =
  TRANSFORM.Fluid.ClosureRelations.FluidConduction.Models.DistributedVolume_1D.Conduction
```

- **At least two volumes:** with `nV = 1`, the default of the pipe, there is nothing to conduct to.
- **Added conductivity:** one value for each volume, `Conduction(k_add=fill(10, 10))` for ten volumes.
- **A column at rest:** model it as one pipe. Leave the port at the closed end without a connection and keep its `exposeState` true. The other end needs a pressure.
- **Short volumes of a good conductor** make the model stiff. The time in which two neighbors even out goes with the square of their length.
- **`nParallel`:** the heat flows of this model are those of one pipe.

## Example

Sodium at rest fills a closed pipe of 0.5 m. A heater gives 100 W to the first of ten volumes, and the last one is held at 600 K.

{{code fluid-conduction.mo}}

The first volume reaches 680.7 K. By hand, 100 W through 0.45 m of sodium, from center to center, need a difference of 80.7 K.
