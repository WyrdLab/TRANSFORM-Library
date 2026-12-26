within TRANSFORM.Math;
function mean "Mean of the elements of a vector"
  extends TRANSFORM.Icons.Function;
  input Real x[:] "Vector";
  output Real y "Mean";
protected
  Integer n = size(x,1);
algorithm
  y :=sum(x)/n;
  annotation (Documentation(info="<html>
<p>Mean of the elements, <code>sum(x)/size(x,1)</code>. All elements count the same; with areas or masses of different size, weight them yourself.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/mean.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end mean;
