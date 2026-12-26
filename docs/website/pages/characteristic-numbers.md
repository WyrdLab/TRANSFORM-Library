---
title: Characteristic numbers and time constants
class: TRANSFORM.Utilities.CharacteristicNumbers.ReynoldsNumber
kind: function
summary: These functions calculate dimensionless numbers, such as the Reynolds, Prandtl and Nusselt number, and time constants of conduction, diffusion and storage. Five of them also exist as models with a signal output.
limit: The functions evaluate a definition and check nothing. The result is only as good as the length, the velocity and the properties you give.
scope:
  code: All definitions but the Jakob number
none:
not_applicable:
  calculation: Each function evaluates one formula. Nothing is divided in space or time.
  validation: The functions are definitions. There is nothing to measure.
checks:
- kind: code
  what: "Reynolds number from a velocity of 3 to -3 m/s, and from a mass flow rate of 0.5 to -1 kg/s"
  reference: Definition by hand
  test: TRANSFORMTest.Utilities.CharacteristicNumbers_Flow
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: characteristic-numbers
- kind: code
  what: "Prandtl, Schmidt, Lewis and Peclet number of water with changing viscosity and diffusion coefficient"
  reference: Definitions by hand
  test: TRANSFORMTest.Utilities.CharacteristicNumbers_Flow
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[10]"]
  page: characteristic-numbers
- kind: code
  what: "Nusselt number, heat transfer coefficient, Sherwood number and friction coefficient"
  reference: Definitions by hand
  test: TRANSFORMTest.Utilities.CharacteristicNumbers_Flow
  vars: ["unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: characteristic-numbers
- kind: code
  what: "Biot number of a steel body of 10 to 30 mm, from a heat transfer coefficient and from thermal resistances"
  reference: Definition by hand
  test: TRANSFORMTest.Utilities.CharacteristicNumbers_Solids
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: characteristic-numbers
- kind: code
  what: "Time constants of conduction, of diffusion and of a body with one temperature"
  reference: Definitions by hand
  test: TRANSFORMTest.Utilities.CharacteristicNumbers_Solids
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: characteristic-numbers
- kind: code
  what: "Bond number of water and steam, Knudsen number of air in a narrow channel"
  reference: Definitions by hand
  test: TRANSFORMTest.Utilities.CharacteristicNumbers_Solids
  vars: ["unitTests.x[7]", "unitTests.x[8]"]
  page: characteristic-numbers
- kind: code
  what: "Grashof number of a wall of 0.5 m in air, 50 K warmer and 50 K colder than the air"
  reference: Definition by hand
  test: TRANSFORMTest.Utilities.UnitTests_PlotMap_Grashof
  vars: ["unitTests.x[8]", "unitTests.x[10]"]
  page: utilities-and-sensors
not_covered: |
  - `JakobNumber`.
  - Results at rest or with a property of zero.
---
## Choosing

| Case | Class |
| --- | --- |
| Is the flow laminar or turbulent? | `ReynoldsNumber` with the velocity, `ReynoldsNumber_m_flow` with the mass flow rate |
| Properties for a heat or mass transfer correlation | `PrandtlNumber`, `SchmidtNumber`, `LewisNumber`, `PecletNumber` |
| From a Nusselt number to a heat transfer coefficient, and back | `HeatTransferCoeffient` (spelled this way), `NusseltNumber` |
| Mass transfer coefficient without dimension | `SherwoodNumber` |
| Natural convection | `GrashofNumber_buoyancy` |
| Boiling, condensation, bubbles and drops | `JakobNumber`, `BondNumber` |
| Shear stress at a wall without dimension | `CoefficientOfFriction` |
| Can a solid have one temperature? | `BiotNumber`, or the models `BiotNumber` and `BiotNumber_general` in `Models` |
| How long does heat or a substance need to pass a layer? | `DiffusiveHeatTimeConstant`, `DiffusiveMassTimeConstant` |
| How fast does a body with one temperature follow its surroundings? | `LumpedHeatTimeConstant` |
| Is the system so small that the laws of a continuum fail? | `KnudsenNumber` |

The Biot number and the three time constants also exist as models in the package `Models`, with the result as a signal `y`.

## Equations

| Function | Result | Symbols |
| --- | --- | --- |
| `ReynoldsNumber` | $Re = \lvert v \rvert\, \rho D/\mu$ | Velocity $v$, density $\rho$, characteristic length $D$, dynamic viscosity $\mu$ |
| `ReynoldsNumber_m_flow` | $Re = \lvert \dot m \rvert\, D/(A \mu)$ | Mass flow rate $\dot m$, flow area $A$ |
| `PrandtlNumber` | $Pr = \mu c_p/\lambda$ | Specific heat capacity $c_p$, conductivity $\lambda$ |
| `SchmidtNumber` | $Sc = \mu/(\rho D_{ab})$ | Diffusion coefficient $D_{ab}$ |
| `LewisNumber` | $Le = Sc/Pr$ | |
| `PecletNumber` | $Pe = Re\, Pr$, or $Re\, Sc$ | |
| `NusseltNumber` | $Nu = \alpha D/\lambda$ | Heat transfer coefficient $\alpha$, conductivity of the fluid |
| `HeatTransferCoeffient` | $\alpha = Nu\, \lambda/D$ | |
| `SherwoodNumber` | $Sh = \alpha_M D/D_{ab}$ | Mass transfer coefficient $\alpha_M$ in m/s |
| `GrashofNumber_buoyancy` | $Gr = g\, \lvert \beta\, \Delta T \rvert\, L^3 \rho^2/\mu^2$ | Expansion coefficient $\beta$, temperature difference $\Delta T$ between surface and fluid |
| `JakobNumber` | $Ja = c_p \lvert T_s - T_{sat} \rvert/h_{fg}$ | Surface and saturation temperature, latent heat $h_{fg}$ |
| `BondNumber` | $Bo = g\, (\rho_l - \rho_v)\, L^2/\sigma$ | Densities of liquid and vapor, surface tension $\sigma$ |
| `CoefficientOfFriction` | $C_f = \tau_s/(\rho v^2/2)$ | Shear stress $\tau_s$ at the wall. The Darcy friction factor of a pipe is four times $C_f$. |
| `BiotNumber` | $Bi = \alpha L/\lambda$ | Conductivity of the solid |
| `KnudsenNumber` | $Kn = L_{ms}/L_{char}$ | Distance between interactions over the size of the system |
| `DiffusiveHeatTimeConstant` | $\tau = L^2/(4 a)$ | Thermal diffusivity $a = \lambda/(\rho c_p)$ |
| `DiffusiveMassTimeConstant` | $\tau = L^2/(4 D_{ab})$ | |
| `LumpedHeatTimeConstant` | $\tau = R\, C$ | Thermal resistance $R$ to the surroundings, heat capacity $C$ of the body |

`Models.BiotNumber_general` takes the ratio of two thermal resistances, $Bi = R_{cond}/R_{conv}$.

## Assumptions and limits

| Case | What happens |
| --- | --- |
| Flow or temperature difference reversed | $Re$, $Gr$ and $Ja$ stay positive. $C_f$ takes the sign of the shear stress. |
| Fluid at rest | $Re = 0$. $C_f$ divides by zero, and so does a correlation that divides by $Re$. |
| A length, property or resistance of zero in a denominator | Division by zero. There is no message that names the function. |
| The value is outside the range of a correlation | No message. The functions do not know the correlation. |

The two time constants with $L^2$ are estimates of when a change arrives at the far side of a layer. They are no limit after which the temperature is steady.

## Use

- **Give the inputs by name,** as in the example. Their order differs between the functions.
- **The characteristic length is a convention.** Take the one that the correlation or the limit was made with: often the hydraulic diameter for flow in a duct, and the volume over the surface for the Biot number of a body. The help page of `ReynoldsNumber` lists lengths and velocities for ducts, beds and stirrers.
- **Conductivity:** $Nu$ takes that of the fluid, $Bi$ that of the solid. The formula is the same, so a mix-up gives no message.
- **Diffusion in `PecletNumber`:** give the Schmidt number as the input `Pr`.
- **Area in `ReynoldsNumber_m_flow`:** `A` belongs to the whole mass flow rate. For several parallel tubes give the flow of one tube, or the area of all.
- **Switches of the models,** such as `use_alpha_d`, only open another field in the parameter window. Set the new input too: without a value it is still calculated from the others. The others need a value in any case.
- **Do not use `GrashofNumber`.** It is deprecated and returns a Jakob number.

## Example

Water at about 300 K flows at 0.3 kg/s through a steel tube of 20 mm with a wall of 2 mm. The question is whether one temperature is enough for the wall. The heat transfer is that of developed turbulent flow in a smooth tube.

{{code characteristic-numbers.mo}}

The result is a Reynolds number of 22 470, a Prandtl number of 5.82 and a heat transfer coefficient of 4300 W/(m²·K). The Biot number is 0.54: the resistance in the wall is about half of that at its surface, so the difference of temperature in the wall is not small beside the one between wall and water. A change needs about 0.25 s to pass the wall. Both numbers treat the wall as flat.
