within TRANSFORM.Fluid.FittingsAndResistances;
model MiterBend
  "Single-joint mitered (sharp) pipe bend (minor loss)"
  extends TRANSFORM.Fluid.FittingsAndResistances.BaseClasses.PartialResistancenew(
    Re_lam "Deprecated: not used by this fitting",
    Re_turb "Deprecated: not used by this fitting");
  input SI.Length dimension=0.05 "Pipe inner diameter"
    annotation (Dialog(group="Inputs"));
  parameter SI.Angle angle(displayUnit="deg") = Modelica.Constants.pi/2
    "Bend deflection (turning) angle";
  SItf.NonDim K "Minor loss coefficient";
  SI.Velocity v "Velocity in the pipe";
  SI.Area crossArea=0.25*Modelica.Constants.pi*dimension^2
    "Pipe cross-sectional area";
protected
  SItf.NonDim K_signed "Signed minor loss coefficient";
equation
  K = ClosureRelations.PressureLoss.Functions.Bends.K_miterBend(angle);
  K_signed = noEvent(if m_flow >= 0 then K else -K);
  dp = K_signed*m_flow^2/(2*Medium.density(state)*crossArea^2);
  v = abs(m_flow)/(Medium.density(state)*crossArea);
  annotation (
    defaultComponentName="miter",
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={Polygon(
          points={{-80,-12},{-16,-12},{14,40},{40,40},{-2,-32},{-2,-12},{-80,-12}},
          lineColor={0,0,0},
          fillColor={28,108,200},
          fillPattern=FillPattern.Solid)}),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Loss of a round pipe that turns at one sharp joint. At 90&deg; and a Reynolds number of 100 000 it is about five times the loss of a smooth-walled bend with a radius of 1.5 diameters, at 5000 three times, <a href=\"modelica://TRANSFORM.Fluid.FittingsAndResistances.Elbow\">Elbow</a>.</p>
<h4>Equations</h4>
<p><code>dp = K*m_flow*abs(m_flow)/(2*rho*A^2)</code>, with the flow area <code>A</code> of the pipe and <code>K = 0.42*sin(angle/2) + 2.56*sin(angle/2)^3</code> [Rennels2012], valid to about 150&deg;. The sign of <code>angle</code> does not matter.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>For turbulent flow: <code>K</code> does not depend on the Reynolds number.</li>
<li>The joint has no length: count the neighboring pipes up to the joint.</li>
</ul>
<h4>References</h4>
<p>[Rennels2012] Rennels, D. C. and Hudson, H. M. <i>Pipe Flow: A Practical and Comprehensive Guide</i>. Wiley, 2012.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/FittingsAndResistances/MiterBend.html\">Pipe bends</a> (web page).</p>
</html>"));
end MiterBend;
