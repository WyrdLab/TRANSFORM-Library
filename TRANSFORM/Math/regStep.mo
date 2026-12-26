within TRANSFORM.Math;
function regStep
  "Smooth step from one value to another with a cubic"
  extends TRANSFORM.Icons.Function;
  input Real pos "Ordinate value for x > 0";
  input Real neg "Ordinate value for x < 0";
  input Real x "Abscissa value";
  input Real deltax(min=0) = 1e-5
    "Approximation of step for -deltax <= x <= deltax; deltax >= 0 required";
  output Real y "Ordinate value to approximate y = if x > 0 then y1 else y2";
algorithm
  y :=smooth(1, if x > deltax then pos else if x < -deltax then neg else if
    deltax > 0 then (x/deltax)*((x/deltax)^2 - 3)*(neg - pos)/4 + (pos + neg)/2
     else (pos + neg)/2);
  annotation (smoothOrder=1,Inline=true, Documentation(info="<html>
<p>Smooth change from <code>neg</code> to <code>pos</code> while <code>x</code> goes from <code>-deltax</code> to <code>deltax</code>, by a cubic. Outside, the result is <code>neg</code> or <code>pos</code>. Both may depend on <code>x</code>, so two laws can be joined.</p>
<h4>Equations</h4>
<pre>y = (pos + neg)/2 + (pos - neg)*(3*s - s^3)/4,   s = x/deltax,   for abs(x) &lt;= deltax</pre>
<h4>Assumptions and limits</h4>
<ul>
<li><code>deltax</code> is half the width of the change. The default is small: set it for the size of <code>x</code>. With <code>deltax = 0</code> the result jumps.</li>
<li>The slope is continuous, the curvature is not.</li>
</ul>
<p>Adapted from <code>Modelica.Fluid.Utilities.regStep</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/regStep.html\">Smooth transitions, limits and powers</a> (web page).</p>
</html>"));
end regStep;
