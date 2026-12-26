---
title: Steam turbine
class: TRANSFORM.Fluid.Machines.SteamTurbine
kind: component
summary: This model calculates flow, outlet enthalpy and shaft power of a steam turbine, or of a group of its stages, between two pressures. The flow follows Stodola's law and the outlet enthalpy an isentropic efficiency, which can fall with moisture. A second model joins several of these turbines with taps for extraction.
limit: Sized at one nominal point. The efficiency does not change with load, nor with speed above `omega_small`, and reverse flow is not that of a real turbine.
scope:
  code: Flow law, part load, wet steam, extraction between stages, start from rest
  calculation: No refinement of the time step recorded
  validation: No measurement of a real turbine compared yet
none:
  calculation: No refinement of the time step has been recorded. The turbine has no division in space. In a transient, repeat the run with a tenfold smaller solver tolerance and compare flow and power.
  validation: No measurement of a real turbine has been compared yet. Compare the pressures at the taps and the power at part load with the heat balances of your turbine.
checks:
- kind: code
  what: "Flow at the nominal point, outlet at 50 % and 95 % of the inlet pressure, and steam 5 K above saturation: deviation"
  reference: Nominal flow
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_Nominal
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[5]"]
  unit: "%"
  scale: 100
  page: turbine-energy-balance
- kind: code
  what: "Flow with admission over part of the arc, 0.5 and 0.8, with and without Stodola's law"
  reference: Nominal flow times the ratio of the arcs
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_PartialArc
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: turbine-energy-balance
- kind: code
  what: "Flow with the nominal point from a start enthalpy, superheated and wet steam"
  reference: Nominal flow
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_EnthalpyStart
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: turbine-energy-balance
- kind: code
  what: "The same with a separate nominal temperature"
  reference: Nominal flow times the root of the density ratio
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_EnthalpyStart
  vars: ["unitTests.x[3]"]
  page: turbine-energy-balance
- kind: code
  what: "Efficiency with eta_Baumann, inlet from 37 % of moisture to superheated steam, 60 to 8 bar"
  reference: Calculated with steam properties outside Modelica
  test: TRANSFORMTest.Fluid.Machines.WetSteam_Efficiencies
  vars: ["unitTests.x[1]"]
  page: turbine-energy-balance
- kind: code
  what: "Efficiency with eta_Variable, factor from 0.7 to 0.95 with the load"
  reference: Nominal efficiency times the factor
  test: TRANSFORMTest.Fluid.Machines.WetSteam_Efficiencies
  vars: ["unitTests.x[3]"]
  page: turbine-energy-balance
- kind: code
  what: "Outlet enthalpy in the same runs, and with a constant efficiency, use_Stodola = false"
  reference: Calculated with steam properties outside Modelica
  test: TRANSFORMTest.Fluid.Machines.WetSteam_Efficiencies
  vars: ["unitTests.x[2]", "unitTests.x[4]", "unitTests.x[5]"]
  page: turbine-energy-balance
- kind: code
  level: system
  what: "MultiStageTurbine with two stages at part load and extraction between them: flows, tap pressure and temperature, outlet enthalpy, shaft power"
  reference: Flow law and energy balance of both stages, solved outside Modelica
  test: TRANSFORMTest.Fluid.Machines.MultiStageTurbine_OffDesign
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: turbine-energy-balance
- kind: code
  what: "ReverseVapourEnthalpy: enthalpy in front of it, saturated steam in backward flow"
  reference: Balance by hand, saturated steam from steam properties outside Modelica
  test: TRANSFORMTest.Fluid.FittingsAndResistances.Links_WithoutStorage
  vars: ["unitTests.x[3]"]
  page: fitting-losses
- kind: code
  what: "Flow with use_Stodola = false, inlet pressure up to 1.5 times the nominal value"
  reference: Nominal flow times the pressure ratio
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_LowDensity
  vars: ["unitTests.x[3]"]
  page: turbine-energy-balance
- kind: code
  level: system
  what: "Speed of a rotor without a load, started from rest by two turbine units with a time constant of 3 s: 447 rad/s after 10 s"
  reference: Balance of the shaft in closed form
  test: TRANSFORMTest.Fluid.Machines.Turbines_StartFromRest
  vars: ["unitTests.x[3]"]
  unit: rad/s
  page: turbine-energy-balance
not_covered: |
  - Measurements of a real turbine.
  - Reverse flow through the turbine.
  - A start with the torque of a real turbine at low speed.
references:
- {key: Cooke1985, text: "D. H. Cooke. *On Prediction of Off-Design Multistage Turbine Pressures by Stodola's Ellipse.* Journal of Engineering for Gas Turbines and Power 107(3), 596-606, 1985. [doi:10.1115/1.3239778](https://doi.org/10.1115/1.3239778)"}
- {key: Leyzerovich2005, text: "A. Leyzerovich. *Wet-Steam Turbines for Nuclear Power Plants.* PennWell, 2005. Moisture correction, p. 69."}
---
## Choosing

| Case | Class |
| --- | --- |
| One turbine, or one group of stages without extraction | `SteamTurbine` |
| Several groups in series on one shaft, with extraction between them | `MultiStageTurbine` |
| A volume behind a turbine can push flow back into it, and the turbine should then receive saturated steam instead of water | `ReverseVapourEnthalpy`, between turbine and volume |

For gas use the [turbine for gases](Turbine_SinglePhase_Stodola.html).

## Equations

Flow by Stodola's law [Cooke1985], with admission over the part $a$ of the arc:

$$\dot m = K_t\, a \sqrt{p_{in}\, \rho_{in}}\, \sqrt{1 - \left(\frac{p_{out}}{p_{in}}\right)^2}$$

$K_t$ is calculated so that the nominal flow passes at the nominal pressures, inlet density and arc. With `use_Stodola = false` the flow is proportional to the inlet pressure and the arc, and the outlet pressure has no effect.

Outlet enthalpy and shaft power at speeds above `omega_small`, with $h_{is}$ behind an expansion at constant entropy:

$$h_{out} = h_{in} - \eta_{is}\, (h_{in} - h_{is}), \qquad W = \eta_m\, \dot m\, (h_{in} - h_{out})$$

`Eta_wetSteam` gives $\eta_{is}$:

| Choice | Efficiency |
| --- | --- |
| `eta_Constant` (default) | Constant, 0.85 unless you set it |
| `eta_Baumann` | $\eta_{nom}\, (1 - \alpha\, y)$ with the mean moisture $y$ of inlet and outlet. $\alpha$ is constant, 1 by default [Leyzerovich2005] |
| `eta_Variable` | $\eta_{nom}\, \alpha$ with $\alpha$ as an input, for example a function of the load. No correction for moisture |

## Assumptions and limits

- **Efficiency** changes with moisture, not with load or pressure ratio, and with speed only below `omega_small`.
- **Partial arc.** `partialArc` lowers the flow without a loss of efficiency. For throttling put a valve before the turbine.
- **Outlet pressure above the inlet pressure.** By Stodola's law the flow turns backward, and the results are not those of a real turbine. Near equal pressures the root is replaced by a smooth curve of finite slope.
- **Choked flow** has no equation of its own. When the outlet pressure is small against the inlet pressure, it hardly changes the flow.
- **No moisture is taken out** and no loss at the outlet is calculated.
- **No inertia.** Connect an inertia to a shaft.
- **Low speed.** Below `omega_small`, 1 rad/s by default, the efficiency falls to 0 with the speed. At rest the turbine gives a torque and no power, so that a shaft starts from rest. The default only keeps the torque finite, and near rest it is far too large. For a start set `omega_small` to the rated speed: at constant flow the torque then falls in a straight line from twice the rated torque at rest.
- **`ReverseVapourEnthalpy` does not conserve energy** in reverse flow: it turns whatever comes back into saturated steam. Use it for small and short reverse flows below the critical pressure.
- **Steam properties.** The medium must have two phases, such as water in `Modelica.Media.Water.StandardWater`.

## Use

### Data of `SteamTurbine`

- Set `m_flow_nominal`, `p_inlet_nominal`, `p_outlet_nominal` and `T_nominal`. By default they are the start values, and the start flow is 0 kg/s. With Stodola's law sized at the nominal point, the default, the run stops with a message when the nominal outlet pressure is not below the nominal inlet pressure. `T_nominal` must be on the steam side of saturation.
- For wet or saturated steam a temperature does not fix the density. Set `use_T_nominal = false` and `d_nominal`, or start from an enthalpy (`use_T_start = false`, `h_a_start`).
- `partialArc` is 1 when nothing is connected.
- `eta_mech` is 1 by default.
- In a transient with `energyDynamics` other than steady state, the shaft power follows with the time constants `taus`.
- With `nUnits` above 1, `Q_fracs` shares the shaft power. The shares must add up to 1. Otherwise the shaft gets only their sum of the power, and a warning appears.

### Data of `MultiStageTurbine`

{{figure turbine-stages | Three stages (default). The circles are the volumes at the taps, V_tap each; the lines down are the ports for extraction.}}

- `p_nominal` has one entry more than there are stages, `drain_extract` one less.
- `m_flow_nominal` is the flow through each stage: the flow at the inlet less all extractions before that stage. It only sizes the stages; what you connect to `drain_extract` sets the extraction.
- `T_nominal` is the inlet temperature of each stage. After stage 1 the default is 5 K above saturation. For superheated steam read the temperatures from a first run and enter them. Every entry must be above saturation.
- `eta_is` is constant and the same for all stages.

### Connections

- `SteamTurbine` holds no fluid. The pressures at both fluid ports come from the parts next to it, such as volumes or boundaries.
- `shaft_a` and `shaft_b` are the two ends of one shaft. Something on the shaft must fix the speed or hold an inertia. The speed does not change the flow, and above `omega_small` not the efficiency.
- `ReverseVapourEnthalpy` has the turbine at `port_a` and the volume at `port_b`. In `MultiStageTurbine`, `use_vapourBackflow_b = true` puts it at the outlet.

## Example

Steam of 500 °C expands to 1 bar while its pressure falls from 60 to 42 bar. The efficiency is 0.88, corrected for moisture.

{{code steam-turbine.mo}}

At 60 bar the turbine passes the nominal 100 kg/s and gives 79.0 MW. At 42 bar it passes 69.5 kg/s and gives 52.5 MW.
