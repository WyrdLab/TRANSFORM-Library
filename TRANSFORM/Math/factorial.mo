within TRANSFORM.Math;
function factorial "Calculates the factorial of integer n"
  extends TRANSFORM.Icons.Function;
  input Integer n "Integer used to calculate factorial";
  output Real y "Factorial n";
algorithm
  assert(n >= 0, "factorial: n must not be negative");
    y :=1;
  for i in 1:n loop
    y :=y*i;
  end for;
  annotation (Documentation(info="<html>
<p>Factorial <code>n! = 1*2*...*n</code>, 1 for <code>n = 0</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>n</code> must not be negative.</li>
<li>The largest <code>n</code> is 170: beyond it the result is larger than the largest number of a computer.</li>
</ul>
<p><a href=\"modelica://TRANSFORM.Math.gamma_Lanczos\">gamma_Lanczos</a> extends the factorial to numbers that are not whole.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/factorial.html\">Bessel, gamma and other special functions</a> (web page).</p>
</html>"));
end factorial;
