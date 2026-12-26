within TRANSFORM.Fluid.FittingsAndResistances;
model NominalLoss "Quadratic pressure loss model set by a nominal operating point"
  extends BaseClasses.PartialResistance(
    x_flow=if from_dp then dp/dp_unit else m_flow/m_flow_unit,
    x_flow_smooth=if from_dp then 1e-3 else 1e-6);
  parameter Boolean from_dp=true "= true to use m_flow = f(dp), false dp = f(m_flow)"
    annotation (Dialog(tab="Advanced"));
  parameter SI.PressureDifference dp_nominal=0.1e5 "Nominal pressure drop";
  parameter SI.MassFlowRate m_flow_nominal=1.0
    "Nominal mass flow rate";
  parameter Real deltax=0.01 "Width of the smoothing around zero flow"
    annotation (Dialog(tab="Advanced"));
  parameter SI.Density d_nominal=Medium.density(Medium.setState_pTX(
      p_nominal,
      T_nominal,
      Medium.X_default)) "Nominal density";
  parameter SI.Pressure p_nominal=1e5 "Nominal inlet pressure";
  parameter SI.Temperature T_nominal=298.15
    "Nominal inlet temperature";
  SI.Density d(start=100.0) "Inlet density";
  SI.Temperature T(start=T_nominal) "Inlet temperature";
protected
  constant SI.PressureDifference dp_unit=1 "Takes the unit off dp";
  constant SI.MassFlowRate m_flow_unit=1 "Takes the unit off m_flow";
equation
  // Only with the default p_nominal and T_nominal: a rated state that is given may be far from the start.
  // Not among the initial equations: there it makes a tool solve the flow for the start, which can fail at zero flow
  assert(noEvent(abs(p_nominal - 1e5) > 1 or abs(T_nominal - 298.15) > 1e-3 or (d < 5*d_nominal and d > d_nominal/5)), "NominalLoss: d_nominal is more than 5 times larger or smaller than the density of the arriving fluid. By default it is the density at 1 bar and 25 degC. Set p_nominal and T_nominal, or d_nominal, to the state in which m_flow_nominal gives dp_nominal.",
    AssertionLevel.warning);
  d = Medium.density(state);
  T = Medium.temperature(state);
  if from_dp then
    port_a.m_flow = m_flow_nominal*TRANSFORM.Math.regRoot_cinterp(dp/dp_nominal*d
      /d_nominal, deltax);
  else
    dp = dp_nominal*d_nominal*port_a.m_flow*abs(port_a.m_flow)/(m_flow_nominal*m_flow_nominal*d);
  end if;
  annotation (defaultComponentName="generic",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-30,-50},{30,-70}},
          textColor={0,0,0},
          textString="Set Nominal")}),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Pressure loss that grows with the square of the flow through a known operating point, such as a measured or rated pressure drop of a component.</p>
<h4>Equations</h4>
<p><code>dp = dp_nominal*(m_flow/m_flow_nominal)^2*d_nominal/d</code> with the sign of <code>m_flow</code> and the density <code>d</code> of the arriving fluid.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>With <code>from_dp = true</code> the drop is larger than the square law below 10 % of the nominal flow (for the default <code>deltax</code>).</li>
</ul>
<h4>Use</h4>
<ul>
<li>Set <code>p_nominal</code> and <code>T_nominal</code> to the state in which the nominal point was measured. They give <code>d_nominal</code>. With their defaults, 1 bar and 25 &deg;C, the flow of steam is many times too small.</li>
<li>If the loss follows from a shape, use the fitting for it, such as <a href=\"modelica://TRANSFORM.Fluid.FittingsAndResistances.Elbow\">Elbow</a> or <a href=\"modelica://TRANSFORM.Fluid.FittingsAndResistances.Orifice\">Orifice</a>.</li>
<li><a href=\"modelica://TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance\">SpecifiedResistance</a> has a loss in proportion to the flow, <a href=\"modelica://TRANSFORM.Fluid.FittingsAndResistances.PressureLoss\">PressureLoss</a> a loss that does not depend on it.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/FittingsAndResistances/NominalLoss.html\">Resistances from given data</a> (web page).</p>
</html>"));
end NominalLoss;
