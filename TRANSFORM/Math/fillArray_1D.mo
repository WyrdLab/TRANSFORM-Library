within TRANSFORM.Math;
function fillArray_1D
  "Matrix that repeats a vector in every row"
  extends TRANSFORM.Icons.Function;
  input Real val[:] "Vector to repeat";
  input Integer n "Number of rows";
  output Real y[n,size(val, 1)] "Matrix";
protected
  Integer m=size(val, 1);
algorithm
  for i in 1:m loop
    y[:, i] := fill(val[i], n);
  end for;
  annotation (Documentation(info="<html>
<p>Matrix with <code>n</code> equal rows, each the vector <code>val</code>, for example the same start mass fractions in every volume of a pipe.</p>
<p>For <code>val = {-1,2,3}</code> and <code>n = 2</code> the result is <code>[-1,2,3; -1,2,3]</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/fillArray_1D.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end fillArray_1D;
