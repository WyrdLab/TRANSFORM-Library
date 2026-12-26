---
title: Electric grid, power sources and sensors
class: TRANSFORM.Electrical.Grid
kind: component
summary: These components close the electrical side of a plant model. They set the frequency or the power at an electrical port, join equal units, and measure. A connection carries active power and frequency only.
limit: No voltage, current, phase or reactive power. The frequency of `Grid` follows the power at once, because the grid has no inertia.
scope:
  code: Power balance, frequency, parallel units, sensors
not_applicable:
  calculation: Each component is a balance. Nothing is divided in space or time.
none:
  validation: No measurement of a grid has been compared. The droop is your input, so take it from data of your grid.
checks:
- kind: code
  what: "Power into `FrequencySource` from four units, that first give and then take power, less a load. Power at the port for all units"
  reference: Power balance, by hand
  test: TRANSFORMTest.Electrical.PowerSource_ParallelUnits
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: generators
- kind: code
  what: "Frequency at one of the units behind `parallelElecPower`, while that of the boundary rises from 50 to 55 Hz"
  reference: Frequency of the boundary
  test: TRANSFORMTest.Electrical.PowerSource_ParallelUnits
  vars: ["unitTests.x[3]"]
  page: generators
- kind: code
  what: "Frequency and power between a `PowerSource` and a `FrequencySource` with constant values"
  reference: The given values
  test: TRANSFORMTest.Electrical.PowerSource_ParallelUnits
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: generators
- kind: code
  what: "Speed of a generator with 3 pole pairs on a `Grid` of 50 Hz without droop"
  reference: Synchronous speed, 1000 rpm
  test: TRANSFORMTest.Electrical.Generator_GridDriven
  vars: ["unitTests.x[3]"]
  page: generators
- kind: code
  what: "Reading of `PowerSensor`, converted to horsepower, between a battery and a grid, in both directions"
  reference: Power balance, by hand
  test: TRANSFORMTest.Electrical.Battery_Sensors
  vars: ["unitTests.x[3]"]
  unit: hp
  page: generators
- kind: code
  what: "The same circuit with a second supply: power into the grid, while a `FrequencySensor` is connected"
  reference: Power balance, by hand
  test: TRANSFORMTest.Electrical.Battery_Sensors
  vars: ["unitTests.x[4]"]
  unit: W
  page: generators
- kind: code
  what: "The same circuit: reading of `FrequencySensor`, while the frequency falls from 50 to 48.2 Hz"
  reference: Frequency of the boundary
  test: TRANSFORMTest.Electrical.Battery_Sensors
  vars: ["unitTests.x[5]"]
  unit: Hz
  page: generators
- kind: code
  what: "Frequency of a `Grid` with a droop of 4 %, with a generator with inertia on it, from a start at 49 Hz"
  reference: "Balance of the inertia, integrated outside Modelica"
  test: TRANSFORMTest.Electrical.Generator_Inertia
  vars: ["unitTests.x[3]"]
  page: generators
- kind: code
  what: "Power of this generator"
  reference: "Balance of the inertia, integrated outside Modelica"
  test: TRANSFORMTest.Electrical.Generator_Inertia
  vars: ["unitTests.x[2]"]
  page: generators
not_covered: |
  - Several generators with inertia on one `Grid`.
---
## Choosing

| Case | Class |
| --- | --- |
| Grid of fixed frequency, or a frequency from a signal | `FrequencySource` |
| Grid whose frequency rises and falls with the power it receives | `Grid` |
| Given power of a unit or a load, constant or from a signal | `PowerSource` |
| One modeled unit out of several equal ones | `parallelElecPower` |
| Measure the power through a line | `PowerSensor` |
| Measure the frequency | `FrequencySensor` |

For a machine on a shaft see [Generator](PowerConverters/Generator.html), for storage the [battery](Batteries/SimpleBattery.html).

## Equations

$W$ is the active power into the component at its port and $f$ the frequency.

| Class | Equations |
| --- | --- |
| `Grid` | $f = f_n \left(1 + d\, W/W_n\right)$ |
| `FrequencySource` | $f = f_{set}$ |
| `PowerSource` | $W = -W_{set}$ |
| `parallelElecPower` | $W_1 + N\, W_N = 0$, $f_1 = f_N$ |
| `PowerSensor` | $W_a + W_b = 0$, $f_a = f_b$, reading $W_a$ |
| `FrequencySensor` | $W = 0$, reading $f$ |

- $f_n$ is `f_nominal`, the frequency without power flow.
- $d$ is `droop`: the relative rise of the frequency when the grid receives $W_n$, which is `Q_nominal`.
- $N$ is `nParallel`. $W_1$ belongs to `singleFlow` and $W_N$ to `parallelFlow`.

## Assumptions and limits

- **Active power and frequency only.** Voltage, current, phase, reactive power and the losses of lines are not calculated.
- **No inertia of the grid.** The frequency follows the power without delay. The swing after a unit trips is not calculated; only the inertia of the generators in your model slows a change.
- **No limit on the power.** `Grid` and `FrequencySource` take and give any amount, without a message.
- **Droop is linear** and has no bounds. A power far above `Q_nominal`, in either direction, gives a frequency that no grid runs at.

## Use

- **Sign.** `PowerSource` with a positive `W` supplies power; a load is negative. `port.W` of a grid is positive while the grid receives power.
- **Something has to set the frequency** in each group of connected ports: a `Grid`, a `FrequencySource` or, without them, a generator. Several generators can share a grid. Two sources of fixed frequency cannot be connected to each other; a `Grid` without droop is one. With power sources alone nothing sets the frequency.
- **Droop** is 0 by default: the frequency is then constant, and `Q_nominal` has no effect. You cannot change `droop` after translation. With a droop, `Q_nominal` is the power to which it refers, such as the total of the units that take part in the control.
- **`parallelElecPower`:** put it between the system and the one unit you model. A component that has its own `nParallel` for the electrical port does not need it.
- **`PowerSensor`** sits in the line and reads positive from `port_a` to `port_b`. `FrequencySensor` hangs on a connection and takes no power.
- `iconUnit` sets the unit of the number on the icon and of the variable `y`, and `precision` the decimals on the icon. The outputs stay in W and Hz.

## Example

Four units of 50 MW supply a load, and the grid takes the rest. After 10 s the load rises from 140 to 260 MW. Copy the model into a new file and run it.

{{code electric-grid.mo}}

First the grid receives 60 MW at 60.072 Hz. Then it gives 60 MW at 59.928 Hz. By hand: 60 · (1 ± 0.04 · 60/2000).
