Every page has the same sections in the same order. A section is left out only when it has nothing to say.

## Sections

| Section | What it holds |
| --- | --- |
| Top of the page | What the model calculates, its main limit, and how far it has been checked |
| Choosing | Which class fits which case. Only on the page of a package. |
| Equations | The equations that are solved |
| Assumptions and limits | Where the model holds, and what happens outside |
| Use | How to set it up, connect it and start it |
| Example | A small model to copy, with the result it should give |
| Ports and parameters | Everything that can be connected or set. For a function: Inputs and output. |
| Implementation | Numerical choices that change the result |
| Verification and validation | What has been checked, with what result, and what has not been checked |
| References | Where the equations and the data come from |

## Evidence

Three kinds of evidence are kept apart. They follow the definitions of ASME and NAFEMS.

- **Code verification** compares the implemented equations with exact solutions, hand calculations or independent calculations.
- **Calculation verification** estimates the numerical error of a calculation by refining its mesh or its time step. It holds for the case shown; your own case needs its own check.
- **Validation** compares predictions with measurements. It counts for your intended use only as far as the conditions are close to yours.

### Checks and reported comparisons

A **check** has a limit, and a test applies it automatically each time. The table shows the deviation that comes closest to its limit, in all tools of the run record; for a convergence study it shows the observed order. Each tool must pass on its own.

A **reported comparison** comes from a separate analysis, usually of measurements. The table gives its result in words and links to the analysis. No limit is set on the agreement, so read it before you rely on the model.

| At the top of the page | Meaning |
| --- | --- |
| ● 5 checks within limits | Every comparison has a limit, and all results are inside. |
| ◐ 2 checks within limits, 1 reported comparison | Part of the evidence has no limit, or comes only from whole systems. |
| ✕ 1 of 5 checks outside its limit | At least one result misses its limit. |
| ○ No direct check | No comparison is listed for this class. |
| – Not applicable | This kind of evidence has no meaning here. The reason is given. |

A limit belongs to the test. It is no requirement of any plant or application, and a result inside it may still be too far off for your use.

A **system check** compares a whole circuit. It says little about one model alone, because the errors of two models can cancel.

### Run record

Each page names the tools, their versions, the date and the exact versions of the library and of the tests. The numbers of all checks are read from the result files of that run. All rows of all pages are also in one table, [evidence.csv](evidence.csv).

## Use in quality assurance

These pages describe a library and its tests. They do not approve it for any use. A user who needs approved software has to define the requirements of that use, choose or add checks for them, and review and record the result under their own program. The run record, the limits and the table of evidence are meant to make that work shorter.
