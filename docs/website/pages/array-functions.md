---
title: Functions for arrays and test sequences
class: TRANSFORM.Math.linspace_1D
kind: function
summary: These functions fill, compare and reduce arrays. They make start values and spacings for divided models, share areas between two divisions, and make sequences that excite a system in a test.
limit: Most functions do not check their inputs. Look at the conditions below when a result looks strange.
scope:
  code: Spacing, sums, selections, shares of areas, test sequences
not_applicable:
  calculation: The functions calculate with given numbers. Nothing is divided in space or time.
  validation: The functions are mathematics. There is nothing to measure.
checks:
- kind: code
  what: "Evenly spaced values, one element each: one point, two columns, four lines (`linspace_1D`, `linspaceRepeat_1D`, `linspaceRepeat_1D_multi`)"
  reference: By hand
  test: TRANSFORMTest.Math.Arrays_Sequences
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: mathematical-functions
- kind: code
  what: "Integral over a table with uneven steps (`integral_TrapezoidalRule`)"
  reference: By hand
  test: TRANSFORMTest.Math.Arrays_Sequences
  vars: ["unitTests.x[4]"]
  page: mathematical-functions
- kind: code
  what: "One element each: running sum, a point inside a matrix with given corners, and three points of an array with given faces (`cumulativeSum`, `linspace_2Dcorner`, `linspace_3Dface`)"
  reference: By hand
  test: TRANSFORMTest.Math.Arrays_Spacing
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]"]
  page: mathematical-functions
- kind: code
  what: "Spacing with a constant ratio between positive and between negative ends, and radii of rings with equal areas (`logspace`, `logspace_dx`, `radialspace`)"
  reference: Geometric sequence and ring areas, by hand
  test: TRANSFORMTest.Math.Arrays_Spacing
  vars: ["unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: mathematical-functions
- kind: code
  what: "Selected, compared and exchanged elements, partly written as the digits of one number (`indexFilter`, `xor`, `replaceArrayValues`)"
  reference: By hand
  test: TRANSFORMTest.Math.Tables_Selection
  vars: ["unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  unit: " "
  page: mathematical-functions
- kind: code
  what: "Shares of three areas with moving borders in three fixed ones, areas of size 0 included (`variableFactor`, `meanFactor`)"
  reference: Overlap of the areas, by hand
  test: TRANSFORMTest.Math.AreaShares_CubicRoots
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  unit: " "
  page: area-shares
- kind: code
  what: "Binary sequence of 15 values in a signal (`max_len_seq`)"
  reference: Division of polynomials modulo 2, calculated outside Modelica
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[1]"]
  page: blocks
- kind: code
  what: "Binary sequences of 2, 3 and 5 to 11 digits: number of ones, and of ones followed by another one three steps later, each as one weighted sum over all lengths"
  reference: Known numbers for a sequence of full length
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: blocks
- kind: code
  what: "Ternary sequence of 26 values in a signal, and a weighted sum of the pairs without a zero, three steps apart, in sequences of 4, 5 and 6 digits (`max_len_seq_ternary`)"
  reference: Recurrence modulo 3, and known numbers for a sequence of full length
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[2]", "unitTests.x[6]"]
  page: blocks
- kind: code
  what: "Sum of 64 samples of a sequence from three cosines (`max_len_seq_sine`)"
  reference: Sign of the sum of the cosines, calculated outside Modelica
  test: TRANSFORMTest.Math.Arrays_Sequences
  vars: ["unitTests.x[8]"]
  page: mathematical-functions
- kind: code
  what: "Third time of change of such a sequence with its first level, and two of the lengths between the changes (`max_len_seq__sine_time`)"
  reference: Roots of the sum of the cosines, calculated outside Modelica
  test: TRANSFORMTest.Math.Arrays_Sequences
  vars: ["unitTests.x[9]", "unitTests.x[12]"]
  page: mathematical-functions
- kind: code
  what: "Sum of nine samples of a sequence whose sum of cosines is exactly zero in the middle one, which has the lower level (`max_len_seq_sine`)"
  reference: "By hand"
  test: TRANSFORMTest.Math.Parabola_BesselHighOrder
  vars: ["unitTests.x[6]"]
  unit: " "
  page: mathematical-functions
not_covered: |
  - `linspace_2Dedge`, `linspaceRepeat_2Dedge` and `linspaceRepeat_3Dface`.
  - `mean`, `diff`, `exists` and the three functions `fillArray_...`.
---
## Choosing

| Case | Function |
| --- | --- |
| Start values along a pipe or wall | `linspace_1D`; for several quantities `linspaceRepeat_1D`; for several quantities in several rows `linspaceRepeat_1D_multi` |
| Start values in a body of two or three dimensions | From corners `linspace_2Dcorner`; from edges `linspace_2Dedge`; from faces `linspace_3Dface`; for several quantities `linspaceRepeat_2Dedge`, `linspaceRepeat_3Dface` |
| The same vector in every volume or node | `fillArray_1D`, `fillArray_2D`, `fillArray_3D` |
| Layers that grow by a constant ratio | `logspace`; only the thicknesses `logspace_dx` |
| Rings of equal volume | `radialspace` |
| Sum, difference, mean, integral | `cumulativeSum`, `diff`, `mean`, `integral_TrapezoidalRule`; of a smooth curve `csplineIntegral` |
| Find, select, compare or exchange elements | `exists`, `indexFilter`, `xor`, `replaceArrayValues` |
| Heat between areas with moving borders and fixed areas | `variableFactor`, `meanFactor` |
| Sequence for exciting a system | Two levels `max_len_seq`, three levels `max_len_seq_ternary`, chosen frequencies `max_len_seq_sine` or `max_len_seq__sine_time` |

The functions that end in `_der` are derivatives. Tools use them by themselves.

## Equations

- **Constant ratio,** `logspace`. The inputs are the first and the last value themselves, not their exponents.

$$x_i = x_1 \left(\frac{x_n}{x_1}\right)^{(i - 1)/(n - 1)}$$

- **Equal ring areas,** `radialspace`:

$$r_i^2 = r_1^2 + \frac{i - 1}{n - 1} \left(r_n^2 - r_1^2\right)$$

- **Shares of areas.** $O_{ij}$ is the overlap of the variable area $A_i$ and the fixed area $B_j$, when both divisions start at the same end:

$$f_{ij} = \frac{O_{ij}}{B_j}, \qquad f^A_{ij} = \frac{O_{ij}}{A_i}$$

`variableFactor` returns $f$, `meanFactor` returns $f^A$ and $f$. For an area of size 0 the shares are 0. An amount of heat that is even over each fixed area is shared out with $Q_i = \sum_j f_{ij} Q_j$ (at connected heat ports with a minus sign), and the mean temperature of a variable area is $T_i = \sum_j f^A_{ij} T_j$.

- **Ternary sequence,** with -1 in place of 2 and the factors $g_j$ (`generator`):

$$y_i = \sum_j g_j\, y_{i - j} \bmod 3$$

`seed` holds the values before the first, the latest one first. `bias` is added to the result only.

## Assumptions and limits

| Function | Condition | Otherwise |
| --- | --- | --- |
| `logspace`, `logspace_dx` | Both ends above 0, or both below | The run stops with a message |
| `variableFactor`, `meanFactor` | No negative area, and the same total on both sides within $10^{-6}$ of it | Another total stops the run with a message; a negative area is not checked |
| `indexFilter` | Every element of `target` once in `source`, and `source` longer than `target` | The run stops with a message |
| `xor` | Zeros and ones only | The run stops with a message |
| `max_len_seq`, `max_len_seq_ternary` | A generator of full length; a seed that is not all zeros | The sequence repeats too soon, without a message; a seed of zeros stops the run |
| `max_len_seq__sine_time` | At least one harmonic that is not 0, and weights that do not add up to zero | The run stops with a message |
| `csplineIntegral` | At least two points with rising `x`, and the slopes there, from `splineDerivatives` | Not checked. Outside the points the curve goes on as a straight line |
| `max_len_seq_sine` | Largest harmonic, without its sign, at least 2 | The run stops with a message |

- **One element:** `linspace_1D`, `linspaceRepeat_1D` and `linspaceRepeat_1D_multi` return the mean of the two ends, `logspace` the last value.
- **Corners and edges:** where two edges or faces meet that both hold their value, `linspace_2Dedge` and `linspace_3Dface` take the mean.
- **A division of one element:** `linspace_2Dedge` and `linspace_3Dface` leave out the two values at its ends, unless all divisions have one element. `linspace_2Dcorner` takes the means of the corners it joins.

## Use

- **Number of points:** `n` counts the points in all functions for spacing. For four rings, `radialspace` needs `n = 5`.
- **`linspace_2Dedge`:** set the element of `exposeState` to `false` for an edge whose value should not be held, for example `{true,true,true,false}`. The elements of this edge are then the mean of its value and the straight line between the two edges beside it. Its corners take the value of the edge beside it, if that edge is held.
- **`mean`** counts all elements the same. For volumes or areas of different size, weight them yourself.
- **`exists`** compares exactly by default. Give `eps` when the numbers were calculated.
- **Test signals:** the blocks [`PRBS`](../Blocks/Noise/PRBS.html), `PRTS` and `MFBS` make signals of these sequences and have generators of full length ready. Use the functions only if you need the numbers themselves.
- **`max_len_seq__sine_time`:** the last element of the result is the first level, not a time. `max_len_seq_sine` gives as many samples as the square of the largest harmonic without its sign, at even steps, both ends of the period included.

## Example

A rod with a radius of 10 mm is divided into four rings of equal volume, so the mean temperature needs no weights.

{{code array-functions.mo}}

The borders lie at 5, 7.07, 8.66 and 10 mm, and each ring has 78.5 mm². The mean temperature is 750 K, and all rings together give 36.1 kW per meter.
