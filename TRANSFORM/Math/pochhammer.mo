within TRANSFORM.Math;
function pochhammer "Rising factorial q*(q + 1)*...*(q + n - 1)"
  //https://en.wikipedia.org/wiki/Hypergeometric_function
  input Real q "First factor";
  input Integer n "# of factors";
  output Real y "Rising factorial";
protected
  Real y_last "Product before the current factor";
algorithm
  assert(n >= 0, "pochhammer: the number of factors n must not be negative");

  if n == 0 then
    y :=1;
  else
    y :=1;
    for i in 1:n loop
      // y_last: OpenModelica 1.27 differentiates y := y*f(q) with the new value of y in place of the old one
      y_last :=y;
      y :=y_last*(q + i - 1);
    end for;
  end if;

  annotation (smoothOrder=2, Documentation(info="<html>
<p>Rising factorial <code>q*(q + 1)*...*(q + n - 1)</code>, also called Pochhammer symbol. It is 1 for <code>n = 0</code>, and for <code>q = 1</code> the factorial of <code>n</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>n</code> must not be negative.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/pochhammer.html\">Bessel, gamma and other special functions</a> (web page).</p>
</html>"));
end pochhammer;
