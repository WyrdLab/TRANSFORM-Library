within TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.Orifices;
function K_thinOrifice
  "Orifice | Thin sharp-edged orifice / perforated plate | Turbulent | referenced to full-pipe velocity"
  // Source: Idelchik, I. E. Handbook of Hydraulic Resistance, translation AEC-tr-6630 (1966), p. 139. The 1994 edition has (1 - a)^0.375 for the root.
  // K is referenced to the velocity head in the full (upstream) pipe cross-section.
  extends TRANSFORM.Icons.Function;
  input Real ar(min=0, max=1) "Free-area ratio = open area / full pipe area";
  output SItf.NonDim K "Resistance coefficient";
protected
  // The floor has a kink at 1e-6, but there K is above 1e12: smoothOrder = 1 stays, so that tools may differentiate K
  Real a=min(max(ar, 1e-6), 1) "Guarded free-area ratio";
algorithm
  assert(ar <= 1 + 1e-6, "The open area is larger than the pipe. For an orifice, diameter_orifice must not be larger than dimension; for a perforated plate, the share of open area must not be above 1");
  K := (1.0 + 0.707*sqrt(1.0 - a) - a)^2/a^2;
  annotation (smoothOrder=1, Documentation(info="<html>
<p>Resistance coefficient for a <b>thin sharp-edged orifice</b> (single bore) or a <b>perforated plate</b> (use the total
open-area ratio) in a straight pipe, per Idelchik:</p>
<blockquote><code>K = [1 + 0.707&middot;&radic;(1 - a) - a]&sup2; / a&sup2;</code></blockquote>
<p>where <code>a</code> is the free-area ratio (open area / full pipe area), and <code>K</code> is referenced to the
velocity head in the <b>full pipe</b> cross-section, i.e. used as <code>dp = K&middot;m_flow&middot;|m_flow|/(2&rho;A_pipe&sup2;)</code>.
The form encodes the vena-contracta contraction followed by sudden expansion; e.g. <code>a=0.5 &rarr; K&asymp;4.0</code>,
<code>a=0.2 &rarr; K&asymp;51</code> (orifices are very lossy at small openings). For a thick (long-bore) orifice an
additional bore-friction term would apply; this function is the thin-plate limit.</p>
<p>The square root is that of the translation of 1966; the third edition (1994, diagram 4-14) has the exponent 0.375 in its place, which gives a somewhat larger loss.</p>
<h4>References</h4>
<p>Idelchik, I. E. <i>Handbook of Hydraulic Resistance: Coefficients of Local Resistance and of Friction</i>. AEC-tr-6630, U.S. Atomic Energy Commission, 1966, p. 139.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/PressureLoss/Functions/Orifices/K_thinOrifice.html\">Orifice and perforated plate</a> (web page).</p>
</html>"));
end K_thinOrifice;
