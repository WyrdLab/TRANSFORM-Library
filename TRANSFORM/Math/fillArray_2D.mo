within TRANSFORM.Math;
function fillArray_2D
  "Array that repeats a vector along two new dimensions"
  extends TRANSFORM.Icons.Function;
  input Real val[:] "Vector to repeat";
  input Integer n1 "Size of dimension 1";
  input Integer n2 "Size of dimension 2";
  output Real y[n1,n2,size(val, 1)] "Array, val along the last dimension";
protected
  Integer m=size(val, 1);
algorithm
  for i in 1:m loop
    y[:, :, i] := fill(
      val[i],
      n1,
      n2);
  end for;
  annotation (Documentation(info="<html>
<p>Array in which the vector <code>val</code> is repeated at every place <code>[i,j]</code>: <code>y[i,j,:] = val</code>, for example the same start mass fractions in every node of a grid of two dimensions. <a href=\"modelica://TRANSFORM.Math.fillArray_1D\">fillArray_1D</a> does it along one dimension.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/fillArray_2D.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end fillArray_2D;
