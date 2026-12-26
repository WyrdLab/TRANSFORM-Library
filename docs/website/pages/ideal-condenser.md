---
title: Condenser at a given pressure
class: TRANSFORM.Fluid.Volumes.IdealCondenser
kind: component
summary: This model condenses all steam that enters, at a pressure that you give. It calculates the heat that has to be removed for this and the volume of the liquid in the vessel. Use it as the cold end of a steam cycle when the cooling side is not of interest.
limit: The pressure never changes. A loss of cooling water, or more steam than the real condenser can take, has no effect on the turbine.
scope:
  code: Liquid volume, mass, energy, heat flow rate, trace substances
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The vessel is not divided and its pressure is constant, so only the error in time of the liquid volume and the trace substances is left.
  validation: No measurement has been compared yet. The model calculates balances at a given pressure, so compare the heat flow rate and the change of the liquid volume with your data at the same pressure.
checks:
- kind: code
  what: "Liquid volume, heat flow rate and mass in a vessel that fills at 0.2 bar"
  reference: Balances of mass and energy, by hand
  test: TRANSFORMTest.Fluid.Volumes.IdealCondenser_Filling
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: volume-energy-balance
- kind: code
  what: "Heat flow rate, and enthalpy flow rate at the drain, with `set_m_flow = true` and wet steam that falls to half its flow"
  reference: Balances of mass and energy, by hand
  test: TRANSFORMTest.Fluid.Volumes.IdealCondenser_Filling
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: volume-energy-balance
- kind: code
  what: "Heat flow rate for superheated steam that gets hotter, in a vessel of 500 m³"
  reference: Balances of mass and energy, by hand
  test: TRANSFORMTest.Fluid.Volumes.IdealCondenser_Filling
  vars: ["unitTests.x[6]"]
  page: volume-energy-balance
- kind: code
  what: "Internal energy of liquid and vapor in the same vessel"
  reference: Balances of mass and energy, by hand
  test: TRANSFORMTest.Fluid.Volumes.IdealCondenser_Filling
  vars: ["unitTests.x[7]"]
  page: volume-energy-balance
- kind: code
  what: "Trace substances in the drained liquid, in a vessel that fills and with `set_m_flow = true`"
  reference: Balance of a mixed vessel, by hand
  test: TRANSFORMTest.Fluid.Volumes.IdealCondenser_Trace
  result: "After 300 s 3.443 and 3.738 g/kg of the first substance, 3.443 and 3.738 g/kg by hand."
  page: trace-substances
- kind: code
  what: "Liquid volume and mass that start freely: at 34 bar behind a volume of steam, and at 0.2 bar"
  reference: Given start volume, and saturated water and steam of IAPWS-IF97, by hand
  test: TRANSFORMTest.Fluid.Volumes.IdealCondenser_FreeStart
  result: "Within 0.001 %."
  page: volume-energy-balance
not_covered: |
  - Flow that turns around at either port.
  - The stops at a full and at an empty vessel.
  - `massDynamics` as `SteadyStateInitial` or `SteadyState`.
references: []
---
## Equations

The vessel of the volume $V$ holds saturated liquid (l) and saturated vapor (v) at the pressure `p`. With the volume $V_l$ of the liquid, the densities $\rho$ and the specific enthalpies $h$ of both, mass and internal energy are

$$m = \rho_l V_l + \rho_v (V - V_l), \qquad U = \rho_l h_l V_l + \rho_v h_v (V - V_l) - p V$$

The balances of mass and energy, with the steam flow $\dot m_s$ and its enthalpy $h_s$, and the flow $\dot m_d$ at the drain, give the volume of the liquid and the heat flow rate. All flows are positive into the vessel. For steam that flows in and liquid that flows out:

$$\frac{d V_l}{d t} = \frac{\dot m_s + \dot m_d}{\rho_l - \rho_v}, \qquad Q = \frac{d U}{d t} - \dot m_s h_s - \dot m_d h_l$$

$Q$ is `Q_total`. It is negative when heat is removed.

## Assumptions and limits

- **Any steam flow condenses.** The model has no coolant, no tubes and no limit of the heat flow rate.
- **The condensate is at its boiling point.** Subcooling, which a pump behind the condenser may need, is not calculated.
- **Superheated steam** gives off its superheat at once. The vapor in the vessel stays saturated.
- **The run stops with a message** when the vessel is full, or when more is drained than it holds.
- **Trace substances** are mixed evenly over the liquid and the vapor.

## Use

- **Pressure:** `p` has no default. It is a parameter, so it is constant during a run. It has to lie between the triple point and the critical point of the medium.
- **Drain,** at `port_b`, with `set_m_flow`:
    - `false` (default): the port is at the pressure `p`. Connect it to a component that gives the flow, such as a pump. The liquid volume rises and falls with the difference to the steam flow.
    - `true`: the drain takes what enters, so the liquid volume is constant. The port then gives a flow and needs a component that holds a pressure behind it, such as a boundary or a volume. The pressure there can be higher than `p`: the model acts as a pump without power. A pump in your cycle must then not set the flow too.
- **The height of the liquid** does not add to the pressure at the drain. Add an elevation behind it if the pump inlet pressure matters.
- **Heat:** `Q_total` goes to no port. To warm a cooling circuit, use it in an equation, or use the [condenser with coolant tubes](Condenser.html).
- **Start:** `V_liquid_start` is 15 % of `V_total` by default, `C_start` of the trace substances is 0. With `DynamicFreeInitial` these are the start values of the states; `massDynamics = FixedInitial` holds them. The default of `massDynamics` comes from the component `system` of the class `Modelica.Fluid.System`, not from `systemTF`.

## Example

10 kg/s of wet exhaust steam enter a condenser at 0.05 bar, and the pump takes 9 kg/s. Copy the model into a new file and run it.

{{code ideal-condenser.mo}}

The heat flow rate is −21.62 MW, and the liquid volume rises from 7.50 to 8.51 m³ in 1000 s. By hand, 1 kg/s over 994.7 kg/m³ gives 1.005 m³ in 1000 s.
