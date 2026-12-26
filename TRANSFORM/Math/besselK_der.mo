within TRANSFORM.Math;
function besselK_der "Time derivative of besselK"
  extends TRANSFORM.Icons.Function;
  input Integer n "Order (n >= 0)";
  input Real x "Argument (x > 0)";
  input Real der_x "Time derivative of x";
  output Real der_y "Time derivative of K_n(x)";
algorithm
  der_y := if n == 0 then -TRANSFORM.Math.besselK(1, x)*der_x
     else -(TRANSFORM.Math.besselK(n - 1, x) + n/x*TRANSFORM.Math.besselK(n, x))*der_x;
  annotation (Inline=true, Documentation(info="<html>
<p>Time derivative of <a href=\"modelica://TRANSFORM.Math.besselK\">besselK</a>: K_0' = -K_1 and K_n' = -K_(n-1) - n/x K_n (Abramowitz and Stegun, Handbook of Mathematical Functions, chapter 9, equations 9.6.26 and 9.6.27), times the time derivative of <code>x</code>. A tool uses it when it differentiates the function; a model does not call it.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/besselK_der.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end besselK_der;
