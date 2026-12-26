---
title: Thermocline storage tank
class: TRANSFORM.Fluid.Volumes.Thermocline
kind: component
summary: This model stores heat in one tank with hot liquid above cold liquid. It calculates how the boundary between them moves while the tank is charged at the top or discharged. Use it for the energy balance of a storage tank in a plant model.
limit: The boundary stays sharp. In a real tank it grows into a layer of mixed temperature, so the outlet temperature drifts before the tank is full or empty. The model shows more usable heat than the tank has.
scope:
  code: Pressure at the bottom
  calculation: No refinement of the time step recorded
  validation: No measurement compared yet
none:
  calculation: No refinement of the time step has been recorded. The two zones are not divided, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare level and stored heat.
  validation: No measurement has been compared yet. A measured outlet temperature of a real tank would show how much the spread of the boundary matters.
checks:
- kind: code
  what: "Pressure at the bottom of the tank above that of the surface, while gravity doubles"
  reference: "$g(\\rho_u L_u + \\rho_l L_l)$ for the heights $L$ of the zones, by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Tanks
  vars: ["unitTests.x[4]"]
  scale: 100
  unit: "%"
  page: gravity
not_covered: |
  - The movement of the boundary and the stored heat. The example below compares them with a balance by hand.
  - Discharge, and a change of direction during a run.
---
## Equations

The upper zone and the lower zone are two [mixed tanks](ExpansionTank.html) of the same cross-section $A$, one on top of the other. Each has a balance of mass and energy. No heat and no mass pass between them.

`m_flow_upper` gives the mass flow rate $\dot m_u$ into the top. The model lets the same volume out at the bottom:

$$\dot m_l = \dot m_u \frac{\rho_l}{\rho_u}$$

$\rho_u$ and $\rho_l$ are the densities of the liquid that passes the upper and the lower port. The tank stays full as long as each zone keeps its temperature. The boundary between the zones, as a fraction $f$ of the volume, and the heat stored in the upper zone are

$$f = \frac{V_u}{V_u + V_l}, \qquad E = m_u \left(h_u - h(T_{l,start})\right)$$

In the model these are `levelFrac` and `Q_storage`, with `Q_storage_MWt_h` in MWh. The heat counts from the start temperature of the lower zone. A change of temperature in the lower zone is not part of it.

## Assumptions and limits

{{figure thermocline-charge | The tank of the example while it is charged with 50 kg/s of salt at 565 °C.}}

- **Sharp boundary.** Heat conduction, mixing by the inlet jet and heat that flows down the wall are not calculated.
- **Each zone is mixed.** If the inlet temperature changes during the charge, the whole hot zone takes the mean. Its volume then changes with the density: compare `V_total` with $A$ times `length`.
- **No heat loss** through the wall or the roof.
- **The lighter liquid belongs on top.** The model does not check this, and it does not turn the layers over.
- **A zone that is empty** ends the run with a message. Stop the flow while `levelFrac` is between 0 and 1.
- **One phase.** Boiling is not calculated.

## Use

- **Flow:** `m_flow_upper` above 0 charges at the top. A negative value takes hot liquid out at the top and lets cold liquid in at the bottom.
- **Connections:** the model sets the flow at both ports, like a pump. Connect each port to a component that gives a pressure, such as a volume or a boundary, not to another pump.
- **Pumping power** is not calculated.
- **Start:** set `levelFrac_start`, `T_start_upper` and `T_start_lower`. `levelFrac_start` must be above 0 and below 1: both zones need some liquid. In a tank that is all cold, start with a thin upper zone.
- **Medium:** choose a liquid whose density falls with the temperature, such as a salt or an oil.

## Example

A tank of 20 m² and 10 m holds nitrate salt: a tenth at 565 °C, the rest at 300 °C. For one hour, 50 kg/s of salt at 565 °C enter at the top. Copy the model into a new file and run it.

{{code thermocline.mo}}

The boundary moves from 10 % to 62 % of the tank, and the stored heat rises from 3.9 to 24.0 MWh. At the bottom 54.9 kg/s leave, more than enter, because cold salt is denser. By hand, 180 t of salt cooled from 565 to 300 °C give 403 kJ/kg, or 20.1 MWh.
