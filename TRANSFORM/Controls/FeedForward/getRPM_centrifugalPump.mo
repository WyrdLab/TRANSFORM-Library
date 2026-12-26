within TRANSFORM.Controls.FeedForward;
model getRPM_centrifugalPump
  "Pump speed in rpm for a wanted flow and pressure rise"
 extends Modelica.Blocks.Interfaces.SO(y(start=1100));
 import solveLSQ = Modelica.Math.Matrices.leastSquares;
  parameter Modelica.Units.SI.VolumeFlowRate q_nom[:]={0.0,0.001,0.0015}
    "Volume flow rates of the head curve of one pump, at least three"
    annotation (Dialog(group="Nominal pump characteristic"));
  parameter Modelica.Units.SI.Height head_nom[size(q_nom, 1)]={60,30,0}
    "Head at each flow of q_nom"
    annotation (Dialog(group="Nominal pump characteristic"));
  parameter Modelica.Units.NonSI.AngularVelocity_rpm omega_RPM_nom=1500
    "Rotational speed of the head curve"
    annotation (Dialog(group="Nominal operating point"));
  parameter Modelica.Units.SI.MassFlowRate m_flow_nom=1
    "Deprecated: not used, removed in 2.0.0"
    annotation (Dialog(tab="Initialization"));
  parameter SI.Density d_nom=1000 "Nominal density"
    annotation (Dialog(group="Nominal operating point"));
  input Modelica.Units.SI.MassFlowRate m_flow_ref "Wanted mass flow rate of one pump"
    annotation (Dialog(group="Inputs"));
  input Modelica.Units.SI.Density d_inlet=d_nom "Density at the pump inlet"
    annotation (Dialog(group="Inputs"));
 input Real dp "Pressure rise of the pump [Pa]" annotation(Dialog(group="Inputs"));
 parameter Boolean explicitCalculation=true "= true to solve for y directly, false to let the tool solve an equation with the same solution";
  constant Modelica.Units.SI.Acceleration g=Modelica.Constants.g_n "Gravitational acceleration";
 Real a,b,c; // a*n^2+b*b+c=0
 Real ABC[3] "Coefficients of the parabola of g*head over flow";
 Real disc "Discriminant of the equation for the speed; negative if no speed gives this flow and pressure rise";
equation
  assert(max({min(q_nom[i] - min(q_nom), max(q_nom) - q_nom[i]) for i in 1:size(q_nom, 1)}) > 1e-6*(max(q_nom) - min(q_nom)),
    "getRPM_centrifugalPump: q_nom has fewer than three different flows, so the parabola through the head curve and the speed are not unique. Give at least three points.",
    level=AssertionLevel.warning);
  assert(abs(ABC[3]) > 1e-9*g*max(abs(head_nom)), "getRPM_centrifugalPump: the parabola fitted to q_nom and head_nom has no head at zero flow, so the speed cannot be found from it. Check the head curve.");
  assert(ABC[3] >= 0, "getRPM_centrifugalPump: the parabola fitted to q_nom and head_nom has the negative head " + String(ABC[3]/g) + " m at zero flow. Check the head curve.",
    level=AssertionLevel.warning);
  assert(disc >= 0, "getRPM_centrifugalPump: no speed gives the pressure rise dp = " + String(dp) + " Pa at the flow m_flow_ref = " + String(m_flow_ref) + " kg/s.");
  // Calculation of pump characteristics
   ABC=solveLSQ([{q_nom[i]^2 for i in 1:size(q_nom, 1)}, q_nom, ones(
      size(q_nom, 1), 1)], g*head_nom);
  c=m_flow_ref^2/d_inlet*ABC[1]-dp;
  b=m_flow_ref/omega_RPM_nom*ABC[2];
  a=d_inlet/omega_RPM_nom^2*ABC[3];
  disc=b^2-4*a*c;
  if explicitCalculation then
    // Choose largest root
    // max: the assert above gives its message, not the square root
    y=(-b+sqrt(max(disc, 0)))/(2*a);
  else
    // The same root. The equation of the pressure rise itself has two, and from rest a tool can take the negative one
    2*a*y + b = sqrt(max(disc, 0));
  end if;
  annotation (defaultComponentName="getRPM",
          Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                          Text(
          extent={{-58,58},{56,-58}},
          textColor={0,0,0},
          textString="output
=
f(inputs)"),
        Text(
          extent={{-102,-116},{104,-128}},
          textColor={0,0,0},
          textString="%name")}),                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Rotational speed in rpm at which a centrifugal pump gives the flow <code>m_flow_ref</code> against the pressure rise <code>dp</code>, for use as a feed forward signal. The head curve is a parabola fitted to <code>q_nom</code> and <code>head_nom</code>, moved to other speeds with the similarity laws:</p>
<pre>dp/d = A*(m_flow_ref/d)^2 + B*(m_flow_ref/d)*(y/omega_RPM_nom) + C*(y/omega_RPM_nom)^2</pre>
<p>The head curve needs at least three different flows. If no speed gives the pressure rise, for example a negative one without flow, the run stops.</p>
<p>For pumps in parallel, <code>m_flow_ref</code> is the flow of one pump. Give the <code>dp</code> that belongs to the wanted flow, not the present one of the pump.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Controls/FeedForward/getRPM_centrifugalPump.html\">Pump speed and valve opening for a wanted flow</a> (web page).</p>
</html>"));
end getRPM_centrifugalPump;
