within TRANSFORM.Math;
function sigmoid_der "Derivative of sigmoid"
  extends TRANSFORM.Icons.Function;
  input Real x "Value of interest";
  input Real k "Transition region factor";
  input Real der_x "Derivative of x";
  input Real der_k "Derivative of k";
  output Real der_y "Derivative of the result";
protected
  Real y=sigmoid(x, k) "Result of sigmoid";
algorithm
  der_y := y*(1 - y)*(k*der_x + x*der_k);
  annotation (Documentation(info="<html>
<p>Derivative of <a href=\"modelica://TRANSFORM.Math.sigmoid\">sigmoid</a>. It is calculated from the result of <code>sigmoid</code> as <code>y*(1 - y)</code>, so that it is 0 and not undefined far from the step.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/sigmoid_der.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end sigmoid_der;
