---
title: Fins and their efficiency
class: TRANSFORM.HeatAndMassTransfer.FinEfficiency.StraightRectangular
kind: correlation
summary: These models calculate the efficiency and the surface of a fin from its shape, its conductivity and the heat transfer coefficient. The resistance `Fin` turns both into a heat flow between the base of the fin and the fluid.
limit: The efficiency holds for the area that the same model gives in `surfaceArea`, for one fin. Another area gives a wrong heat flow without a message.
scope:
  code: Efficiency and area of all shapes, resistance
not_applicable:
  calculation: The efficiency is an exact solution. Nothing is divided in space or time.
none:
  validation: No measurement has been compared yet. The heat transfer coefficient between narrow fins is the largest unknown; the models take the one you give.
checks:
- kind: code
  what: "Efficiency of the straight fins, `GenericFin` with and without heat at the tip, `StraightRectangular`, `StraightTriangular` and `StraightParabolic`, for coefficients from 400 W/(m² K) down to 0"
  reference: Formulas of the exact solutions, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.FinEfficiency.FinEfficiency_ZeroCoefficient
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: fin-efficiencies
- kind: code
  what: "The same for the pins `SpineRectangular` and `SpineTriangular`"
  reference: Formulas of the exact solutions, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.FinEfficiency.FinEfficiency_ZeroCoefficient
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: fin-efficiencies
- kind: code
  what: "The same for the ring `RectangleAnnular`"
  reference: Formulas of the exact solutions, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.FinEfficiency.FinEfficiency_ZeroCoefficient
  vars: ["unitTests.x[8]"]
  page: fin-efficiencies
- kind: code
  what: "Efficiency times area with a given `mL` of 0.3 to 1.7 and without `alpha` and `lambda`: the four flat and general fins one by one, the sum of the two pins, and the ring together with the open tube"
  reference: Formulas of the exact solutions, calculated outside Modelica
  test: TRANSFORMTest.HeatAndMassTransfer.FinEfficiency.FinEfficiency_NonDimensional
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: fin-efficiencies
- kind: code
  what: "Temperature of a body that cools through `Fin` while the efficiency falls to 0"
  reference: Exponential solution, by hand
  test: TRANSFORMTest.HeatAndMassTransfer.Resistances.Resistances_NoTransfer
  vars: ["unitTests.x[2]"]
  page: resistances
not_covered: |
  - Thick fins, whose temperature varies over the thickness.
references:
- {key: Incropera2007, text: "F. P. Incropera, D. P. DeWitt, T. L. Bergman, A. S. Lavine. *Fundamentals of Heat and Mass Transfer*, 6th edition, 2007. Chapter 3."}
---
## Choosing

| Fin | Class | Main sizes |
| --- | --- | --- |
| Flat fin of constant thickness | `StraightRectangular` | `th`, `L`, `W` |
| Flat fin that narrows evenly to an edge | `StraightTriangular` | `th` at the base, `L`, `W` |
| Flat fin with hollow sides, narrowing to an edge | `StraightParabolic` | `th` at the base, `L`, `W` |
| Any constant cross section, such as a square pin | `GenericFin` | `perimeter`, `crossArea`, `L` |
| Round pin | `SpineRectangular` | `D`, `L` |
| Cone | `SpineTriangular` | `D` at the base, `L` |
| Flat ring around a tube | `RectangleAnnular` | `r_inner`, `r_outer`, `th`, `pitch` |

`Fin` is the resistance that uses the result. It works with an efficiency from any source.

## Equations

The efficiency $\eta$ is the heat of the fin over the heat it would give off if all of it had the temperature $T_b$ of its base. With the area $A$ of all fins, the heat transfer coefficient $\alpha$ and the fluid at $T_f$, `Fin` gives

$$Q = \eta\, \alpha\, A\, (T_b - T_f)$$

The efficiency depends on $mL$, with the length $L$ and [Incropera2007]

$$m = \sqrt{\frac{\alpha P}{\lambda A_c}}$$

$P$ is the perimeter and $A_c$ the area of the cross section, $\lambda$ the conductivity. This is $\sqrt{2\alpha/(\lambda\, th)}$ for a flat fin and $\sqrt{4\alpha/(\lambda D)}$ for a round pin.

| Class | Efficiency | Area of one fin |
| --- | --- | --- |
| `StraightRectangular` | $\dfrac{\tanh(mL)}{mL}$ | $2 W L$ |
| `StraightTriangular` | $\dfrac{I_1(2mL)}{mL\, I_0(2mL)}$ | $2 W \sqrt{L^2 + (th/2)^2}$ |
| `StraightParabolic` | $\dfrac{2}{\sqrt{4(mL)^2 + 1} + 1}$ | $W \left(c L + \dfrac{L^2}{th} \ln\left(\dfrac{th}{L} + c\right)\right)$, $c = \sqrt{1 + (th/L)^2}$ |
| `GenericFin` | $\dfrac{\tanh(mL)}{mL}$ | $P L$ |
| `SpineRectangular` | $\dfrac{\tanh(mL)}{mL}$ | $\pi D L$ |
| `SpineTriangular` | $\dfrac{2\, I_2(2mL)}{mL\, I_1(2mL)}$ | $\dfrac{\pi D}{2} \sqrt{L^2 + (D/2)^2}$ |
| `RectangleAnnular` | see below | $2 \pi (r_c^2 - r_1^2)$ |

$I_n$ and $K_n$ are the modified Bessel functions. For the ring, with the inner radius $r_1$ and the outer radius plus half the thickness, $r_c = r_2 + th/2$:

$$\eta = \frac{2 r_1}{m (r_c^2 - r_1^2)} \cdot \frac{K_1(m r_1) I_1(m r_c) - I_1(m r_1) K_1(m r_c)}{I_0(m r_1) K_1(m r_c) + K_0(m r_1) I_1(m r_c)}$$

`GenericFin` with `use_adiabaticTip = false` also gives off heat at the tip. With $a = A_c/(P L)$ and $\eta_0 = \tanh(mL)/(mL)$, its area is $P L + A_c$ and

$$\eta = \frac{\eta_0 + a}{(1 + (mL)^2\, a\, \eta_0)(1 + a)}$$

## Assumptions and limits

- **Thin fins.** The temperature is uniform over the thickness. This holds while $\alpha\, th/\lambda$, for a pin $\alpha D/\lambda$, is much smaller than 1. There is no check.
- **One coefficient** for the whole fin, and one temperature of the fluid.
- **Steady state.** The fin follows its base at once and stores no heat.
- **The tip.** `StraightRectangular`, `SpineRectangular` and `GenericFin` by default give off no heat at the tip. `RectangleAnnular` includes the outer edge. The narrow side edges of flat fins are never included.
- **A perfect joint** between fin and wall. Put a [contact resistance](../Resistances/Heat/Plane.html) in front of `Fin` for a pressed or wound fin.

## Use

### How long a fin should be

{{figure fin-heat | One flat fin, calculated with the equations of the class. The red curve is the heat of the fin over its length, in % of the largest value shown.}}

### Area

- `surfaceArea` of the efficiency model is the area of **one** fin. Multiply it by the number of fins for `Fin`.
- **The wall between the fins** gives off heat too. Add a `Convection` beside `Fin` with the free area.
- With `RectangleAnnular` there is a second way that needs no `Convection`: `eta_overall` together with `surfaceArea_total`, the area of one fin and of the open tube up to the next, $A_t = A_f + 2 \pi r_1 (pitch - th)$. Its efficiency is $1 - (1 - \eta) A_f/A_t$, with the area $A_f$ of the fin. Do not mix the two pairs. `pitch` is the distance from center to center. A value below `th` stops the run with a message.
- **Heat at the tip:** add half the thickness to `L` of `StraightRectangular`, or a quarter of the diameter to `L` of `SpineRectangular`. In `GenericFin` set `use_adiabaticTip = false`, and leave `L` as it is.

### Values

- Give the same `alpha` to the efficiency model and to `Fin`.
- `use_NonDimensional = true` opens `mL` in the dialog, for the ring `mr_inner` = $m r_1$ and `mr_outer` = $m r_c$. `alpha` and `lambda` are then not needed. The sizes are, for the area. In a text model a value for `mL` counts with either setting.
- With neither `alpha` and `lambda` nor `mL` the run stops with a message.

## Example

An aluminum plate of 100 mm by 100 mm at 340 K has 20 fins of 1 mm by 30 mm, in air at 300 K with 30 W/(m² K). Copy the model into a new file and run it.

{{code fins.mo}}

The efficiency is 0.916. The fins give off 134.1 W and the wall between them 9.6 W; the plate without fins would give off 12 W. By hand: $m$ = 17.32 1/m, $mL$ = 0.5283 with $L$ = 30.5 mm, $\tanh(mL)/(mL)$ = 0.9163, and 0.9163 · 30 · 0.122 · 40 = 134.1 W.

## Implementation

- **No heat transfer.** At $mL = 0$ all formulas but the one of `StraightParabolic` are 0/0. Below $mL = 10^{-3}$ the models use the first terms of the series, and the ring uses 1 below $m r_c = 10^{-4}$. The difference is below $10^{-7}$.
