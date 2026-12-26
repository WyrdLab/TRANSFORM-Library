---
title: Tables of values
class: TRANSFORM.Blocks.DataTable
kind: component
summary: These blocks hold numbers, integers or text in one place, for other components to read. One of them reads a table at a fixed point, so that a start value can come from data. Another arranges a vector as a matrix.
limit: The blocks do not check what the numbers mean. The value of another row or column, or a value in another unit, gives a wrong result without a message.
scope:
  code: Interpolation, held values, order of the elements
none:
not_applicable:
  calculation: The blocks hold and arrange values. Nothing is divided in space or time.
  validation: The blocks hold and arrange values. There is nothing to measure.
checks:
- kind: code
  what: "Value of a table between two points, with the columns exchanged: as the start value of a state, and as a parameter"
  reference: Interpolation by hand
  test: TRANSFORMTest.Blocks.Tables_StartValue
  vars: ["unitTests.x[4]", "unitTests.x[5]"]
  page: blocks
- kind: code
  what: "Value of a table with steps, and beyond the last point: extrapolated and held"
  reference: By hand
  test: TRANSFORMTest.Blocks.Tables_StartValue
  vars: ["unitTests.x[6]", "unitTests.x[7]", "unitTests.x[8]"]
  page: blocks
- kind: code
  what: "Entries read from a table that changes during the run, from a table of integers and from a table of text"
  reference: The values entered
  test: TRANSFORMTest.Blocks.Tables_StartValue
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  page: blocks
- kind: code
  what: "Elements of a 2 by 3 and a 3 by 2 matrix made from six values"
  reference: Row by row, by hand
  test: TRANSFORMTest.Blocks.ArrayToMatrix_Sources
  vars: ["unitTests.x[1]", "unitTests.x[2]", "unitTests.x[3]"]
  unit: " "
  page: blocks
not_covered: |
  - `DataTable` itself. `DataTable_Inputs`, `IntegerTable` and `StringTable` have the same form.
  - A table read from a file.
  - The smooth interpolations and the periodic extrapolation.
---
## Choosing

| Case | Class |
| --- | --- |
| Numbers that several components share | `DataTable` |
| The same, with values that change during the run | `DataTable_Inputs` |
| Indices, numbers of components | `IntegerTable` |
| Names, file names | `StringTable` |
| A value from a table as a start value or another parameter | `Tables.CombiTable1Ds_start` |
| A value from a table during the run | `CombiTable1Ds` of `Modelica.Blocks.Tables` |
| A signal with many elements that has to become a matrix | `ArrayToMatrix` |

## Equations

`DataTable`, `DataTable_Inputs`, `IntegerTable` and `StringTable` calculate nothing. A component reads a value by its row $i$ and column $j$ as `data.table[i, j]`, where `data` is the name of the block.

`CombiTable1Ds_start` reads each column $c$ of a table at the point `u_start`. The first column holds the points $u_k$ and must rise. With the default, straight lines between the points:

$$y_{start} = y_k + (y_{k+1} - y_k)\, \frac{u_{start} - u_k}{u_{k+1} - u_k}$$

`ArrayToMatrix` fills the matrix one row after the other:

$$y_{ij} = u_{(i-1)\, n_{columns} + j}$$

## Assumptions and limits

| Case | What happens |
| --- | --- |
| `u_start` outside the table, default | The line through the two nearest points goes on, without a message |
| The same with `verboseExtrapolation = true` | A warning |
| `extrapolation = HoldLastPoint` | The value of the nearest point |
| `extrapolation = Periodic` | The table repeats |
| `extrapolation = NoExtrapolation` | The run stops with a message |
| `CombiTable1Ds_start` without a table | The model does not start; a message says that the table is empty |
| `ArrayToMatrix` with `n` larger than `nrows*ncolumns` | The last elements are left out, without a message |
| `ArrayToMatrix` with `n` smaller than `nrows*ncolumns` | The model does not translate |

## Use

- **Write the unit in the comment.** The tables hold plain numbers. A temperature in degrees Celsius that a component takes as kelvin gives no message.
- **One table for start and run.** Give `CombiTable1Ds_start` and the table that is read during the run the same `data.table`, `columns`, `smoothness` and `extrapolation`, and as `u_start` the first input of the run. The start value then fits the run, as in the example.
- **`y_start` is an array** with one element for each entry of `columns`. By default these are all columns after the first, so column 2 is `y_start[1]`.
- **A table from a file:** set `tableOnFile = true`, `tableName` and `fileName`. Set `columns` too: its default then selects column 2 only. The file is a text or a MAT file in the format of `Modelica.Blocks.Tables.CombiTable1Ds`.
- **`DataTable_Inputs`** takes expressions for its elements, for example `table = [time, 2*time]`. The size stays fixed.

## Example

The steady temperature of a body was measured at four heater powers. The body starts at the temperature that belongs to 150 W. At 100 s the power goes to 300 W, and the body follows with a time constant of 300 s.

{{code tables.mo}}

The body starts at 62.5 °C, halfway between 45 and 80 °C. At 400 s it is at 102.0 °C, on its way to 125 °C.
