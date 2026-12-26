within TRANSFORM.Math;
function smoothMax_quadratic "Smooth maximum of two values with a quadratic term"
  extends TRANSFORM.Icons.Function;
  import Modelica.Math;
  input Real x1 "First argument of smooth operator";
  input Real x2 "Second argument of smooth operator";
  input Real dx
  "Approximate difference between x1 and x2, below which regularization starts";
  output Real y "Result of smooth operator";
protected
  Real k = dx;
  Real h;
algorithm
  // One branch for max() and abs(), so that the derivative is right at x1 = x2 too
  if x1 >= x2 then
    h :=max(k - (x1 - x2), 0);
    y :=x1 + h^2/(4*k);
  else
    h :=max(k - (x2 - x1), 0);
    y :=x2 + h^2/(4*k);
  end if;
   annotation (smoothOrder=1, Documentation(info="<html>
<p>Smooth maximum of two values with a polynomial in the band <code>abs(x1 - x2) &lt; dx</code>, and the exact maximum outside it:</p>
<pre>y = max(x1, x2) + h^2/(4*dx),  h = max(dx - abs(x1 - x2), 0)</pre>
<h4>Assumptions and limits</h4>
<ul>
<li>In the band the result is above both values, by at most <code>dx/4</code> where they are equal.</li>
<li>The first derivative is continuous, the second is not.</li>
<li><code>dx</code> must be greater than zero.</li>
</ul>
<h4>References</h4>
<p>[Quilez] Quilez, I. <i>Smooth minimum</i>, http://iquilezles.org/www/articles/smin/smin.htm.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/smoothMax_quadratic.html\">Smooth transitions, limits and powers</a> (web page).</p>
</html>"));
end smoothMax_quadratic;
