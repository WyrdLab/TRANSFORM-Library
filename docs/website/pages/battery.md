---
title: Battery
class: TRANSFORM.Electrical.Batteries.SimpleBattery
kind: component
summary: This model stores electrical energy. It takes up or gives the power you ask for, as far as its limits of power and energy allow.
limit: No losses. The energy that comes out is the energy that went in, which no real battery reaches.
scope:
  code: Limits of power and energy
  calculation: No refinement of the time step recorded
none:
  calculation: No refinement of the time step has been recorded. The battery has no division in space, so only the error in time is left. With a constant power the energy is a straight line, and only the moment of reaching a limit has an error.
  validation: No measurement of a battery has been compared.
checks:
- kind: code
  what: "Stored energy of a battery of 0.5 to 2 kWh, charged until it is full and discharged until it is empty. The wanted power is above the maximum, between the limits and below the minimum"
  reference: Energy balance, by hand
  test: TRANSFORMTest.Electrical.Battery_Sensors
  vars: ["unitTests.x[1]"]
  unit: MJ
  page: generators
- kind: code
  what: "The same: power into the battery"
  reference: Limits, by hand
  test: TRANSFORMTest.Electrical.Battery_Sensors
  vars: ["unitTests.x[2]"]
  unit: W
  page: generators
not_covered: |
  - The moments at which the battery gets full or empty; energy and power are compared at 12 times.
  - A wanted power that changes smoothly, such as a sine.
---
## Equations

The wanted power $P_{set}$ is the input `W_setpoint`, positive to charge and negative to discharge. The battery limits its size $|P_{set}|$ with the maximum and the minimum of the direction. While it is neither full nor empty:

$$|P| = \begin{cases} 0 & |P_{set}| \le P_{min} \\ \min(|P_{set}|,\ P_{max}) & |P_{set}| > P_{min} \end{cases}$$

$$\frac{dE}{dt} = P, \qquad E_{min} \le E \le E_{max}$$

- $P$ is the power into the battery and equals `port.W`. It is 0 while the battery is full and $P_{set}$ is positive, or empty and $P_{set}$ negative.
- $P_{max}$ and $P_{min}$ are `chargePower_max` and `chargePower_min`, or `dischargePower_max` and `dischargePower_min`, all entered as positive numbers.
- $E$ is the stored energy in J. $E_{max}$ and $E_{min}$ come from `capacity_max` and `capacity_min`, which are entered in W·h.

## Assumptions and limits

- **No losses.** Neither charging, discharging nor waiting costs energy.
- **Full power to the last moment.** A real battery takes less power when it is nearly full; this one switches to zero at once.
- **No voltage, temperature or aging.** The capacity does not change.
- **The frequency** has no effect on the battery. It comes from the grid.

## Use

{{figure battery-day | A battery that starts with 20 % of its capacity. Wanted: 30 MW into the battery for 5 h, 4.5 MW for 2 h, then 40 MW and 4.5 MW out of it. The figure solves the equations of the model in the browser.}}

- **Connect** `port` to a component that sets the frequency, such as a [grid](../Grid.html), or a generator with inertia. That component takes up the difference between the wanted and the actual power.
- **Read `port.W`,** not the set point, for the actual power. It is negative while the battery supplies power. There is no message when the battery is full or empty.
- **Units.** The capacity is in W·h: 100 MWh is `100e6`, the default. `E`, `E_min` and `E_max` are in J.
- **No limit of the power** is set by default. Give both maximum powers.
- **Below the minimum the power is zero,** not the minimum.
- **Start.** `capacityFrac_start` counts from `capacity_min`: 0 is empty and 1, the default, is full, so a battery with default values cannot charge at first. Values outside 0 to 1 stop the run with a message.
- **State of charge** for a controller: `(E - E_min)/(E_max - E_min)`.

## Example

A battery of 100 MWh that is 20 % full takes up a surplus for 5 h and then feeds the grid. It is limited to 25 MW. Copy the model into a new file and run it.

{{code battery.mo}}

The battery is full after 3.2 h and empty after 9 h. By hand: 80 MWh of free capacity over 25 MW, and 5 h plus 100 MWh over 25 MW. The grid receives 25 MW for 4 h, although 40 MW are wanted for 7 h.

## Implementation

Reaching a limit is an event, at which the solver stops and starts again. The energy passes the limit by a trace: 0.7 J in a battery of 1 MWh that is charged with 1 MW, in OpenModelica with a tolerance of 10⁻⁶.
