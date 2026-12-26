within TRANSFORM.Math;
function diff "Differences between neighboring elements of a vector"
  extends TRANSFORM.Icons.Function;
  input Real u[:] "Vector";
  output Real y[size(u, 1) - 1] "Differences u[i+1] - u[i]";
algorithm
  for i in 1:size(u, 1) - 1 loop
    y[i] := u[i + 1] - u[i];
  end for;
  annotation (Documentation(info="<html>
<p>Differences between neighboring elements: <code>y[i] = u[i+1] - u[i]</code>. The result has one element less than <code>u</code>.</p>
<p>For <code>u = {1,2,5,10,20}</code> the result is <code>{1,3,5,10}</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/diff.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end diff;
