within TRANSFORM.Math;
function csplineIntegral "Integral of cspline from the first point to a value"
  extends TRANSFORM.Icons.Function;
  input Real x0 "End of the integral";
  input Real x[:] "Abscissa array";
  input Real y[size(x, 1)] "Ordinate array";
  input Real d[size(x, 1)] "Slopes at the data points, for example from splineDerivatives";
  output Real result "Integral of cspline from x[1] to x0";
protected
  Integer i=1 "Interval that holds x0";
  Real h "Length of an interval";
  Real s "Place of x0 in its interval, 0 to 1";
algorithm
  result := 0;
  for j in 1:size(x, 1) - 1 loop
    if x0 > x[j + 1] then
      h := x[j + 1] - x[j];
      result := result + h*(y[j] + y[j + 1])/2 + h^2*(d[j] - d[j + 1])/12;
      i := j + 1;
    end if;
  end for;
  if x0 <= x[1] or i == size(x, 1) then
    result := result + (x0 - x[i])*(y[i] + d[i]*(x0 - x[i])/2);
  else
    h := x[i + 1] - x[i];
    s := (x0 - x[i])/h;
    result := result + h*(y[i]*(s - s^3 + s^4/2) + y[i + 1]*(s^3 - s^4/2) + h*d[i]*(s^2/2 - 2*s^3/3 + s^4/4) + h*d[i + 1]*
      (s^4/4 - s^3/3));
  end if;
  annotation (derivative(zeroDerivative=x, zeroDerivative=y, zeroDerivative=d)=csplineIntegral_der, Documentation(info="<html>
<p>Integral of the curve of <a href=\"modelica://TRANSFORM.Math.cspline\">cspline</a> from the first point <code>x[1]</code> to <code>x0</code>: the exact integral of its cubics, and of its straight lines outside the points. It is negative for <code>x0</code> below the first point if the curve is positive there. The integral between two values is the difference of two calls.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>At least two points, with <code>x</code> strictly increasing. This is not checked.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/csplineIntegral.html\">Curves and tables through given points</a> (web page).</p>
</html>"));
end csplineIntegral;
