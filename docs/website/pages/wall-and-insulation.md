---
title: Shell wall with insulation
class: TRANSFORM.HeatExchangers.Components.WallAndInsulationHX
kind: component
summary: "This model adds the wall of the shell and its insulation to a heat exchanger. It calculates the heat loss to the surroundings, the temperatures of wall and insulation, and the heat stored in both. Each volume of the shell has its own wall and insulation."
limit: "The insulation stores heat at the temperature of its hot side. Thick insulation therefore takes up too much heat until it is warm; in the example below 1.85 times the amount of a layer with the steady temperature profile."
scope:
  code: Heat flows and temperatures at three times while the shell warms up
  validation: No measurement compared yet
none:
  calculation: No comparison with a divided insulation has been recorded. The steady heat loss does not depend on a division if the conductivity is constant.
  validation: No measured heat loss has been compared yet. The conductivity of the insulation and the coefficient to the ambient decide the loss; check both against data.
checks:
- kind: code
  what: "Heat flow into the wall of two unequal shell volumes, at the start, after 20 000 s and at 40 000 s"
  reference: Balances of wall and insulation, solved outside Modelica
  test: TRANSFORMTest.HeatExchangers.WallAndInsulation_Loss
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: lumped-solids
- kind: code
  what: "Temperature of one wall and of both insulations"
  reference: The same balances
  test: TRANSFORMTest.HeatExchangers.WallAndInsulation_Loss
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: lumped-solids
- kind: code
  what: "Heat flow into the ambient, wall with a heat source"
  reference: The same balances
  test: TRANSFORMTest.HeatExchangers.WallAndInsulation_Loss
  vars: ["unitTests.x[6]"]
  page: lumped-solids
- kind: code
  what: "Heat flow through the insulation of a pipe whose conductivity rises linearly with temperature, hot side 450 to 750 K: `SimpleWall_Cylinder`, the class of both layers"
  reference: Integral of the conductivity over the temperature
  test: TRANSFORMTest.HeatAndMassTransfer.LumpedWall_ExposedState
  vars: ["unitTests.x[1]"]
  page: lumped-solids
not_covered: |
  - Measured heat losses.
  - Both layers together with a conductivity that changes with temperature.
---
## Equations

For a shell volume of length $L$ with the inner surface $A$: $r_1 = A/(2 \pi L)$ is the inner radius, $r_2$ the radius between wall and insulation and $r_3$ the outer one. The resistances of wall, insulation and surface are

$$R_w = \frac{\ln(r_2/r_1)}{2 \pi \lambda_w L}, \qquad R_i = \frac{\ln(r_3/r_2)}{2 \pi \lambda_i L}, \qquad R_a = \frac{1}{2 \pi r_3 L\, \alpha_a}$$

with the conductivities $\lambda$ and the coefficient $\alpha_a$ to the ambient. Wall and insulation have one temperature each, $T_w$ and $T_i$. The heat $Q$ comes from the fluid, $Q_{gen}$ is made in the wall:

$$C_w \frac{dT_w}{dt} = Q + Q_{gen} - \frac{T_w - T_i}{R_w}, \qquad C_i \frac{dT_i}{dt} = \frac{T_w - T_i}{R_w} - \frac{T_i - T_a}{R_i + R_a}$$

$C$ is mass times heat capacity and $T_a$ the ambient temperature. $T_w$ is also the temperature at the port, and $T_i$ that at $r_2$.

{{figure insulation-loss | Steady heat loss with the hot side of the insulation at 500 K and surroundings at 293 K, constant conductivity. The figure uses $R_i$ and $R_a$ above.}}

## Assumptions and limits

- **One temperature per layer.** The steady heat loss is that of round layers. While it warms up, the insulation counts as if all of it had the temperature of its hot side.
- **The conductivity of each layer** is that at the mean of its two face temperatures.
- **Round shell.** For another shape, only wall and insulation much thinner than the radius give a right result.
- **No heat along the shell,** and none through its ends, flanges or supports.
- **Ambient:** one coefficient and one temperature for each volume. It holds radiation only if you include it in the coefficient.

## Use

- **Connect it** to an exchanger [divided along its length](../GenericDistributed_HX.html). Set `nSurfaces_shell = 2` and the area of both surfaces, tubes and shell, in the geometry of the exchanger. For the exchanger of the example there:

```modelica
// in the geometry of the exchanger
nSurfaces_shell=2,
surfaceArea_shell={Modelica.Constants.pi*0.02*4*30, Modelica.Constants.pi*0.2*4}

// the wall
TRANSFORM.HeatExchangers.Components.WallAndInsulationHX wall(
  nV=exchanger.geometry.nV,
  dlengths=exchanger.geometry.dlengths_shell,
  surfaceAreas=exchanger.geometry.surfaceAreas_shell[:, 2],
  T_wall_start=exchanger.Ts_start_shell);

// in the equations
connect(wall.port, exchanger.heatPorts_addShell[:, 1]);
```

- **Set the thicknesses,** `ths_wall` and `ths_insulation`. The defaults are 1 mm and 0.1 m, of stainless steel 316 and glass fiber. Both must be above zero. The default glass fiber has a heat capacity of 960 J/(kg·K), other products have 660 to 1256: check it if the time to warm up matters.
- **Set the ambient,** `Ts_ambient` and `alphas_ambient`. The defaults are 293.15 K and 10 W/(m²·K).
- **Start:** set `T_wall_start`; it does not follow the exchanger, its default is 298.15 K, and the insulation takes the same. With `FixedInitial` for both dynamics the values are held, otherwise they are a proposal to the solver.
- **Several exchangers:** the wall is that of one exchanger. With `nParallel` above 1, connect it through a `ParallelFlow` for each volume:

```modelica
TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.ParallelFlow scale[exchanger.geometry.nV](
  each nParallel=exchanger.nParallel);

// in the equations
connect(scale.port_1, exchanger.heatPorts_addShell[:, 1]);
connect(scale.port_n, wall.port);
```

## Example

A shell of 2 m length and 0.3 m inner diameter holds a fluid at 500 K. Wall and insulation start at 293 K.

{{code wall-and-insulation.mo}}

| For one volume of 1 m | Model | By hand |
| --- | --- | --- |
| Heat loss at the end | 694.1 W | 694.1 W |
| Temperature of the surface | 335.6 K | 335.6 K |

By hand: the resistances of the film, the wall, the insulation and the surface are 0.00212, 0.00051, 0.23415 and 0.06121 K/W, and 206.85 K over their sum is 694.1 W. After 600 s the wall has 477.5 K, and 10.6 kW still flow into it.
