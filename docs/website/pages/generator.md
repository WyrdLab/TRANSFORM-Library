---
title: Generator
class: TRANSFORM.Electrical.PowerConverters.Generator
kind: component
summary: This model turns the power of a shaft into electrical power and back. The frequency is proportional to the speed of the shaft. On a grid the generator holds the shaft at the matching speed; without a grid the balance of power sets speed and frequency.
limit: The machine cannot fall out of step and has no limit of its power. It cannot start from rest without a grid.
scope:
  code: Power in both directions, speed, inertia
  calculation: No refinement of the time step recorded
none:
  calculation: No refinement of the time step has been recorded. The generator has no division in space, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare speed and power.
  validation: No measurement of a machine has been compared. The efficiency is your input.
checks:
- kind: code
  what: "`Generator` on a grid of 50 Hz, efficiency 0.9, 3 pole pairs, torque from 1000 to −1000 N·m: power of the shaft and electrical power"
  reference: Torque times speed; that times the efficiency, or divided by it when the grid drives the shaft
  test: TRANSFORMTest.Electrical.Generator_GridDriven
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: generators
- kind: code
  what: "The same: speed of the shaft"
  reference: Synchronous speed, 1000 rpm
  test: TRANSFORMTest.Electrical.Generator_GridDriven
  vars: ["unitTests.x[3]"]
  page: generators
- kind: code
  what: "`Generator` with an inertia of 20 kg·m² while the frequency rises from 40 to 50 Hz: power that speeds up the inertia, and electrical power"
  reference: Power balance, by hand
  test: TRANSFORMTest.Electrical.Generator_GridDriven
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: generators
- kind: code
  what: "`Generator_Basic`, efficiency 0.8, the same torque, turning forward and backward: electrical power"
  reference: Power balance, by hand
  test: TRANSFORMTest.Electrical.Generator_GridDriven
  vars: ["unitTests.x[4]", "unitTests.x[7]"]
  page: generators
- kind: code
  what: "Default speed of `Generator_Basic`"
  reference: 3000 rpm
  test: TRANSFORMTest.Electrical.Generator_GridDriven
  vars: ["unitTests.x[9]"]
  page: generators
- kind: code
  what: "`Generator_Basic` with the efficiency 0: electrical power"
  reference: "0"
  test: TRANSFORMTest.Electrical.Generator_GridDriven
  vars: ["unitTests.x[8]"]
  unit: W
  page: generators
- kind: code
  what: "`Generator` with an inertia on a `Grid` without droop, torque that rises: electrical power"
  reference: "Torque times speed times efficiency, by hand"
  test: TRANSFORMTest.Electrical.Generator_Inertia
  vars: ["unitTests.x[1]"]
  page: generators
- kind: code
  what: "The same with a constant torque on a `Grid` with a droop of 4 %, from a start at 49 Hz: electrical power and frequency"
  reference: "Balance of the inertia, integrated outside Modelica"
  test: TRANSFORMTest.Electrical.Generator_Inertia
  vars: ["unitTests.x[2]", "unitTests.x[3]"]
  page: generators
- kind: code
  what: "Inertia as a rotor on the shaft, `Grid` with a droop of 3 %: electrical power"
  reference: "The same kind of integration"
  test: TRANSFORMTest.Electrical.Generator_Inertia
  vars: ["unitTests.x[6]"]
  page: generators
- kind: code
  what: "Inertia left out with `SteadyState`, frequency that rises: electrical power"
  reference: "Torque times speed times efficiency, by hand"
  test: TRANSFORMTest.Electrical.Generator_Inertia
  vars: ["unitTests.x[4]"]
  page: generators
- kind: code
  what: "Generator without a grid that starts at 45 Hz and gets more power than its load takes: frequency"
  reference: "Energy of the rotor, by hand"
  test: TRANSFORMTest.Electrical.Generator_Inertia
  vars: ["unitTests.x[5]"]
  page: generators
not_covered: |
  - `momentumDynamics = SteadyStateInitial`.
  - Several generators with inertia on one grid.
---
## Choosing

| Case | Class |
| --- | --- |
| Plant with an electrical side: grid, load, sensor, changing frequency | `Generator` |
| Only a turbine that has to turn at a fixed speed | `Generator_Basic`: no electrical port, no inertia; the power is the variable `power` |

## Equations

$$P_{mech} = \tau\, \omega, \qquad P = P_{mech} - J\, \omega\, \frac{d\omega}{dt}$$

$$P_{elec} = \eta\, P \ \text{ for } P \ge 0, \qquad P_{elec} = \frac{P}{\eta} \ \text{ for } P < 0$$

$$f = \frac{n_p\, \omega}{2 \pi}$$

- $\tau$ is the torque of the shaft into the machine, $\omega$ its speed and $J$ the inertia (`J`, 0 by default).
- $P_{elec}$ is the electrical power given out (`Q_elec`), negative when the machine works as a motor. The port has the opposite sign: `port.W = -Q_elec`.
- $\eta$ is `eta`, 1 by default. Below 1 the conversion loses power in both directions; with 0 there is no electrical power. A value outside 0 to 1 stops the run with a message.
- $n_p$ is the number of pole **pairs**, in spite of the name `nPoles`.

`Generator_Basic` has the same efficiency in both directions (`efficiency`, 0.99 by default), a fixed speed and no inertia.

## Assumptions and limits

- **Rigid link of speed and frequency.** The angle between rotor and grid, its swings, and a machine that falls out of step are not calculated.
- **No limit of the power.** The machine passes on whatever the shaft delivers.
- **Constant efficiency.** Losses that remain at zero load are left out. The lost power goes nowhere; add a heat source if a cooling system matters.
- **At rest without a grid** the torque is not defined, because the balance is one of power. A run that starts at zero speed, or slows down to it, fails, in OpenModelica with a division by zero.

## Use

### Speed and pole pairs

| `nPoles` | Speed at 60 Hz | Speed at 50 Hz |
| --- | --- | --- |
| 1 | 3600 rpm | 3000 rpm |
| 2 (default) | 1800 rpm | 1500 rpm |
| 3 | 1200 rpm | 1000 rpm |

A wrong number changes the speed of the turbine without a message.

### On a grid

Connect `port` to a [grid or frequency source](../Grid.html). It sets the speed, and the power follows from the torque of the turbine. Several generators can share one grid. If the shaft has inertia, let a given frequency change by a ramp and not by a jump.

### Without a grid

Connect `port` to a `PowerSource` with a negative power, the load. The generator then sets the frequency.

- Set `J` to the inertia of the whole rotor, or place an inertia on the shaft; not both for the same part. With no inertia at all, the speed is at once the power over the torque, and a turbine of constant power has no solution.
- Nothing holds the frequency: it drifts as long as turbine and load differ. Add a speed controller, such as a [PID controller](../../Controls/LimPID.html) that moves the steam valve.
- Several generators in one island turn together: give them start frequencies that agree.

### Start

`f_start` gives the start speed. Choose `momentumDynamics`:

| `momentumDynamics` | Start | Inertia |
| --- | --- | --- |
| `DynamicFreeInitial` (default) | At `f_start`, unless another component or start value sets the speed | Acts |
| `FixedInitial` | The same, with a warning if the start frequency is another one | Acts |
| `SteadyStateInitial` | At constant speed | Acts |
| `SteadyState` | At the speed at which the powers balance | Left out all the time |

A grid of fixed frequency gives the start speed too. Do not fix a speed there with `fixed = true`, neither `omega_m` nor that of a rotor on the shaft. With a load alone or a grid with droop, and an inertia, `omega_m(fixed = true)` fixes the start at `f_start`, as in the example.

### `Generator_Basic`

Enter `omega_nominal` in rad/s. The default is 3000 rpm. The component fixes the angle of the shaft at 0 at the start, so no other part of the shaft may fix it. Do not connect a second component that sets the speed.

## Example

A turbine of 100 MW feeds a load without a grid. After 5 s the load falls by 10 %. Copy the model into a new file and run it.

{{code generator.mo}}

After 7 s the frequency is 61.666 Hz and the speed 1849.97 rpm. By hand: the surplus of 10 MW at the shaft raises the energy of the rotor, so $\omega^2 = \omega_0^2 + 2 \cdot 10^7 \cdot 2/J$ with $\omega_0$ = 188.50 rad/s, which gives 193.73 rad/s.
