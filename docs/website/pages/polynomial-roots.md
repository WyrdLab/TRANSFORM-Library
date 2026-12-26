---
title: Roots of a cubic equation
class: TRANSFORM.Math.cubicRoots_Real
kind: function
summary: "These functions solve $a x^3 + b x^2 + c x + d = 0$ by a formula, without iteration. One returns all roots, one the real roots, and one the only real root in an interval that you give."
limit: The factor `a` must not be zero. The functions do not solve quadratic equations.
scope:
  code: Different, equal and complex roots, sizes from 10⁻⁵ to 1000
not_applicable:
  calculation: The functions evaluate a formula. Nothing is divided in space or time.
  validation: The functions are mathematics. There is nothing to measure.
checks:
- kind: code
  what: "Largest and middle root of a cubic with the roots 10, 20 and 30, and with twice these roots (`ccubicRoots`)"
  reference: Factored equation, by hand
  test: TRANSFORMTest.Math.AreaShares_CubicRoots
  vars: ["unitTests.x[5]", "unitTests.x[6]"]
  page: area-shares
- kind: code
  what: "Three equal roots of 2 and of 4 (`ccubicRoots`)"
  reference: Factored equation, by hand
  test: TRANSFORMTest.Math.AreaShares_CubicRoots
  vars: ["unitTests.x[7]", "unitTests.x[8]"]
  page: area-shares
- kind: code
  what: "Real root with a small linear factor, $10^{-6}$ and $2 \\cdot 10^{-5}$ (`ccubicRoots`)"
  reference: Root of the equation, calculated outside Modelica
  test: TRANSFORMTest.Math.AreaShares_CubicRoots
  vars: ["unitTests.x[9]", "unitTests.x[10]"]
  page: area-shares
- kind: code
  what: "The only real root of an equation with two complex ones (`cubicRoots_Real`)"
  reference: Factored equation, by hand
  test: TRANSFORMTest.Math.AreaShares_CubicRoots
  vars: ["unitTests.x[11]"]
  page: area-shares
- kind: code
  what: "Root at the lower bound of an interval without an upper one, and the only real root of 500 and 1000 between 300 and 3000 (`cubicRoots_SingleReal`)"
  reference: Factored equation, by hand
  test: TRANSFORMTest.Math.AreaShares_CubicRoots
  vars: ["unitTests.x[12]", "unitTests.x[13]"]
  page: area-shares
- kind: code
  what: "Number of real roots while the roots grow from $10^{-5}$ to 794: one, two equal, three, three with two of them $10^{-6}$ of their size apart, and one beside a complex pair with imaginary parts of $10^{-6}$ of its size (`nRoots`)"
  reference: "Factored equations, by hand"
  test: TRANSFORMTest.Math.Digamma_Roots
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Decimal logarithm of the only real root, for the same sizes"
  reference: "Factored equation, by hand"
  test: TRANSFORMTest.Math.Digamma_Roots
  vars: ["unitTests.x[7]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Larger of the two values returned for a double root, over its size, for the same sizes"
  reference: "Factored equation, by hand"
  test: TRANSFORMTest.Math.Digamma_Roots
  vars: ["unitTests.x[8]"]
  page: mathematical-functions
not_covered: |
  - The values of roots that are close to each other but not equal, and the imaginary parts of complex roots.
  - The messages of `cubicRoots_SingleReal`.
---
## Choosing

| Case | Function |
| --- | --- |
| One root is wanted, and its range is known, such as a level between empty and full | `cubicRoots_SingleReal` |
| All real roots | `cubicRoots_Real` |
| All roots, complex ones included | `ccubicRoots`, in `Math.ComplexMath` |
| Square root of a number that can be negative | `csqrt`, in `Math.ComplexMath` |

## Equations

$$e = \frac{1}{a}\left(c - \frac{b^2}{3 a}\right), \qquad g = \frac{1}{a}\left(d + \frac{2 b^3}{27 a^2} - \frac{b c}{3 a}\right)$$

$w$ is a solution of $w^2 + g\, w - e^3/27 = 0$ that is not zero, and $z_1$, $z_2$, $z_3$ are its three complex cube roots. The roots are

$$x_k = z_k - \frac{e}{3 z_k} - \frac{b}{3 a}$$

If both solutions $w$ are zero, all three roots are $-b/(3a)$.

The sign of $D = (e/3)^3 + g^2/4$ tells how many are real:

| $D$ | Roots | `nRoots` |
| --- | --- | --- |
| Below 0 | Three different real ones | 3 |
| 0, within rounding | Real, two or all three equal | 2 |
| Above 0 | One real, two complex | 1 |

## Assumptions and limits

- **`a` = 0** stops the run with a message.
- **Order.** The roots are not sorted. Which root stands in which place can change when the factors change during a run.
- **`cubicRoots_Real` with one real root:** the other two places hold 999. Look at `nRoots` before you use them.
- **`cubicRoots_SingleReal`** stops the run with a message when the interval holds no real root or more than one. Two equal roots count as two. The bounds belong to the interval. A root outside by no more than rounding counts too, and the result is then the bound.
- **Close roots.** Rounding moves equal or nearly equal roots much more than others: two equal ones by about $10^{-8}$ of the largest root. For the roots 1, 1 and 1002 the result is 0.999997 and 1.000003 for the equal pair.

## Use

- **Prefer `cubicRoots_SingleReal` in a model.** It returns the same physical root all the time, while an element of `roots` can jump from one root to another.
- **Choose the interval from the physics,** and check that no second root can enter it, also in the limits such as an empty or a full tank.
- **In OpenModelica** a model cannot take the array of complex numbers from `ccubicRoots`. Take the real and imaginary parts:

```
(, nRoots, re, im) = TRANSFORM.Math.ComplexMath.ccubicRoots(a, b, c, d);
```

## Example

The volume of liquid in a sphere of radius $R$ with the level $L$ is $V = \pi L^2 (3R - L)/3$. The level is the root of $L^3 - 3 R L^2 + 3V/\pi = 0$ between 0 and $2R$.

{{code polynomial-roots.mo}}

The level is 1.305 m with a quarter of the tank filled and 2.695 m with three quarters.

An empty or a full tank would stop this model: there two equal roots lie in the interval. Keep the volume away from both ends.
