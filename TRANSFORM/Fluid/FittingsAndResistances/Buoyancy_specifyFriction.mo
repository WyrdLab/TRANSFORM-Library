within TRANSFORM.Fluid.FittingsAndResistances;
model Buoyancy_specifyFriction "Buoyancy-driven flow model, user specified friction factor"
  // The density difference drives the flow, not dp
  extends BaseClasses.PartialResistancenew(x_flow=g_n*dheight*d_delta,
    Re_lam "Deprecated: not used by this fitting",
    Re_turb "Deprecated: not used by this fitting");
  outer TRANSFORM.Fluid.SystemTF systemTF "System properties";
  input SI.Length dimension = 1 "Characteristic dimension" annotation(Dialog(group="Inputs"));
  input SI.Length length = 1 "Characteristic length" annotation(Dialog(group="Inputs"));
  input SI.Angle angle = 0 "Angle from the horizontal, positive if port_b is higher (-pi/2 to pi/2)" annotation(Dialog(group="Inputs"));
  input SItf.NonDim f = 0.01 "Friction factor" annotation(Dialog(group="Inputs"));
  input SItf.NonDim K = 0 "Minor loss coefficient" annotation(Dialog(group="Inputs"));
  input SI.Acceleration g_n = systemTF.g_n "Gravitational acceleration" annotation(Dialog(group="Inputs"));
  SI.Length dheight = length*sin(angle) "Height(port_b) - Height(port_a)";
  SI.Density d_delta(min=-Modelica.Constants.inf) = Medium.density(state_b)-Medium.density(state_a) "Density at port_b minus density at port_a";
equation
  // No flow with the lighter fluid on top. regRoot: finite slope where the flow begins
  m_flow = 0.25*Modelica.Constants.pi*dimension^2*sqrt(2*Medium.density(state)/(f*length/dimension+K))*
    Modelica.Fluid.Utilities.regRoot(noEvent(max(g_n*dheight*d_delta, 0)), 1e-3*dp_smooth);
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Rectangle(
          extent={{-80,60},{80,-60}},
          lineColor={28,108,200},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Flow through an inclined passage that is driven only by the density difference between its ends. The pressures at the ports do not drive it. With the denser fluid on top, the fluid at <code>port_a</code> flows to <code>port_b</code>: it rises if <code>port_a</code> is the lower end and sinks if it is the upper one. With the lighter fluid on top nothing flows.</p>
<h4>Equations</h4>
<p><code>(f*length/dimension + K)*v^2/2 = g_n*dheight*(d_b - d_a)/d</code> while the right side is positive, else <code>v = 0</code>, with the velocity <code>v</code> and the density <code>d</code> of the moving fluid.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>In a loop, use one buoyancy model only and give it the losses of the whole loop: each one sets a flow of its own from the full density difference.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/FittingsAndResistances/Buoyancy_specifyFriction.html\">Height and buoyancy without a pipe</a> (web page).</p>
</html>"));
end Buoyancy_specifyFriction;
