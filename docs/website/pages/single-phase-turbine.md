---
title: Turbine for gases
class: TRANSFORM.Fluid.Machines.Turbine_SinglePhase_Stodola
kind: component
summary: This model calculates flow, outlet enthalpy and shaft power of a turbine with many stages that expands a gas. The flow follows Stodola's law and the outlet enthalpy an isentropic efficiency that you set.
limit: Sized at one nominal point. In normal running the efficiency does not change with load or speed unless you give it as a function, and reverse flow is not that of a real turbine.
scope:
  code: Flow law, part load, energy balance, start from rest
  calculation: No refinement of the time step recorded
  validation: No measurement of a real turbine compared yet
none:
  calculation: No refinement of the time step has been recorded. The turbine has no division in space and stores nothing. In a transient, repeat the run with a tenfold smaller solver tolerance and compare flow and power.
  validation: No measurement of a real turbine has been compared yet. Compare flow and power at part load with the map of your turbine.
checks:
- kind: code
  what: "Flow of superheated steam at the nominal point, outlet at 50 % and 95 % of the inlet pressure, and sized by density: deviation"
  reference: Nominal flow
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_Nominal
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[6]"]
  unit: "%"
  scale: 100
  page: turbine-energy-balance
- kind: code
  what: "Flow of air with admission over part of the arc, 0.5 and 0.8, with and without Stodola's law"
  reference: Nominal flow times the ratio of the arcs
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_PartialArc
  vars: ["unitTests.x[3]", "unitTests.x[4]"]
  page: turbine-energy-balance
- kind: code
  what: "Flow of air with a given coefficient Kt_constant"
  reference: Stodola's law by hand
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_PartialArc
  vars: ["unitTests.x[5]"]
  page: turbine-energy-balance
- kind: code
  what: "Flow of air sized from a start enthalpy and by density, and of a flue gas sized by temperature"
  reference: Nominal flow
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_EnthalpyStart
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[7]"]
  page: turbine-energy-balance
- kind: code
  what: "Flow of air with a separate nominal temperature"
  reference: Nominal flow times the root of the density ratio
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_EnthalpyStart
  vars: ["unitTests.x[6]"]
  page: turbine-energy-balance
- kind: code
  what: "Shaft power of air from 10 bar and 580 K, isentropic efficiency 0.8, mechanical efficiency from 1 to 0.8: deviation"
  reference: Ideal gas by hand, with the flow of the model
  test: TRANSFORMTest.Fluid.Machines.Turbine_MechanicalEfficiency
  vars: ["unitTests.x[4]"]
  unit: "%"
  scale: 100
  page: turbine-energy-balance
- kind: code
  what: "Flow of helium, inlet pressure up to 1.5 times the nominal value: from 0.0022 kg/m³ on by Stodola's law, and from 20 bar on with use_Stodola = false"
  reference: Stodola's law, and nominal flow times inlet pressure over nominal inlet pressure, by hand
  test: TRANSFORMTest.Fluid.Machines.StodolaTurbines_LowDensity
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: turbine-energy-balance
- kind: code
  level: system
  what: "Speed of a rotor without a load, started from rest and from backward rotation. Up to 880 rad/s"
  reference: Balance of the shaft in closed form, and integrated outside the library
  test: TRANSFORMTest.Fluid.Machines.Turbines_StartFromRest
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[6]"]
  unit: rad/s
  page: turbine-energy-balance
- kind: code
  level: system
  what: "Outlet temperature of helium in the first of these starts"
  reference: Ideal gas by hand
  test: TRANSFORMTest.Fluid.Machines.Turbines_StartFromRest
  vars: ["unitTests.x[4]"]
  unit: K
  page: turbine-energy-balance
not_covered: |
  - Measurements of a real turbine.
  - Reverse flow through the turbine.
  - Power with a heat capacity that changes with temperature.
references:
- {key: Dixon1998, text: "S. L. Dixon. *Fluid Mechanics and Thermodynamics of Turbomachinery*, 4th edition. Butterworth-Heinemann, 1998. Equation 4.32."}
---
## Equations

Flow by Stodola's law [Dixon1998], with admission over the part $a$ of the arc:

$$\dot m = K_t\, a \sqrt{p_{in}\, \rho_{in}}\, \sqrt{1 - \left(\frac{p_{out}}{p_{in}}\right)^2}$$

$K_t$ is calculated so that the nominal flow passes at the nominal pressures, inlet density and arc. For an ideal gas at the same pressure ratio the flow is then proportional to $p_{in}/\sqrt{T_{in}}$. With `use_Stodola = false` the flow is proportional to the inlet pressure and the arc, and the outlet pressure has no effect.

Outlet enthalpy and shaft power, with $h_{is}$ behind an expansion at constant entropy:

$$h_{out} = h_{in} - \eta_{is}\, (h_{in} - h_{is}), \qquad W = \eta_m\, \dot m\, (h_{in} - h_{out})$$

## Assumptions and limits

- **Efficiency.** `eta_is` and `eta_mech` are inputs, 1 by default. They do not follow load or speed by themselves, except at low speed, see below.
- **Partial arc.** `partialArc` lowers the flow without a loss of efficiency. For throttling put a valve before the turbine.
- **Outlet pressure above the inlet pressure.** By Stodola's law the flow turns backward, and the results are not those of a real turbine. Near equal pressures the root is replaced by a smooth curve of finite slope.
- **Choked flow** has no equation of its own. When the outlet pressure is small against the inlet pressure, it hardly changes the flow.
- **No inertia.** Connect an inertia to a shaft.
- **Low speed.** Below `omega_small`, 1 rad/s by default, the efficiency falls to 0 with the speed. At rest the turbine gives a torque and no power, so that a shaft starts from rest. A shaft that turns backward is braked, and its power heats the gas. The default only keeps the torque finite, and near rest it is far too large. For a start set `omega_small` to the rated speed: at the nominal point the torque then falls in a straight line from twice the rated torque at rest.
- **Medium.** Any medium with the function `isentropicEnthalpy`, such as the ideal gases of `Modelica.Media`. For steam use the [steam turbine](SteamTurbine.html).

## Use

### Flow and pressures

{{figure turbine-flow | Ideal gas, outlet at 40 % of the inlet pressure at the nominal point. The dashed curve is that of the nominal inlet.}}

### Data

- Set `m_flow_nominal`, `p_inlet_nominal`, `p_outlet_nominal` and `T_nominal`. By default they are the start values, and the start value of the flow is 0. If $K_t$ is calculated from them, the run stops with a message when the nominal outlet pressure is not below the nominal inlet pressure.
- With `use_T_nominal = false` the inlet density `d_nominal` takes the place of `T_nominal`. With `use_NominalInlet = false` you give $K_t$ yourself in `Kt_constant`.
- `partialArc` is 1 when nothing is connected.
- For an efficiency that follows the load, give `eta_is` an expression of your own.

### Connections

- The turbine holds no fluid. The pressures at both fluid ports come from the parts next to it, such as volumes or boundaries.
- `shaft_a` and `shaft_b` are the two ends of one shaft. Something on the shaft must fix the speed or hold an inertia. The speed does not change the flow, and the efficiency only below `omega_small`.

## Example

Helium of 850 °C and 70 bar expands in a turbine while the pressure behind it rises from 28 to 49 bar.

{{code single-phase-turbine.mo}}

At 28 bar the turbine passes the nominal 100 kg/s and gives 157.9 MW. At 49 bar it passes 77.9 kg/s and gives 53.3 MW.
