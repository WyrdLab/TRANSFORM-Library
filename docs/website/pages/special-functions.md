---
title: Bessel, gamma and other special functions
class: TRANSFORM.Math.besselJ
kind: function
summary: These functions calculate Bessel functions, the gamma function with its relatives, a hypergeometric series and the Arrhenius equation. They are for formulas of heat conduction, diffusion and reaction rates that you write yourself. One more function finds where a sum of cosines changes its sign.
limit: Beyond the largest number of a computer, about 1.8·10³⁰⁸, the gamma function, the factorial and `besselI` give infinity without a message.
scope:
  code: Bessel functions, gamma and digamma function, series, Arrhenius equation
not_applicable:
  calculation: The functions evaluate formulas and series. Nothing is divided in space or time.
  validation: The functions are mathematics. There is nothing to measure.
checks:
- kind: code
  what: "$J$ of the orders 0, 1, 5 and -3, arguments from 0.5 to 9.5, order 1 with a negative argument"
  reference: SciPy
  test: TRANSFORMTest.Math.Bessel_Gamma
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "$J$ of the orders 10.5, 3.5 and -0.5, arguments up to 40"
  reference: mpmath with 60 digits
  test: TRANSFORMTest.Math.Bessel_Orders
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "$J$ of the orders -7.3 and 40.25, and of order 5 at an argument of $10^{-22}$"
  reference: mpmath with 60 digits
  test: TRANSFORMTest.Math.Bessel_Orders
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  page: mathematical-functions
- kind: code
  what: "$Y$ of order 0, arguments from 0.5 to 9.5"
  reference: SciPy
  test: TRANSFORMTest.Math.Bessel_Gamma
  vars: ["unitTests.x[6]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "$Y$ of order 4, the same arguments"
  reference: SciPy
  test: TRANSFORMTest.Math.Bessel_Gamma
  vars: ["unitTests.x[7]"]
  page: mathematical-functions
- kind: code
  what: "$I$ of order 200, arguments from 100 to 120"
  reference: mpmath with 60 digits
  test: TRANSFORMTest.Math.Bessel_Orders
  vars: ["unitTests.x[7]"]
  page: mathematical-functions
- kind: code
  what: "Decimal logarithm of $I_0$ from 700 to 712, near the largest number of a computer"
  reference: mpmath with 60 digits
  test: TRANSFORMTest.Math.Bessel_Orders
  vars: ["unitTests.x[10]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Gamma function from -2.8 to -2.1 and from 0.2 to 6"
  reference: SciPy
  test: TRANSFORMTest.Math.Bessel_Gamma
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Decimal logarithm of the gamma function from 141.5 to 170.5, and of its magnitude from -150.9 to -150.1"
  reference: mpmath with 60 digits
  test: TRANSFORMTest.Math.Bessel_Orders
  vars: ["unitTests.x[8]", "unitTests.x[9]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Hypergeometric series of a logarithm with `n` = 10 and 200, and of an arc tangent with `n` = 40"
  reference: "$-\\ln(1 - z)/z$ and $\\arctan(z)/z$"
  test: TRANSFORMTest.Math.Arrays_Sequences
  vars: ["unitTests.x[10]", "unitTests.x[11]", "unitTests.x[13]"]
  page: mathematical-functions
- kind: code
  what: "Rising factorial of three factors that change their sign (`pochhammer`)"
  reference: By hand
  test: TRANSFORMTest.Math.Arrays_Sequences
  vars: ["unitTests.x[6]"]
  page: mathematical-functions
- kind: code
  what: "Arrhenius equation with the exponent 2, 325 to 750 K"
  reference: The same equation, calculated outside Modelica
  test: TRANSFORMTest.Math.Interpolation_Regularization
  vars: ["unitTests.x[9]"]
  page: mathematical-functions
- kind: code
  what: "Sum of two cosines with 12 changes of sign: number of entries in the result of `max_len_seq__sine_time`, which are the 12 times, the end of the period and the first level"
  reference: Quadratic equation for the cosine, by hand
  test: TRANSFORMTest.Blocks.MFBS_SwitchTimes
  vars: ["unitTests.x[8]"]
  page: blocks
- kind: code
  what: "The same: time between two changes that are only 5.5 millionths of the period apart"
  reference: The same
  test: TRANSFORMTest.Blocks.MFBS_SwitchTimes
  vars: ["unitTests.x[9]"]
  page: blocks
- kind: code
  what: "Decimal logarithm of $K$ of the orders 1000 and 1500 and of $I$ of order 2000, arguments from 1000 on"
  reference: "Recurrence and series in logarithms, calculated outside Modelica"
  test: TRANSFORMTest.Math.Parabola_BesselHighOrder
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: mathematical-functions
- kind: code
  what: "Derivative in time of $I$ of the orders 0 and 2, of $K$ of order 0 and of the hypergeometric series"
  reference: "Derivatives with 30 digits, calculated outside Modelica"
  test: TRANSFORMTest.Math.Bessel_Derivatives
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[5]"]
  unit: "1/s"
  page: mathematical-functions
- kind: code
  what: "Derivative in time of $K$ of order 3"
  reference: "The same"
  test: TRANSFORMTest.Math.Bessel_Derivatives
  vars: ["unitTests.x[4]"]
  page: mathematical-functions
- kind: code
  what: "Derivative in time of `pochhammer` with four factors"
  reference: "The same"
  test: TRANSFORMTest.Math.Bessel_Derivatives
  vars: ["unitTests.x[6]"]
  page: mathematical-functions
- kind: code
  what: "Digamma function from 0.4 to 60.4 and from -6.8 to -6.1 (`psi`)"
  reference: "SciPy"
  test: TRANSFORMTest.Math.Digamma_Roots
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: mathematical-functions
not_covered: |
  - `factorial`, and `besselK` of low orders: only its derivative in time has a limit in a test.
  - `hypergeometric2F1` with $\lvert z \rvert$ near 1 or above.
  - The messages for inputs that the functions refuse.
references:
- {key: Abramowitz1964, text: "M. Abramowitz, I. A. Stegun. *Handbook of Mathematical Functions.* National Bureau of Standards, 1964. Chapter 9."}
- {key: Olver2010, text: "F. W. J. Olver and others (eds.). *NIST Handbook of Mathematical Functions.* Cambridge University Press, 2010."}
---
## Choosing

| Case | Function |
| --- | --- |
| Conduction or diffusion in a cylinder with sources, or changing in time; neutron flux in a cylinder | `besselJ`, `besselY` |
| Conduction in a cylinder or a round fin with heat loss | `besselI`, `besselK` |
| Factorial of a whole number | `factorial` |
| Factorial of any number, $\Gamma(z) = (z - 1)!$ | `gamma_Lanczos` |
| Derivative of $\ln \lvert \Gamma \rvert$ | `psi` |
| Series $_2F_1(a, b; c; z)$ | `hypergeometric2F1`, with the factors of `pochhammer` |
| Reaction rate or diffusion coefficient over the temperature | `arrheniusEquation` |
| Times at which a test signal of several cosines changes its level | `cosineSum_signChanges` |

## Equations

- **Bessel functions.** $J_k$ and $Y_n$ solve the first equation, $I_n$ and $K_n$ the second [Abramowitz1964]. On the axis $x = 0$, $I$ is finite, and so is $J$ of a whole or a positive order. $Y$ and $K$ are not.

$$x^2 y'' + x y' + (x^2 - n^2)\, y = 0, \qquad x^2 y'' + x y' - (x^2 + n^2)\, y = 0$$

- **Digamma function** [Olver2010]:

$$\psi(x) = \frac{d \ln \lvert \Gamma(x) \rvert}{d x}$$

- **Hypergeometric series,** with $n + 1$ terms and the rising factorial $(a)_i = a (a + 1) \cdots (a + i - 1)$:

$$_2F_1(a, b; c; z) = \sum_{i=0}^{n} \frac{(a)_i\, (b)_i}{(c)_i}\, \frac{z^i}{i!}$$

- **Arrhenius equation,** with an exponent $\beta$ on the whole term:

$$y = A\, \exp\!\left(-\left(\frac{E_a}{R\, T}\right)^{\beta}\right)$$

- **Sum of cosines,** whose changes of sign `cosineSum_signChanges` finds for $t$ from 0 to 1:

$$S(t) = \sum_j w_j \cos(2 \pi h_j t)$$

## Assumptions and limits

| Function | Order or parameter | Argument |
| --- | --- | --- |
| `besselJ` | Any, up to $10^6$ | Any with a whole order; with another order above 0 (0 is allowed for a positive order) and at most $10^6$ |
| `besselY`, `besselK` | Whole, 0 or higher | Above 0 |
| `besselI` | Whole, 0 or higher | Any. $I_0$ is infinite above 713.9. |
| `gamma_Lanczos` | | Below 171.6, not 0 and not a negative whole number. Below about -170 the result is 0. |
| `psi` | | Not 0 and not a negative whole number |
| `factorial` | | 0 to 170 |
| `hypergeometric2F1` | `c` not 0 and not a negative whole number, unless `a` or `b` is one too and closer to 0 | $\lvert z \rvert < 1$; also 1 if $c > a + b$, and -1 if $c > a + b - 1$; any if `a` or `b` is 0 or a negative whole number |

- **Poles.** At 0 and at negative whole numbers the gamma function and `psi` have no value. Do not call them there: `gamma_Lanczos` then stops or gives a large number without meaning.
- **Outside the other limits** the Bessel functions, `factorial`, `pochhammer` and `hypergeometric2F1` stop the run with a message. Results that are too large for a computer are infinite, without a message.
- **Error.** Compared with SciPy at 4000 arguments from 0.01 to 100, orders 0 to 6: `besselI` $10^{-14}$ and `besselK` $2 \cdot 10^{-7}$ of the value; `besselJ` with a whole order and `besselY` $10^{-7}$, taken relative to 1 or to the value if it is larger. `besselJ` of order 2.5 is within $10^{-14}$.
- **`besselJ` and `besselY` near a zero** keep this absolute error, so the relative error is large there.

## Use

- **`arrheniusEquation`:** the result has the unit of `A`. `beta` is not the exponent of the temperature in $A\,T^n \exp(-E_a/(R T))$; for that form multiply `A` by $T^n$. Give `Ea` per mole, or change `R`, and $T$ in kelvin.
- **`hypergeometric2F1`:** the default of 10 terms after the first is enough for small $z$ only. For $_2F_1(1, 1; 2; z)$ the result is 0.005 % too small at $z = 0.5$ and 7 % too small at $z = 0.9$. Double `n` until the result stays the same. If `a` or `b` is a negative whole number $-m$, set `n` to at least $m$: the series then ends by itself.
- **`cosineSum_signChanges`** returns the number of changes and then their places, filled up with zeros. The weights must not add up to zero. A sum that only touches zero has no change there. Two changes closer than about $10^{-5}$ divided by the highest $h_j$ can be missed. [`max_len_seq__sine_time`](linspace_1D.html) makes a test signal of them.
- **Time of a call:** for `besselJ` it grows with the larger one of order and argument. Calculate what is constant once, as a `final parameter`.

## Example

In a bare cylindrical core the neutron flux falls from the center to the edge like $J_0(2.405\, r/R)$. Its mean over the cross section is $2 J_1(2.405)/2.405$.

{{code special-functions.mo}}

At half the radius the flux is 0.670 of that in the center. The highest flux is 2.316 times the mean.

## Implementation

- **Whole orders.** $J_0$, $J_1$, $Y_0$, $Y_1$, $K_0$ and $K_1$ are the polynomial approximations of [Abramowitz1964]. Higher orders follow from recurrences, for $J$ in the direction that is stable.
- **Other orders of $J$** come from the downward recurrence and a sum that fixes the scale. Both are cut off where the rest is below the rounding.
