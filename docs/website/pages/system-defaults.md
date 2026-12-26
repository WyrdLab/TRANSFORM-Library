---
title: Settings for a whole model
class: TRANSFORM.Fluid.SystemTF
kind: component
summary: This component holds the gravity of a whole model, and values that several components can share. A model contains one, with the name `systemTF`.
limit: Only the gravity and the colors reach the components by themselves. Start values, dynamics and ambient conditions set here do nothing until you assign them to a component.
scope:
  code: Static head of pipes, tanks, vessels and fittings
none:
not_applicable:
  calculation: The component holds settings. Nothing is divided in space or time.
  validation: The component holds settings. There is nothing to measure.
checks:
- kind: code
  what: "Static head of six kinds of vertical pipes, closed at the top, while the gravity doubles from 1.62 m/s²"
  reference: "$\\rho g h$ by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Pipes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Same gravity: static head of a riser and of fluid volumes, flow and friction driven by buoyancy"
  reference: "$\\rho g h$ and balance of buoyancy and friction, by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_FittingsAndVolumes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Same gravity: static head at the ports of expansion tanks, dump tank, thermocline and pressurizer, and at half the level of the dump tank"
  reference: "$\\rho g h$ by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Tanks
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[6]", "unitTests.x[7]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Start pressure of the lower zone of a thermocline, from `g_n_start`"
  reference: "$\\rho g h$ by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Tanks
  vars: ["unitTests.x[5]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Same gravity: static head at the riser and downcomer of a boiler drum, the drains of a deaerator and a condenser, and the inlet of a moisture separator"
  reference: "$\\rho g h$ by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Vessels
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Static head of a riser with a gravity of its own, and of one in a subsystem with its own `systemTF`"
  reference: "$\\rho g h$ by hand with the gravity that should apply"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_Rules
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  scale: 100
  unit: "%"
  page: gravity
- kind: code
  what: "Same gravity: static head of `TransportDelayPipe`, and at the bottom of `Condenser2`"
  reference: "$\\rho g h$ by hand"
  test: TRANSFORMTest.Fluid.Gravity.Gravity_DymolaOnly
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  scale: 100
  unit: "%"
  page: gravity
not_covered: |
  - A flow that gravity turns around.
  - The start values for the pressure at the ports of the expansion tanks.
  - The settings for convenience, the colors, `TRANSFORM.Fluid.System` and `TemporaryBlock_Fluid`.
---
## Choosing

| Case | Class |
| --- | --- |
| Every model with fluid components of this library | `SystemTF`, declared as `inner TRANSFORM.Fluid.SystemTF systemTF` |
| Also present: `Pressurizer`, `Pressurizer_withWall`, `IdealCondenser` or `SteamTurbine`, or components of `Modelica.Fluid` | in addition `System`, or `Modelica.Fluid.System`, which has the same settings; declared as `inner Modelica.Fluid.System system` |
| A fluid component that is not chosen yet | `TemporaryBlock_Fluid`, a placeholder with two ports |

## Equations

The component holds values and solves no balance. The gravity $g_n$ (`g_n`) enters the pressure of the other components as the static head of a column or a level of the height $h$, with the density $\rho$:

$$\Delta p = \rho\, g_n\, h$$

`g_n` is an input that may change in time. It is equal to the parameter `g_n_start`, 9.80665 m/s² by default, unless you set it.

`TemporaryBlock_Fluid` passes pressure, flow, enthalpy, composition and trace substances through unchanged.

## Assumptions and limits

- **One value for the whole model.** Gravity points down everywhere. A pipe that tilts needs a height that changes, not another gravity. The value must not be negative: some models for buoyancy take its square root.
- **Pumps keep the standard gravity,** because their head curves are in meters at 9.80665 m/s². So do the correlations for boiling, condensation and bubble rise.
- **Without a `systemTF`** the tool adds one with the default values and gives a warning.
- **`TemporaryBlock_Fluid`** has no pressure loss, no height, no heat and no storage. It joins the pressures on both sides, so do not place it between two components that both set a pressure, such as volumes.

## Use

### What the components follow

| Setting | Effect |
| --- | --- |
| `g_n_start` | Constant gravity, and the start values of the pressure in tanks. Set this one in most cases |
| `g_n` | Gravity that changes during the run, for example `g_n = 9.81*(1 + 0.1*sin(time))`. Set `g_n_start` to its first value |
| `showColors`, `val_min`, `val_max` | Colors of the icons of pipes, volumes and heat exchangers |
| All other settings | None by themselves |

Pipes, volumes, tanks and fittings with a height take `systemTF.g_n` as the default of their own `g_n`. A value set on the component wins. `BoilerDrum` and `Deaerator` also have a `g_n_start`; if it differs from the one here, they keep it for the whole run. `Condenserold` and `Deaeratorold` keep the standard gravity unless you set their own `g_n`.

### Values to share

Assign a setting in each component that should follow it, as the example does with `energyDynamics = systemTF.energyDynamics`. One change in `systemTF` then reaches all of them.

`T_start`, `p_start`, `h_start`, `X_start` and `C_start` belong to the fluid `Medium` of `systemTF`, which is water by default. Set `Medium` to the fluid of your model before you share them.

### Mistakes that give no message

- **A second `systemTF` in a subsystem.** The components of that subsystem follow it, not the one at the top. Place `systemTF` in the top-level model only.
- **`T_start` or `energyDynamics` set here only.** The components start from their own defaults.
- **Gravity set in `system`.** The components of this library do not read it. From `system` they take only the start values, the dynamics and `allowFlowReversal`, and only in the four classes named above.

## Example

On the moon, 1 kg/s of cold water flows into a tank of 1 m³ that starts at 40 °C, and rises 10 m to the outlet.

{{code system-defaults.mo}}

The pressure at the foot of the riser is 1.161 bar: 1 bar at the outlet and $\rho g h$ = 995.6 · 1.62 · 10 Pa. After 1000 s the tank is at 27.3 °C. Without the two assignments in `tank`, its temperature at the start is free, and the tool begins with a guess of 20 °C.
