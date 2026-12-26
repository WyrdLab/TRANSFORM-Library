---
title: Checks, errors and text output
class: TRANSFORM.Utilities.Diagnostics.AssertEquality
kind: component
summary: These classes check a model while it runs. They stop the run when two signals differ, calculate errors against reference values, mark variables for a regression test and write values to a text file. Three functions for strings belong to them.
limit: A check with `AssertEquality` acts at the steps of the solver. A difference that comes and goes between two steps is not seen.
scope:
  code: Verdicts, difference, lines of the file, strings
none:
not_applicable:
  calculation: The classes compare and write values. Nothing is divided in space or time.
  validation: The classes compare and write values. There is nothing to measure.
checks:
- kind: code
  what: "Verdict `allPassed` of `UnitTests` for an error that is there all the time, one that ends before `t_check`, one that comes for a while after it, and one that is already there at `t_check` (1 is true)"
  reference: Definition by hand
  test: TRANSFORMTest.Utilities.UnitTests_PlotMap_Grashof
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]", "unitTests.x[9]"]
  unit: " "
  page: utilities-and-sensors
- kind: code
  what: "Difference of two signals that come near each other, 0 below a threshold of 1.5 (`CheckEquality`)"
  reference: By hand
  test: TRANSFORMTest.Blocks.Hold_Decay
  vars: ["unitTests.x[7]"]
  unit: " "
  page: utilities-and-sensors
- kind: code
  what: "Lines of `printToFile` every 0.3 s up to 3.3 s, with an output point every 0.25 s: their number and the sums of their times and values"
  reference: By hand
  test: TRANSFORMTest.Utilities.PrintToFile_Lines
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: utilities-and-sensors
- kind: code
  what: "Joined strings, with the four choices for the outer delimiter and for a single string (`concatenate`)"
  reference: By hand
  test: TRANSFORMTest.Utilities.Checks_Strings
  vars: ["unitTests.x[2]", "unitTests.x[3]", "unitTests.x[4]"]
  unit: " "
  page: utilities-and-sensors
- kind: code
  what: "Names with running numbers up to two digits, by the length of one and the place of another (`fillNumString`)"
  reference: "By hand"
  test: TRANSFORMTest.Utilities.Visualizers.Displays_Limits
  vars: ["unitTests.x[6]", "unitTests.x[7]"]
  page: utilities-and-sensors
not_covered: |
  - That `AssertEquality` and `AssertInequality` stop a run. The tests only check that they let a run go on while the condition holds or before `startTime`.
  - The relative errors, and `AbsRelRMS` with values near zero.
  - `index`.
---
## Choosing

| Case | Class |
| --- | --- |
| Stop the run when two signals differ | `Diagnostics.AssertEquality` |
| Stop the run when one signal is not above another | `Diagnostics.AssertInequality` |
| See the difference and let the run go on | `Diagnostics.CheckEquality` |
| Compare several variables with reference values and get one verdict, or mark them for a regression test | `ErrorAnalysis.UnitTests` |
| The same errors in an equation of your own | `ErrorAnalysis.AbsRelRMS` |
| Write a variable to a text file | `printToFile` |
| Join strings | `Strings.concatenate` |
| Make an array of names with numbers | `Strings.fillNumString` |
| Find a string in a list | `Strings.index` |

`Errors_AbsRelRMSold` is obsolete. `AbsRelRMS` takes its place.

## Equations

| Class | Condition or result |
| --- | --- |
| `AssertEquality` | Stops unless $\lvert u_1 - u_2 \rvert < \varepsilon$ |
| `AssertInequality` | Stops unless $u_1 > u_2 - \varepsilon$ |
| `CheckEquality` | $y = u_2 - u_1$, and 0 where $\lvert u_1 - u_2 \rvert < \varepsilon$ |

$\varepsilon$ is `threshold`. For the variables $x_i$ and the references $r_i$, `UnitTests` and `AbsRelRMS` calculate

$$e_i = x_i - r_i, \qquad e_{rel,i} = \frac{x_i - r_i}{r_i}, \qquad e_{rms} = \sqrt{\frac{1}{n} \sum_{i=1}^{n} e_i^2}$$

and `Error_rmsRel` the same from the relative errors. The test passes while $e_{rms}$ is below `errorExpected`.

## Assumptions and limits

| Case | What happens |
| --- | --- |
| `threshold = 0`, the default of `AssertInequality` | Equal signals stop the run too |
| Up to `startTime`, counted from the start of the run | `AssertEquality` and `AssertInequality` check nothing |
| `UnitTests` without `errorCalcs = true` | Nothing is compared. The errors are `Modelica.Constants.inf`, but `allPassed` is true. |
| `t_check` after the end of the run | `allPassed` is true without a comparison |
| `UnitTests` with variables of different size | Pressures in Pa hide errors of temperatures, because the verdict uses the absolute errors |
| `UnitTests` with many variables | One large error is spread over all of them by the mean |
| An error up to `tolerance`, by default 2·10<sup>-14</sup> | Counts as zero |
| A reference that is zero, within `tolerance` | The relative error is the value $x_i$ itself |
| `index` does not find the string | The result is 0. Upper and lower case count as different. |

## Use

- **A limit that a model must not cross:** use `AssertInequality`. For an upper limit connect the limit to `u1` and the signal to `u2`, for a lower limit the other way round. Write in `message` what the user should do. The message also shows the time and both signals.
- **Late start:** set `startTime` to skip a transient at the start. For `UnitTests` this is `t_check`, which is a point in time, not a duration.
- **`allPassed` of `UnitTests`** judges the run from `t_check` on. Once false, it stays false. Give each group of variables of one size its own block, or divide by a typical size first.
- **Regression test:** list the variables in `x` and set `n`. Reference values are not needed for that.
- **`printToFile` adds lines** to a file that exists: delete it before a new run. With an empty `fileName` the lines go to the message window. The solver stops at each line. Time and value have six significant digits.
- **Names with numbers:** `fillNumString(3, "group")` gives group_1, group_2 and group_3. Spaces in the string are removed, except with `number = false`.

## Example

A body cools from 400 K toward 300 K with a time constant of 50 s. The run is compared with the exact solution.

{{code diagnostics.mo}}

The body has 313.5 K at 100 s. The error stays below 0.1 K, so the run reaches its end and `unitTests.allPassed` is true. The file `temperature.txt` gets a line at 0, 20, 40, 60, 80 and 100 s. OpenModelica can leave out the last one or write one after the end, because the run ends at a multiple of `dtime`.
