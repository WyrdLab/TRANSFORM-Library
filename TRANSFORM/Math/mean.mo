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
</html>"));
end mean;
