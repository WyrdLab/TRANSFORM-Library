within TRANSFORM.Math;
function linspace_1D
  "Evenly spaced values, or their mean if there is only one"
  extends TRANSFORM.Icons.Function;
  input Real x1 "Corner value x[1]";
  input Real x2 "Corner value x[end]";
  input Integer n "Array size";
  output Real y[n] "Array";
algorithm
  // One expression and Inline: so Dymola sees that a wall and a fluid which must be equal also start equal
  y := {if n == 1 then 0.5*(x1 + x2) else x1 + (x2 - x1)*(i - 1)/max(n - 1, 1) for i in 1:n};
  annotation (Inline=true, Documentation(info="<html>
<p>Evenly spaced values from <code>x1</code> to <code>x2</code>, both included. Unlike <code>linspace</code> of the Modelica language it accepts <code>n = 1</code> and then returns the mean, for example for the start temperature of a pipe with one volume.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/linspace_1D.html\">Functions for arrays and test sequences</a> (web page).</p>
</html>"));
end linspace_1D;
