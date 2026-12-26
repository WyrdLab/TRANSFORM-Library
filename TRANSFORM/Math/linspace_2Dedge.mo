within TRANSFORM.Math;
function linspace_2Dedge
  "Create a linearly spaced 2D matrix from the linear interpolation of 4 edge values"
  extends TRANSFORM.Icons.Function;
  input Real x1 "Edge value x[1,:]";
  input Real x2 "Edge value x[end,:]";
  input Real x3 "Edge value x[:,1]";
  input Real x4 "Edge value x[:,end]";
  input Integer n1 "Number of rows";
  input Integer n2 "Number of columns";
  input Boolean exposeState[4]={true,true,true,true}
    "= true then set edge to value specified else linspace_1D";
  output Real y[n1,n2] "2-D matrix";
protected
  Real row[n2];
  Real col[n1];
algorithm
  if n1 == 1 and n2 == 1 then
    y[1, 1] := 0.25*(x1 + x3 + x4 + x2);
  elseif n1 == 1 then
    y[1, :] := linspace(x3,x4,n2);
  elseif n2 == 1 then
    y[:, 1] := linspace(x1,x2,n1);
  else
  if exposeState[1] and exposeState[2] and exposeState[3] and exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := x2*ones(n2);
    y[:, 1] := x3*ones(n1);
    y[:, n2] := x4*ones(n1);
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1, n2] := 0.5*(x2 + x4);
  elseif exposeState[1] and exposeState[2] and exposeState[3] and not exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := x2*ones(n2);
    y[:, 1] := x3*ones(n1);
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := x1;
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1,n2] := x2;
  elseif exposeState[1] and exposeState[2] and not exposeState[3] and exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := x2*ones(n2);
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := x4*ones(n1);
    y[1, 1] := x1;
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := x2;
    y[n1, n2] := 0.5*(x2 + x4);
  elseif exposeState[1] and not exposeState[2] and exposeState[3] and exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := x3*ones(n1);
    y[:, n2] := x4*ones(n1);
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := x3;
    y[n1, n2] := x4;
  elseif not exposeState[1] and exposeState[2] and exposeState[3] and exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := x2*ones(n2);
    y[:, 1] := x3*ones(n1);
    y[:, n2] := x4*ones(n1);
    y[1, 1] := x3;
    y[1, n2] := x4;
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1, n2] := 0.5*(x2 + x4);
  elseif exposeState[1] and exposeState[2] and not exposeState[3] and not exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := x2*ones(n2);
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := x1;
    y[1, n2] := x1;
    y[n1, 1] := x2;
    y[n1, n2] := x2;
  elseif exposeState[1] and not exposeState[2] and not exposeState[3] and exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := x4*ones(n1);
    y[1, 1] := x1;
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1, n2] := x4;
  elseif not exposeState[1] and not exposeState[2] and exposeState[3] and exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := x3*ones(n1);
    y[:, n2] := x4*ones(n1);
    y[1, 1] := x3;
    y[1, n2] := x4;
    y[n1, 1] := x3;
    y[n1, n2] := x4;
  elseif exposeState[1] and not exposeState[2] and not exposeState[3] and not exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := x1;
    y[1, n2] := x1;
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1, n2] := 0.5*(x2 + x4);
  elseif not exposeState[1] and not exposeState[2] and not exposeState[3] and exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := x4*ones(n1);
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := x4;
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1, n2] := x4;
  elseif exposeState[1] and not exposeState[2] and exposeState[3] and not exposeState[4] then
    y[1, :] := x1*ones(n2);
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := x3*ones(n1);
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := x1;
    y[n1, 1] := x3;
    y[n1, n2] := 0.5*(x2 + x4);
  elseif not exposeState[1] and exposeState[2] and not exposeState[3] and exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := x2*ones(n2);
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := x4*ones(n1);
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := x4;
    y[n1, 1] := x2;
    y[n1, n2] := 0.5*(x2 + x4);
  elseif not exposeState[1] and exposeState[2] and exposeState[3] and not exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := x2*ones(n2);
    y[:, 1] := x3*ones(n1);
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := x3;
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1, n2] := x2;
  elseif not exposeState[1] and exposeState[2] and not exposeState[3] and not exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := x2*ones(n2);
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := x2;
    y[n1, n2] := x2;
  elseif not exposeState[1] and not exposeState[2] and exposeState[3] and not exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := x3*ones(n1);
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := x3;
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := x3;
    y[n1, n2] := 0.5*(x2 + x4);
  elseif not exposeState[1] and not exposeState[2] and not exposeState[3] and not exposeState[4] then
    y[1, :] := 0.5*(x1*ones(n2)+linspace(x3,x4,n2));
    y[n1, :] := 0.5*(x2*ones(n2)+linspace(x3,x4,n2));
    y[:, 1] := 0.5*(x3*ones(n1)+linspace(x1,x2,n1));
    y[:, n2] := 0.5*(x4*ones(n1)+linspace(x1,x2,n1));
    y[1, 1] := 0.5*(x1 + x3);
    y[1, n2] := 0.5*(x1 + x4);
    y[n1, 1] := 0.5*(x2 + x3);
    y[n1, n2] := 0.5*(x2 + x4);
  else
    assert(false,"Model structure unknown");
  end if;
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
<p>Matrix with given values on its four edges, for example the start temperatures of a wall with different temperatures on its four sides. A corner gets the mean of its two edges, and an element inside the mean of the straight lines in both directions.</p>
<p>For <code>x1 = 0</code>, <code>x2 = 10</code>, <code>x3 = -5</code>, <code>x4 = 5</code>, <code>n1 = 5</code> and <code>n2 = 3</code>:</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><td>-2.5</td><td>0</td><td>2.5</td></tr>
<tr><td>-5</td><td>1.25</td><td>5</td></tr>
<tr><td>-5</td><td>2.5</td><td>5</td></tr>
<tr><td>-5</td><td>3.75</td><td>5</td></tr>
<tr><td>2.5</td><td>10</td><td>7.5</td></tr>
</table>
<h4>Assumptions and limits</h4>
<ul>
<li>With <code>exposeState = false</code> an edge does not hold its value: its elements are the mean of this value and the straight line between the two edges beside it.</li>
<li>With one row, only <code>x3</code> and <code>x4</code> are used, and with one column only <code>x1</code> and <code>x2</code>. With one element the result is the mean of all four.</li>
</ul>
<p>With the same values and <code>exposeState = {true,false,true,false}</code>:</p>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><td>-2.5</td><td>0</td><td>0</td></tr>
<tr><td>-5</td><td>0.3125</td><td>3.75</td></tr>
<tr><td>-5</td><td>1.25</td><td>5</td></tr>
<tr><td>-5</td><td>2.1875</td><td>6.25</td></tr>
<tr><td>-5</td><td>5</td><td>7.5</td></tr>
</table>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/linspace_2Dedge.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end linspace_2Dedge;
