---
title: Boiler drum
class: TRANSFORM.Fluid.Volumes.BoilerDrum
kind: component
summary: This model calculates pressure, level and temperatures of a drum that separates the steam of a boiler from its water. It has ports for risers, downcomers, feedwater, steam and blowdown, and a wall that stores heat. Water and steam share one pressure, but each has its own temperature.
limit: The separation of steam and water follows a formula with one exponent, not the design of your separators. Water that is carried along with the steam to the turbine is not a result to rely on.
scope:
  code: Start, wall heat loss, trace substance, static head, shapes
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The two regions are not divided, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare pressure and level.
  validation: No measurement of a drum has been compared yet, neither a steady state nor a change of load.
checks:
- kind: code
  what: "Mass of steam and of water at the default start, 50 bar"
  reference: Volumes and saturated densities, steam properties of another code
  test: TRANSFORMTest.Fluid.Volumes.BoilerDrum_VaporStart
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: volume-energy-balance
- kind: code
  what: "Temperature and heat loss of the wall that cools to the outside for 10 000 s"
  reference: Exponential cooling, by hand
  test: TRANSFORMTest.Fluid.Volumes.BoilerDrum_WallLoss
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: vessel-wall-heat
- kind: code
  what: "Trace substance in a closed drum while steam condenses at the surface"
  reference: "Balance: no change"
  test: TRANSFORMTest.Fluid.Volumes.BoilerDrum_TraceCondensation
  vars: ["unitTests.x[2]"]
  scale: 100
  unit: "%"
  page: boiler-drum-trace
- kind: code
  what: "Pressure at the risers and at the downcomers above that of the steam, while gravity doubles"
  reference: "$\\rho g$ times the height of water above the port, by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Vessels
  vars: ["unitTests.x[1]", "unitTests.x[4]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Level in `Traditional`, `Integral` and `Traditional_topcap`, from empty to full"
  reference: Volume of a spherical cap, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.DrumCaps_EmptyAndFull
  vars: ["unitTests.x[1]", "unitTests.x[3]", "unitTests.x[5]"]
  scale: 1000
  unit: mm
  page: vessel-shapes
- kind: code
  what: "Wetted wall and height of the vapor in `SimpleCylinder`"
  reference: Volume of a cylinder, by hand
  test: TRANSFORMTest.Fluid.Volumes.Geometry_Cylinders
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: vessel-shapes
not_covered: |
  - The separation of the riser flow, and boiling in the water.
  - The rates of condensation and heat transfer at the surface of the water.
  - Heat between the wall and the two regions, and the heat ports.
  - Trace substances with flow through the ports.
---
## Choosing

| Case | Class |
| --- | --- |
| A drum with risers and downcomers | `BoilerDrum` |
| A vessel with a surge line, spray and heaters | [`Pressurizer`](Pressurizer.html) |
| Level and areas of a vessel, for a model of your own | `SimpleCylinder` (flat ends), `Traditional` (two round ends), `Traditional_topcap` (round top), `Integral` (two cylinders and a round top) |

The four shapes of `Fluid.Volumes.ClosureModels.Geometry.DrumTypes` turn a liquid volume into a level and areas. They do not fit into `BoilerDrum`, which takes a cylinder, lying or upright, as its `Geometry`.

## Equations

Water (index l) and steam (v) share the pressure $p$ and fill the drum. Each has a balance of mass $m$ and internal energy $m u$ with everything that flows in and out, the heat from the wall and the work $p\, dV/dt$. What leaves one region enters the other.

**Riser flow.** The mixture from the risers has the steam quality $x_r$. Steam with the quality $x_{sep}$ goes to the vapor and the rest to the water:

$$\dot m_{r,v} = \dot m_r \frac{x_r}{x_{sep}}, \qquad x_{sep} = 1 - \left(\frac{\rho_v}{\rho_l}\right)^{\eta_{sep}}$$

$\rho$ is the density of each region and $\eta_{sep}$ is `eta_sep`. A larger exponent means drier steam. At 70 bar and $\eta_{sep} = 1$, $x_{sep}$ is 0.95. Riser steam that is drier than $x_{sep}$ goes to the vapor completely. When the flow turns, the risers draw liquid.

**Between the regions.** Bubbles leave boiling water, drops leave wet steam, and steam condenses at the surface $A$ of water below the boiling temperature $T_s$:

$$\dot m_{bubbles} = \frac{x_l m_l}{\tau_e}, \qquad \dot m_{drops} = \frac{(1 - x_v) m_v}{\tau_c}, \qquad \dot m_{surface} = \alpha_M A (T_s - T_l)$$

$x_l$ and $x_v$ are the steam qualities of the regions. $\tau_e$, $\tau_c$ and $\alpha_M$ are `tau_eBulk`, `tau_cBulk` and `alphaM_VL`. Heat into the water, $\alpha_{VL} A (T_v - T_s)$ with $\alpha_{VL}$ = `alpha_VL`, passes only from superheated steam.

**Wall** with one temperature $T_w$ and the heat capacity $C_w$:

$$C_w \frac{d T_w}{d t} = \alpha_l A_l (T_l - T_w) + \alpha_v A_v (T_v - T_w) + \alpha_o A_o (T_o - T_w)$$

$A_l$ and $A_v$ are the inner areas in contact with water and steam, $A_o$ is the outer area and $T_o$ the temperature outside.

## Assumptions and limits

- **Water and steam are each mixed.** Feedwater cools all the water at once.
- **Bubbles below the surface** swell the level only through the steam quality of the water region. Separate rise of the bubbles is not calculated beyond the time constant.
- **The steam at `steamPort`** has the state of the vapor region. In the example below it is wet, with a steam quality of 0.98. Steam dryers are not included.
- **One pure two-phase fluid.** Trace substances move with the mass, also with the steam. A substance that stays in the water, such as boron, is carried into the steam too.
- **Empty or full drum:** the run stops with a message.

## Use

### Port heights

{{figure drum-ports | A lying drum of 1.6 m diameter at 70 bar, seen along its axis. The water is at its boiling point.}}

- **Downcomers:** set `portPosition_downcomer` to the height of the port above the bottom. The default is half the height of the drum. In a loop that is driven by the weight of the water, too high a value costs driving pressure.
- **Risers:** `portPosition_riser` is 0, the bottom, unless you set it.
- **Feedwater and blowdown** see the pressure of the steam, without the weight of the water.
- Each port gives a pressure, so connect it to a component that gives a flow, such as a valve, a pump or a resistance.

### Data

- **Wall:** set the density `d_wall` and the heat capacity `cp_wall` of the drum, and the wall thickness `th_wall` in its `Geometry`. All three must be above zero. Set `Twall_start` near the boiling temperature: a wall that starts at the default of 20 °C condenses the steam.
- **Heat to the wall:** `alpha_WL` and `alpha_WV` are 200 W/(m²·K). Condensing steam and boiling water reach much higher values. `alpha_external` is 0, so the drum loses no heat until you set it.
- **Surface:** `alphaM_VL` and `alpha_VL` are 0, so nothing passes at the surface.
- **Heaters or losses of your own:** `use_LiquidHeatPort` and `use_VaporHeatPort` add heat ports.

### Start

Set `p_vapor_start` and `level_start`. Water and steam start at the boiling point. The level counts from the bottom; its default is half the height. For colder water or hotter steam set `T_liquid_start` or `T_vapor_start`. By default these are start values that the tool may change; `energyDynamics = FixedInitial` holds them.

## Example

A lying drum at 70 bar gets 100 kg/s from its risers and 10 kg/s of feedwater at 230 °C. It gives 100 kg/s to the downcomers and 10 kg/s of steam. Copy the model into a new file and run it.

{{code boiler-drum.mo}}

The run starts with all water at its boiling point. The feedwater cools it, and after 300 s the downcomers carry water 5.2 K below the boiling point, at 71.0 bar and a level of 0.79 m. By hand, 90 kg/s of boiling water mixed with 10 kg/s of feedwater is 5.3 K below the boiling point.
