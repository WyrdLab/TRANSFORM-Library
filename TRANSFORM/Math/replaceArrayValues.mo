within TRANSFORM.Math;
function replaceArrayValues
  "Replace array values with user specified values at specified index"
  extends TRANSFORM.Icons.Function;
  input Real orig[:] "Original array";
  input Integer index[:] "Indices of values to be replaced";
  input Real value[size(index, 1)] "Replacement values";
  output Real new[size(orig, 1)] "Array with replaced values";
protected
  Integer nR=size(index, 1);
algorithm
  new := orig;
  for i in 1:nR loop
    new[index[i]] := value[i];
  end for;
  annotation (Documentation(info="<html>
<p>Copy of a vector in which some elements have new values: <code>value[i]</code> goes to the place <code>index[i]</code>.</p>
<p>For <code>orig = {1,2,1,2,1,2}</code>, <code>index = {3,1}</code> and <code>value = {-1,-2}</code> the result is <code>{-2,2,-1,2,1,2}</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/replaceArrayValues.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end replaceArrayValues;
