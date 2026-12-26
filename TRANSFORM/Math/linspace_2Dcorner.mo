within TRANSFORM.Math;
function linspace_2Dcorner
  "Create a linearly spaced 2D matrix from the linear interpolation of 4 corner values"
  extends TRANSFORM.Icons.Function;
  input Real x1 "Corner value x[1,1]";
  input Real x2 "Corner value x[1,end]";
  input Real x3 "Corner value x[end,1]";
  input Real x4 "Corner value x[end,end]";
  input Integer n1 "Number of rows";
  input Integer n2 "Number of columns";
  output Real y[n1,n2] "2-D matrix";
protected
  Real row[n2];
  Real col[n1];
algorithm
  if n1 == 1 and n2 == 1 then
    y[1, 1] := 0.25*(x1 + x2 + x3 + x4);
  elseif n1 == 1 then
    y[1, :] := linspace(
      0.5*(x1 + x3),
      0.5*(x2 + x4),
      n2);
  elseif n2 == 1 then
    y[:, 1] := linspace(
      0.5*(x1 + x2),
      0.5*(x3 + x4),
      n1);
  else
    y[1, :] := linspace(
      x1,
      x2,
      n2);
    y[:, n2] := linspace(
      x2,
      x4,
      n1);
    y[:, 1] := linspace(
      x1,
      x3,
      n1);
    y[n1, :] := linspace(
      x3,
      x4,
      n2);
    // The row loop variable is not named i: OpenModelica 1.27.1 inlines linspace, whose
    // own iterator i then shadows an outer i (wrong values or out-of-bounds).
    for iRow in 2:n1 - 1 loop
      for jCol in 2:n2 - 1 loop
        row := linspace(
          y[iRow, 1],
          y[iRow, n2],
          n2);
        col := linspace(
          y[1, jCol],
          y[n1, jCol],
          n1);
        y[iRow, jCol] := 0.5*(row[jCol] + col[iRow]);
      end for;
    end for;
  end if;
  annotation (smoothOrder=2, Documentation(info="<html>
<p>Matrix with given values in its four corners. Along the edges the values are evenly spaced, and inside they follow from both directions. With one row or one column the values are the means of the two edges they replace.</p>
<p>For <code>x1 = 0</code>, <code>x2 = 10</code>, <code>x3 = -5</code>, <code>x4 = 5</code>, <code>n1 = 5</code> and <code>n2 = 3</code>:</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><td>0</td><td>5</td><td>10</td></tr>
<tr><td>-1.25</td><td>3.75</td><td>8.75</td></tr>
<tr><td>-2.5</td><td>2.5</td><td>7.5</td></tr>
<tr><td>-3.75</td><td>1.25</td><td>6.25</td></tr>
<tr><td>-5</td><td>0</td><td>5</td></tr>
</table>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/linspace_2Dcorner.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end linspace_2Dcorner;
