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
<p>Derivative of <a href=\"modelica://TRANSFORM.Math.sigmoid\">sigmoid</a>. It has no exponential that overflows far from the step.</p>
</html>"));
end sigmoid_der;
