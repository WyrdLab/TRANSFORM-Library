---
title: Wall heat transfer with a given coefficient
class: TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface.Alphas
kind: correlation
summary: These models give the heat flow between a wall and the fluid beside it from a heat transfer coefficient or a Nusselt number that you set, or hold the wall at the fluid temperature. You choose one of them in a pipe or in a volume model of your own.
limit: A value that you give does not follow the flow or boiling. With the default of zero in `Alphas`, no heat passes, and there is no message.
scope:
  code: Pipe, volume, and liquid to vapor
not_applicable:
  calculation: Each segment is a formula. The error from dividing a pipe into volumes is shown on the page of the pipe.
none:
  validation: The coefficient is an input. Compare the model you build with it to your own measurements.
checks:
- kind: code
  what: "Heat flow with a given coefficient, air in 3 parallel pipes, flow forward, at rest and backward"
  reference: Coefficient times correction factor, area and temperature difference, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.WallHeat_OneSurface
  vars: ["unitTests.x[1]"]
  page: wall-heat-transfer-models
- kind: code
  what: "Heat flow, coefficient and reported Nusselt number with a given coefficient or Nusselt number, same pipes"
  reference: "$\\alpha = Nu\\,\\lambda/L$ by hand"
  test: TRANSFORMTest.Fluid.ClosureRelations.WallHeat_OneSurface
  vars: ["unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: wall-heat-transfer-models
- kind: code
  what: "Heat flow with an added resistance of 0.3 K/W, coefficient from a turbulent correlation, forward, at rest and backward"
  reference: Two resistances in series, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.WallHeat_ZeroFlow
  vars: ["unitTests.x[1]"]
  note: At rest the heat flow is zero within 10⁻⁶ W.
  page: wall-heat-transfer-models
- kind: code
  what: "Heat flow through a plate between fluid and a fixed temperature, wall surface at the fluid temperature, pipe and volume"
  reference: Heat conduction through the plate, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.WallHeat_OneSurface
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  page: wall-heat-transfer-models
- kind: code
  what: "Radiation of three walls of a volume at 250 to 1500 K to a gas at 600 K, and heat flow with convection and correction factor"
  reference: Stefan-Boltzmann law and coefficient times area, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.LumpedRadiation
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  page: lumped-wall-radiation
- kind: code
  what: Heat flow from liquid to vapor with a given coefficient, liquid hotter and colder than the vapor
  reference: Coefficient times area times temperature difference, by hand
  test: TRANSFORMTest.Fluid.ClosureRelations.PhaseInterface_Transfer
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: phase-separation
- kind: code
  what: "Outlet temperature of a pipe with a hot wall and a given coefficient, 5, 10, 20 and 40 volumes"
  reference: Exact solution of the same number of fully mixed volumes in a row
  test: TRANSFORMTest.Fluid.Pipes.Refinement_HotWall
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  unit: K
  page: pipe-energy-work
references:
- {key: Lienhard2024, text: "J. H. Lienhard IV, J. H. Lienhard V. *A Heat Transfer Textbook*, 6th edition, Phlogiston Press, 2024. [ahtt.mit.edu](https://ahtt.mit.edu)"}
not_covered: |
  - `Nus` and `Ideal` for pipes with several wall surfaces.
  - `Nus` and `Nus_SinglePhase_2Region` for a volume.
---
## Choosing

| Case | Class |
| --- | --- |
| You know the heat transfer coefficient | `Alphas` |
| You know the Nusselt number | `Nus` |
| The resistance between fluid and wall does not matter | `Ideal` |
| Volume with flow along its walls, laminar or turbulent | `Nus_SinglePhase_2Region` of `Lumped` |
| Heat between liquid and vapor in one vessel | `Alphas` of `Lumped.PhaseInterface` |

The classes exist in three packages, one for each kind of host:

| Package | Host |
| --- | --- |
| `DistributedPipe_1D_MultiTransferSurface` | [Pipe with any number of wall surfaces](../../../../Pipes/GenericPipe_MultiTransferSurface.html) |
| `DistributedPipe_1D` | `GenericPipe`, with one wall surface. Kept for existing models |
| `Lumped` | A volume model that you write. The volumes of the library do not offer these models |

If the coefficient should follow the flow, use the [single-phase](Nus_SinglePhase_2Region.html) or the [boiling](Alphas_TwoPhase_4Region.html) models.

## Equations

Heat flow into the fluid from one wall surface of area $A$, in one segment of one pipe. The heat port carries the sum over all parallel pipes:

$$\dot Q = C_F\, \frac{\alpha A}{1 + \alpha A\, R_{add}}\,(T_w - T_f) + \sigma\, \varepsilon\, A\,(T_w^4 - T_f^4)$$

- `Alphas`: $\alpha$ is `alpha0`, or `alphas0` with one value for each segment and surface.
- `Nus`: $\alpha = Nu\, \lambda / L$ with the thermal conductivity $\lambda$ of the fluid and the hydraulic diameter $L$, or with values of your own.
- `Ideal`: $T_w = T_f$. The heat flow follows from the balances of wall and fluid.
- `Lumped.Nus_SinglePhase_2Region`: Nusselt number 4.36 for laminar and $0.023\,Re^{0.8} Pr^{0.4}$ for turbulent flow, joined as described for the [pipe](Nus_SinglePhase_2Region.html#equations).
- `PhaseInterface.Alphas`: $\dot Q = \alpha A\,(T_{liquid} - T_{vapor})$, positive from liquid to vapor. The temperatures are those of the two heat ports.

$C_F$ is the correction factor `CF`. The added resistance $R_{add}$ (`R_add`, zero unless set) exists only for the pipe with any number of wall surfaces. Radiation with the emissivity $\varepsilon$ is off unless `use_RadHT = true`; it exists there and in `Lumped`.

{{figure wall-layers | Temperature from the wall to a fluid at 20 °C. The figure uses the equation above for 1 m² with a correction factor of 1.}}

## Assumptions and limits

| Quantity | Range | Outside |
| --- | --- | --- |
| Given coefficient or Nusselt number | Any value that you justify | Not checked. It stays the same at zero flow, in reverse flow and in a boiling fluid |
| Added resistance | Zero or more | A negative value can make the heat flow infinite |
| Radiation | Gas that absorbs, or a wall that sees only surfaces at the fluid temperature | The other side is always the fluid at its mean temperature. Radiation between two walls needs its own model |

- The added resistance has no heat capacity.
- `CF` and `R_add` act on convection only, not on radiation.

## Use

- **In the pipe,** set `use_HeatTransfer = true`, choose the model as `HeatTransfer` and connect `heatPorts[segment, surface]`.
- **Several wall surfaces:** give the area of each one in the geometry. In `StraightPipe`, `surfaceArea` has one entry for each surface; without your values all but the first have no area and pass no heat.
- **Set the coefficient.** The default of `alpha0` is zero. The default of `Nus`, 7.54, is for developed laminar flow between wide parallel plates of one temperature. A round tube has 3.66 at a uniform wall temperature and 4.36 at a uniform heat flux [Lienhard2024].
- **`R_add` belongs to one segment,** not to the whole pipe: divide a fouling factor in m²·K/W by the area of that segment, as the example does.
- **`Ideal` with a fixed wall temperature:** wall and fluid share one temperature, so its initial value can be prescribed only once. Start the fluid at the wall temperature and set `energyDynamics = DynamicFreeInitial` in the pipe.
- **Own length or conductivity in `Nus`:** with `use_DefaultDimension = false` also set `dimension0`, and with `use_LambdaState = false` also set `lambda0`. Both are zero by default; a length of zero stops the run.

## Example

Water at 0.1 kg/s and 20 °C is heated in a tube of 20 mm and 10 m with a wall at 80 °C. The coefficient is 2000 W/(m²·K) and the fouling factor 2·10⁻⁴ m²·K/W.

{{code given-coefficient.mo}}

The first segment takes up 4434 W, and the water leaves at 71.4 °C. The conductance of a segment is 89.8 W/K; without fouling it would be 125.7 W/K.
