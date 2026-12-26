---
title: Test signals with two or three levels
class: TRANSFORM.Blocks.Noise.PRBS
kind: component
summary: These blocks make signals that jump between two or three levels and excite a system at many frequencies at once. The jumps look random but are the same in every run. From the response one gets the gain and phase of the system.
limit: A frequency response follows only from whole periods, after the start-up has died out, and only if the jumps are small enough for a linear response.
scope:
  code: Order of the levels, times of the changes, start within a period
none:
not_applicable:
  calculation: The levels are calculated once, and the changes are events. Nothing is divided in space or time.
  validation: The blocks make defined signals. There is nothing to measure.
checks:
- kind: code
  what: "Level of `PRBS` with 4 bits and own start values, at 22 times in two and a half periods"
  reference: Division of polynomials with coefficients 0 and 1, calculated outside Modelica
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[1]"]
  page: blocks
- kind: code
  what: "Sequences of `PRBS` for 2, 3 and 5 to 11 bits: weighted sums of the number of ones, and of ones with another one three steps later"
  reference: Known counts of a sequence of maximal length
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: blocks
- kind: code
  what: "Level of `PRTS` with 3 digits, at 22 times in nearly three periods"
  reference: Recurrence modulo 3, calculated outside Modelica
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[2]"]
  page: blocks
- kind: code
  what: "Sequences of `PRTS` for 4 to 6 digits: weighted sum of the number of pairs of values other than zero"
  reference: Known count of a sequence of maximal length
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[6]"]
  page: blocks
- kind: code
  what: "Level of `MFBS` less than 0.2 ms before and after selected changes in the first and second period of 1 s: default harmonics with two sets of weights, and the harmonics 1 and 3"
  reference: Roots of the sum of cosines, calculated outside Modelica
  test: TRANSFORMTest.Blocks.MFBS_SwitchTimes
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  unit: " "
  page: blocks
- kind: code
  what: "Time that the same three signals spend at the upper level, also over one whole period"
  reference: The same roots
  test: TRANSFORMTest.Blocks.MFBS_SwitchTimes
  vars: ["unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]"]
  unit: " "
  page: blocks
- kind: code
  what: "Integral of `MFBS` over time: four cosines with own weights, and the weighted sum of three signals with the three sets of weights and the harmonics 1, 2, 3, 5, 8, 13 and 20"
  reference: The roots of these sums
  test: TRANSFORMTest.Blocks.Binary_Ternary_Sequences
  vars: ["unitTests.x[7]", "unitTests.x[8]"]
  page: blocks
- kind: code
  what: "Integral of `MFBS` over up to 96 and 286 periods"
  reference: Changes of the level by hand
  test: TRANSFORMTest.Blocks.Sequence_PeriodStarts
  vars: ["unitTests.x[1]", "unitTests.x[2]"]
  page: blocks
- kind: code
  what: "All three blocks with a `startTime` before the start of the run"
  reference: Level that belongs to the time since `startTime`, by hand or outside Modelica
  test: TRANSFORMTest.Blocks.Sequence_PeriodStarts
  vars: ["unitTests.x[3]", "unitTests.x[4]", "unitTests.x[5]", "unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]", "unitTests.x[9]"]
  page: blocks
not_covered: |
  - The default generators of `PRBS` for 12 to 15 bits and of `PRTS` for 7 and 8 digits.
  - `MFBS` with the default harmonics and the second set of weights.
  - Generators of your own that repeat too soon.
  - The spectrum of the signals, and a frequency response found with them.
references:
- {key: WikipediaLFSR, text: "Wikipedia. *Linear-feedback shift register*, section \"Some polynomials for maximal LFSRs\". [en.wikipedia.org](https://en.wikipedia.org/wiki/Linear-feedback_shift_register)"}
---
## Choosing

| Case | Class |
| --- | --- |
| Frequencies over a wide range, all about equally strong | `PRBS` |
| The same for a system that is not quite linear. The signal has only odd harmonics, and the square of its swing around the middle level only even ones, so the two can be told apart | `PRTS` |
| A few chosen frequencies | `MFBS` |

## Equations

All three signals are `offset` before `startTime` $t_0$. After it they repeat with the period $T$:

$$y = y_0 + A\, (v + b)$$

$y_0$ is `offset`, $A$ is `amplitude` and $b$ is `bias`. The value $v$ is 0 or 1 for `PRBS` and `MFBS`, and -1, 0 or 1 for `PRTS`.

**`PRBS`** takes $v$ from a shift register of $n$ bits (`nBits`). A new value comes in each step of the length $1/f$ (`freqHz`). The default generators give the longest sequence there is [WikipediaLFSR], with $2^{n-1}$ ones and one zero less:

$$N = 2^n - 1, \qquad T = \frac{N}{f}$$

**`PRTS`** does the same with three values. $N = 3^n - 1$, and the second half of the period is the first with the opposite sign.

**`MFBS`** is 1 where a sum of cosines is positive and 0 where it is negative, with the weights $w_j$ (`weights`) and the harmonics $h_j$ (`harmonics`):

$$\sum_j w_j \cos \left(2 \pi h_j \frac{t - t_0}{T}\right) > 0$$

{{figure binary-sequences | One period of each signal with amplitude 1 and without bias, and the amplitudes of the sine waves that it consists of. Harmonic k has the frequency k/T. Harmonics up to 128 with an amplitude above 0.002 are shown.}}

Each harmonic $k$ of `PRBS` has the amplitude

$$a_k = A\, \frac{\sqrt{N + 1}}{N} \left|\frac{\sin(\pi k/N)}{\pi k/N}\right|$$

It falls to 71 % at $0.44\, f$ and to zero at $f$.

## Assumptions and limits

- **Bits:** 2 to 15 for `PRBS` and 3 to 8 for `PRTS`. Other values stop the run with a message, unless you give your own `generator`.
- **Own generators** are not checked for the length of the sequence. A bad one repeats too soon.
- **`freqHz` and `period`** must be above zero. There is no message for it.
- **`seed`** chooses where in the sequence the signal begins. It must not be all zeros, or the run stops with a message.
- **Weights of `MFBS`** must add up to more than zero, or the run stops with a message. The signal then begins at the upper level.
- **Every change is an event** at which the solver stops and starts again. With the default harmonics `MFBS` has 56, 50 or 96 changes in a period for the three sets of weights.

## Use

### Setting the signal up

1. **Period:** the reciprocal of the lowest frequency you need. For `PRBS` this is $N/f$.
2. **Highest frequency for the analysis:** about $0.44\, f$ for `PRBS`, the largest of `harmonics` over the period for `MFBS`. All signals also contain higher ones.
3. **Levels:** `amplitude` is the *difference* between neighboring levels. By default the two-level signals jump between `offset` and `offset + amplitude`, on one side only. Set `bias = -0.5` to center them.
4. **Run time:** wait until the start-up has died out, then use one or more whole periods.

### Weights of MFBS

`use_SetWeight` selects one of three sets for the harmonics 1, 2, 4, 8, 16, 32 and 64. The table gives the smallest and the largest amplitude of these harmonics for an `amplitude` of 1, and the shortest time between two changes.

| `use_SetWeight` | Amplitudes | Part of the variance in these harmonics | Shortest time |
| --- | --- | --- | --- |
| 1 (default) | 0.18 to 0.25 | 65 % | 0.0025 $T$ |
| 2 | 0.19 to 0.26 | 71 % | 0.0032 $T$ |
| 3 | 0.08 to 0.31, rising with the frequency | 65 % | 0.0007 $T$ |

For your own set, give `weights` and `harmonics` together, with equal lengths. The signal also contains other harmonics, and a chosen one can turn out weak. Check its amplitude, as `a` in the example does.

### Mistakes that give no message

- **The mean is not the middle.** `PRBS` is at the upper level for one step more than at the lower one, the part $2^{n-1}/N$ of the time. `MFBS` spends 47.3, 49.5 or 44.1 % of the time there with the three sets of weights. With `bias = -0.5` the mean therefore differs from `offset`. If this matters, as for the level of a tank, which then drifts, set `bias` to minus this part.
- **A device that is too slow** for the shortest time between two changes does not follow the signal. Use the motion it really makes as the input of your analysis.
- **Output interval.** An interval longer than the shortest step loses changes in the stored result.

## Example

The gain of a first-order system with a time constant of 5 s is wanted at three frequencies: 1, 3 and 9 cycles in 100 s. The integrals over the second period give the gain at each of them.

{{code binary-sequences.mo}}

The gains at the end are 0.954, 0.728 and 0.333. The exact ones are $1/\sqrt{1 + (2 \pi f_k \cdot 5\,\mathrm{s})^2}$ with the frequency $f_k$: 0.954, 0.728 and 0.333.

## Implementation

The times of the changes of `MFBS` are found before the run, as the places where the sum of cosines changes its sign, and not on a grid of points. A place where the sum only touches zero, or passes it by less than $10^{-12}$ of the weights, is no change. Two changes closer than about $10^{-5}\, T$ divided by the largest harmonic can be missed.
