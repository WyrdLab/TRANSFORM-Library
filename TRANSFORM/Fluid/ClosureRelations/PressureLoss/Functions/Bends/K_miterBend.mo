within TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.Bends;
function K_miterBend
  "Pipe Bend | Single-joint mitered (sharp) bend | Rennels"
  // Source: Rennels, D. C. & Hudson, H. M. Pipe Flow: A Practical and Comprehensive Guide. (Wiley, 2012).
  // Cross-check: Bell, C. "fluids" library, fluids.fittings.bend_miter(method="Rennels").
  // K is referenced to the pipe velocity head. Valid for deflection angles up to ~150 deg.
  extends TRANSFORM.Icons.Function;
  input SI.Angle angle "Bend deflection (turning) angle";
  output SItf.NonDim K "Resistance coefficient";
protected
  Real s=sin(0.5*abs(angle)) "sin(angle/2)";
algorithm
  K := 0.42*s + 2.56*s^3;
  annotation (smoothOrder=0, Documentation(info="<html>
<p>Resistance coefficient for a single-joint <b>mitered (sharp) pipe bend</b> per Rennels &amp; Hudson (2012):</p>
<blockquote><code>K = 0.42 sin(&alpha;/2) + 2.56 sin&sup3;(&alpha;/2)</code></blockquote>
<p>referenced to the pipe velocity head. At 90&deg; and a Reynolds number of 100 000 it is about five times the loss of a smooth-walled bend with a radius of 1.5 diameters, at 5000 three times (<a href=\"modelica://TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.Bends.K_smoothBend\">K_smoothBend</a>).</p>
<h4>Assumptions and limits</h4>
<ul>
<li>For turbulent flow and angles up to about 150&deg;.</li>
<li>The sign of <code>angle</code> does not matter.</li>
<li>One joint. A turn made of two or three joints has a lower loss than one joint of the full angle.</li>
</ul>
<h4>References</h4>
<p>Rennels, D. C. &amp; Hudson, H. M. <i>Pipe Flow: A Practical and Comprehensive Guide</i>. John Wiley &amp; Sons (2012).</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/PressureLoss/Functions/Bends/K_miterBend.html\">Pipe bends</a> (web page).</p>
</html>"));
end K_miterBend;
