within TRANSFORM.Math;
function besselI_der "Time derivative of besselI"
  extends TRANSFORM.Icons.Function;
  input Integer n "Order (n >= 0)";
  input Real x "Argument";
  input Real der_x "Time derivative of x";
  output Real der_y "Time derivative of I_n(x)";
algorithm
  // The mean of the two as one plus half the difference: their sum overflows before the mean does
  der_y := if n == 0 then TRANSFORM.Math.besselI(1, x)*der_x
     else (TRANSFORM.Math.besselI(n + 1, x) + 0.5*(TRANSFORM.Math.besselI(n - 1, x) - TRANSFORM.Math.besselI(n + 1, x)))*der_x;
  annotation (Inline=true, Documentation(info="<html>
<p>Time derivative of <a href=\"modelica://TRANSFORM.Math.besselI\">besselI</a>: I_0' = I_1 and I_n' = (I_(n-1) + I_(n+1))/2 (Abramowitz and Stegun, Handbook of Mathematical Functions, chapter 9, equations 9.6.26 and 9.6.27), times the time derivative of <code>x</code>. A tool uses it when it differentiates the function; a model does not call it.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/besselI_der.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end besselI_der;
