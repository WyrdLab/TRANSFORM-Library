within TRANSFORM.Math;
function csplineIntegral_der "Time derivative of csplineIntegral"
  extends TRANSFORM.Icons.Function;
  input Real x0 "End of the integral";
  input Real x[:] "Abscissa array";
  input Real y[size(x, 1)] "Ordinate array";
  input Real d[size(x, 1)] "Slopes at the data points, for example from splineDerivatives";
  input Real der_x0 "Time derivative of x0";
  output Real der_result "Time derivative of the integral";
algorithm
  der_result := TRANSFORM.Math.cspline(x0, x, y, d)*der_x0;
  annotation (Inline=true, Documentation(info="<html>
<p>Time derivative of <a href=\"modelica://TRANSFORM.Math.csplineIntegral\">csplineIntegral</a>: the value of the curve at <code>x0</code> times the time derivative of <code>x0</code>. A tool uses it when it differentiates the integral; a model does not call it.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/csplineIntegral_der.html\">Curves and tables through given points</a> (web page).</p>
</html>"));
end csplineIntegral_der;
