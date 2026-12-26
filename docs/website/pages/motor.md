---
title: DC motor and speed source
class: TRANSFORM.Mechanics.SimpleMotor
kind: component
summary: "`SimpleMotor` is a DC motor driven by its armature voltage. Its speed settles where its torque and the load balance. `VariableSpeed` turns a shaft at a given speed, whatever torque that takes."
limit: The input of the motor is a voltage, not a speed. No limit of the current or the torque is included.
scope:
  code: Speed, current and torque of a transient
  calculation: No refinement of the time step recorded
none:
  calculation: No refinement of the time step has been recorded. The motor has no division in space, so only the error in time is left. Repeat your run with a tenfold smaller solver tolerance and compare speed and current.
  validation: No measurement of a motor has been compared.
checks:
- kind: code
  what: "Motor with a flywheel and a constant torque against forward rotation, from rest, while the voltage falls from 24 to −8 V in 1 s: speed and armature current"
  reference: The two differential equations, solved outside Modelica
  test: TRANSFORMTest.Mechanics.Motor_SpeedSources
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: motor-and-speed-source
- kind: code
  what: "The same: torque at the end of the shaft"
  reference: The two differential equations, solved outside Modelica
  test: TRANSFORMTest.Mechanics.Motor_SpeedSources
  vars: ["unitTests.x[3]"]
  page: motor-and-speed-source
- kind: code
  what: "`VariableSpeed` at a constant speed with a damper: torque"
  reference: Torque balance, by hand
  test: TRANSFORMTest.Mechanics.Motor_SpeedSources
  vars: ["unitTests.x[4]"]
  page: motor-and-speed-source
- kind: code
  what: "`VariableSpeed` with a speed from 50 to −30 rad/s, a rotor and a damper: torque and angle of the shaft"
  reference: Torque balance and integral of the speed, by hand
  test: TRANSFORMTest.Mechanics.Motor_SpeedSources
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: motor-and-speed-source
not_covered: |
  - `VariableSpeed` with `useSupport = true`.
---
## Choosing

| Case | Class |
| --- | --- |
| The speed is known, or only the machine on the shaft matters | `VariableSpeed` |
| Start, stop or a change of load, where the speed follows from motor and load | `SimpleMotor` |

## Equations

With the voltage $U$ (`inPort`), the current $i$, the speed $\omega$ and the torque $\tau_L$ that the load takes:

$$L \frac{di}{dt} = U - R\, i - k_T\, \omega$$

$$J \frac{d\omega}{dt} = k_T\, i - d\, \omega - \tau_L$$

- $R$ and $L$ are the resistance and inductance of the armature (`Rm`, `Lm`), $J$ the inertia of the rotor (`Jm`) and $d$ its damping (`dm`).
- $k_T$ (`kT`) is the torque for each ampere, in N·m/A. The same number is the voltage for each rad/s that the turning rotor sets against the supply.

`VariableSpeed` sets $d\varphi/dt = \omega_{set}$ for the angle $\varphi$ of its shaft against its support, which stands still unless `useSupport = true`, and the torque is what the parts on the shaft need.

## Assumptions and limits

- **Constant field.** `kT` does not change with the current.
- **Ideal supply.** The voltage is there at any current, and the supply also takes power back, when voltage and current have opposite signs.
- **No protection.** The starting current is not limited, and there is no message.
- **No connection to the electrical ports** of `TRANSFORM.Electrical`. The electrical power is the voltage times the current `L.i`; feed it to a [PowerSource](../Electrical/Grid.html), with a negative sign, if a grid has to supply it.

## Use

### Motor

{{figure motor-start | A motor starts a fan with the full voltage. The values are those of the example, but the voltage is there at once. The figure solves the equations of the model in the browser.}}

- **Data.** The defaults stand for no particular machine. From a data sheet with the rated voltage, current and speed: $k_T = (U - R\,i)/\omega$ with $\omega$ in rad/s.
- **Starting current.** At rest only the resistance and the inductance hold it back. Raise the voltage slowly, as in the example, or use a controller.
- **A wanted speed** needs a controller that moves the voltage, such as a [PID controller](../Controls/LimPID.html) that reads `J.w` in rad/s. Set its output limits to the voltage you have.
- **Start.** There are no parameters for the start. Fix angle, speed and current as in the example; otherwise the tool chooses them.
- **Pump or fan as load.** Connect `flange_b` to the shaft of the machine. `Jm` is the rotor of the motor only; add the inertia of the load on its side.
- `flange_b.tau` is negative while the motor drives the load forward.

### `VariableSpeed`

- Enter `w_fixed` in rad/s, 157.08 (1500 rpm) by default. With `use_port = true` the speed comes from `w_ext`.
- **No jumps** in `w_ext` when an inertia is on the shaft. A jump needs an infinite torque. OpenModelica runs over it without that torque, so the energy that speeds up the rotor is missing without a message. Use a ramp or a filter.
- The signal at `w_ext` must be one that the tool can differentiate, if there is an inertia on the shaft.

## Example

The voltage rises from 0 to 400 V in 5 s. The fan brakes with a torque that grows with the square of the speed. Copy the model into a new file and run it.

{{code motor.mo}}

After 10 s the motor turns at 1449.6 rpm and takes 40.97 A. By hand: in steady state $k_T\, i = c\, \omega^2$ and $U = R\, i + k_T\, \omega$ with $c = 100/150^2$, which gives 151.81 rad/s.
