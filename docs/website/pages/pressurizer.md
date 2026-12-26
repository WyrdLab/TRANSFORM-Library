---
title: Pressurizer
class: TRANSFORM.Fluid.Volumes.Pressurizer
kind: component
summary: This model calculates pressure and level of a closed vessel with water below its steam. Liquid and vapor share one pressure, but each has its own temperature. Water can enter and leave at the bottom, steam at the top, with spray, heaters and heat to the wall.
limit: The liquid has one temperature. Cold water that enters at the bottom counts as mixed at once with the hot water at the surface. If it stays below in your vessel, switch the exchange at the surface off.
scope:
  code: Energy of the spray, outflow, vessel shapes, static head, trace substances
  calculation: No refinement of the time step recorded
  validation: Water pushed into and drawn from a small steel tank
none:
  calculation: No refinement of the time step has been recorded. The two regions are not divided, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare pressure and level.
checks:
- kind: code
  what: "Pressure after 50 kg of subcooled spray into a saturated vessel at 70 bar, where it falls by 1.07 bar"
  reference: Vessel of the Modelica Standard Library with liquid and vapor in equilibrium
  test: TRANSFORMTest.Fluid.Volumes.Pressurizer_Spray
  vars: ["unitTests.x[5]"]
  unit: Pa
  page: pressurizer-spray
- kind: code
  what: "Energy that the fluid gains from subcooled, two-phase and superheated spray"
  reference: Energy that the spray brings
  test: TRANSFORMTest.Fluid.Volumes.Pressurizer_Spray
  vars: ["unitTests.x[6]"]
  scale: 100
  unit: "%"
  page: pressurizer-spray
- kind: code
  what: "Level in the shapes with round ends, from empty to full"
  reference: Volume of a spherical cap, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.DrumCaps_EmptyAndFull
  vars: ["unitTests.x[2]", "unitTests.x[4]", "unitTests.x[6]"]
  scale: 1000
  unit: mm
  page: vessel-shapes
- kind: code
  what: "Pressure at the bottom of the vessel above that of the vapor, while gravity doubles"
  reference: "$\\rho g$ times the level, by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Tanks
  vars: ["unitTests.x[6]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Pressure of a saturated vessel at 70 bar that gives off 150 kg of steam in 100 s, and of one that gives off 600 kg of water, both with `allowFlowReversal = false`"
  reference: Balances of mass and energy, solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Pressurizer_NoFlowReversal
  result: "61.012 and 68.153 bar, 61.012 and 68.154 bar by the balances."
  page: pressurizer-spray
- kind: code
  what: "Trace substance in liquid and vapor of `Pressurizer_withWall`, in the vapor of `Pressurizer` after 100 s of steam flowing out, and in `Pressurizer_Simple`"
  reference: Mixing by hand, and balances solved outside Modelica
  test: TRANSFORMTest.Fluid.Volumes.Pressurizer_Trace
  result: "Within 0.05 %."
  page: trace-substances
- kind: code
  what: "Wall temperature in `Pressurizer_withWall`: its start, and a wall that is heated and gives nothing to the fluid"
  reference: Saturation temperature, and one heat capacity by hand
  test: TRANSFORMTest.Fluid.Volumes.Pressurizer_WallStart
  result: "Start 558.98 K, 558.98 K by IAPWS-IF97. After 400 s the heated wall is at 501.28 K, 501.28 K by hand."
  page: pressurizer-spray
- kind: validation
  what: "Pressure while cold water is pushed into a steel tank of 1.14 m at 7 bar. The measured pressure rises by 1.53 bar."
  reference: Measured pressure [Kim1984], read from the figures of [Takasuo2006]
  test: TRANSFORMTest.Experiments.Pressurizer_Surge
  vars: [insurge.p]
  scale: 1.0e-5
  unit: bar
  page: experiments/pressurizer
- kind: validation
  what: "Pressure while and after hot water is drawn from the same tank at 8.7 bar. The measured pressure falls by 0.52 bar."
  reference: Measured pressure [Kim1984], read from the figures of [Takasuo2006]
  test: TRANSFORMTest.Experiments.Pressurizer_Surge
  vars: [outsurge.p]
  scale: 1.0e-5
  unit: bar
  page: experiments/pressurizer
- kind: validation
  what: "Pressure 64 s after the cold water has stopped"
  reference: Measured pressure [Kim1984], read from the figures of [Takasuo2006]
  test: TRANSFORMTest.Experiments.Pressurizer_Surge
  result: "0.45 bar too high. The model of the test has no heat loss to the room and no heat flow along the wall."
  page: experiments/pressurizer
not_covered: |
  - A vessel of the size and pressure of a power plant.
  - Exchange at the liquid surface, the heaters, and flow that reverses at the spray port.
  - Pressure and level of `Pressurizer_withWall` and `Pressurizer_Simple`.
references:
- {key: Kim1984, text: "S. Kim. *An Experimental and Analytical Model of a PWR Pressurizer During Transients.* Thesis, Massachusetts Institute of Technology, 1984. As cited in the next reference."}
- {key: Takasuo2006, text: "E. Takasuo. *Modeling of Pressurizer Using APROS and TRACE Thermal Hydraulic Codes.* VTT Tiedotteita 2339, Espoo, 2006. Section 3.2, Figures 49 and 51. [Report](https://publications.vtt.fi/pdf/tiedotteet/2006/T2339.pdf)"}
- {key: Frick2018, text: "K. Frick. *Modeling and Design of a Sensible Heat Thermal Energy Storage System for Small Modular Reactors.* North Carolina State University, 2018. Equations 3.1, 3.2, 3.6 and 3.7."}
---
## Choosing

| Case | Class |
| --- | --- |
| Fast change of level or pressure; vapor that gets hotter than its boiling point | `Pressurizer` |
| The same, with a wall of one temperature that stores heat | `Pressurizer_withWall` |
| Slow changes; the quickest model to set up | `Pressurizer_Simple`: both phases always at the boiling point |

`Pressurizer_Simple` mixes liquid and vapor completely, so vapor that is compressed condenses at once. In the example below its pressure rises by 0.5 bar, that of `Pressurizer` by 21 bar.

## Equations

Liquid (index l) and vapor (v) share the pressure $p$ and fill the vessel, $V_l + V_v = V$. Each has a balance of mass $m$ and internal energy $m u$. For the liquid:

$$\frac{d m_l}{d t} = \dot m_{surge} + \dot m_{spray,l} + \dot m_{condensed} + \dot m_{drops} - \dot m_{bubbles} + \dot m_{surface}$$

$$\frac{d (m_l u_l)}{d t} = \sum \dot m_i h_i + Q_{heater} + Q_{wall,l} + Q_{surface} - p \frac{d V_l}{d t}$$

The vapor has the same form. What leaves one region enters the other. $\dot m_{spray,l}$ is the liquid part of the spray. The flows between the regions are:

- **Bubbles** leave a boiling liquid with steam quality $x_l$, and **drops** leave wet vapor with steam quality $x_v$, within the time constants $\tau$:

$$\dot m_{bubbles} = \frac{x_l m_l}{\tau}, \qquad \dot m_{drops} = \frac{(1 - x_v)\, m_v}{\tau}$$

- **Surface** of area $A$: $\dot m_{surface} = \alpha_D A (T_v - T_l)$ carries steam, $Q_{surface} = \alpha A (T_v - T_l)$ carries heat only.
- **Spray** below the boiling point condenses the vapor that it needs to reach the boiling point. With the enthalpies $h_s$ of the spray, $h_f$ of boiling water and $h_v$ of the vapor:

$$\dot m_{condensed} = \dot m_{spray}\, \frac{h_f - h_s}{h_v - h_f}$$

The pressure at `surgePort` is $p$ plus the weight of the liquid up to the level. Spray and steam port are at $p$.

`Pressurizer_Simple` has one balance of mass and one of energy for the whole vessel, with both phases saturated [Frick2018].

## Assumptions and limits

- **One temperature in each region.** Hot water that floats on cold water, and layers in the vapor, are not calculated.
- **Spray acts at once.** Subcooled spray reaches the boiling point as it enters, without a delay for the fall of the drops. Two-phase spray splits into liquid and vapor, and superheated spray joins the vapor.
- **Flat ends take no heat.** The wall area is that of the side and of round caps. In `Integral`, the wall of the lower cylinder does not count either.
- **A vessel that runs full:** the pressure rises steeply until the run stops at the limit of the steam tables. The shapes with a round top also stop with a message when there is more liquid than volume.
- **One pure two-phase fluid.** Trace substances pass between the regions with the bubbles, the drops and the condensed steam: nothing stays behind in evaporating water. In `Pressurizer_Simple` they are mixed evenly over liquid and vapor.
- **`Pressurizer_Simple`** stops with a message when the vessel is full of liquid or has none. Its two ports are at the pressure of the vessel, without the weight of the liquid.

## Use

{{figure pressurizer-events | What acts in each event, and the closure model that sets it.}}

### Closure models

Every closure model has to be chosen. They are in `Fluid.Volumes.BaseClasses.BaseDrum`.

| Closure model | What to give | Without it |
| --- | --- | --- |
| `DrumType` | The shape: `SimpleCylinder`, `Traditional` (two round ends), `Traditional_topcap`, `Integral` (inside the head of a reactor vessel) | Must be chosen; it sets the volume |
| `BulkEvaporation`, `BulkCondensation` | `tau`, the time that bubbles and drops take to leave their region. With the default of 0.0001 s they leave at once | Must be chosen |
| `HeatTransfer_WV`, `HeatTransfer_WL` | `alpha0`, wall to vapor and wall to liquid | 0: no heat |
| `MassTransfer_VL`, `HeatTransfer_VL` | `alphaD0` and `alpha0` at the surface | 0: nothing passes |

- **Heat to the wall decides** in a small vessel. In the experiment below, steam that condenses on the steel (10 000 W/(m²·K)) keeps the pressure below 9 bar. Without this heat it would reach 23 bar.
- **Exchange at the surface:** leave it at 0 when cold water enters at the bottom and stays below the hot water. With 0.001 kg/(s·m²·K) and 100 W/(m²·K) the pressure of the same case falls to 0.55 bar, where 8.5 bar were measured.

### Connections and start

- **Wall:** connect `heatPort_WV` and `heatPort_WL` to wall models. An open port is an insulated wall, but only with an `alpha0` above 0: with 0 the run fails.
- **Heaters:** connect a heat source to `liquidHeater`.
- **Closed ports:** leave `sprayPort` or `steamPort` open when it carries no flow.
- **Defaults of the start** come from `inner TRANSFORM.Fluid.System system`. Set `p_start` and `Vfrac_liquid_start`, and `energyDynamics` and `massDynamics` to `FixedInitial`. Both regions then start at the boiling point.
- **`Pressurizer_withWall`:** the wall starts at `T_wall_start`, the boiling point unless you set it, if nothing connected to it fixes its temperature. The steam port is `reliefPort`, and `heatTransfer_wall` is the outside of the wall.
- **Trace substances** start at 0. Set `C_liquid_start` and `C_vapor_start`, in `Pressurizer_Simple` `C_start`, per kg of fluid.
- **`Pressurizer_Simple`** has no closure models. Set `V_total`, `p_start` and the share of vapor `alphaV_start`, and give the heaters with `Q_heaters`.

## Example

An insulated pressurizer of 12 m at 155 bar is 60 % full. For 60 s, water of 320 °C enters at 20 kg/s. Copy the model into a new file and run it.

{{code pressurizer.mo}}

The level rises from 7.20 to 7.67 m, and the pressure from 155.0 to 176.5 bar. The vapor is 6 K hotter than its boiling point at the end. By hand, with vapor compressed at constant entropy and the water mixed: 176.5 bar.
