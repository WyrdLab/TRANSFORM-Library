within TRANSFORM.Fluid.FittingsAndResistances;
model ElevationChange "Elevation pressure change (i.e., port_a.p - port_b.p = dp = dheight*d*g_n)"
  extends BaseClasses.PartialResistance(final x_flow_smooth=m_flow_smooth);
  outer TRANSFORM.Fluid.SystemTF systemTF "System properties";
  input SI.Length dheight=0 "Height change (port_b - port_a)"
    annotation (Dialog(group="Inputs"));
  input SI.Acceleration g_n=systemTF.g_n "Gravitational acceleration"
    annotation (Dialog(group="Inputs"));
  input SI.Density d = Medium.density(state) "Density" annotation (Dialog(group="Inputs"));
  parameter SI.MassFlowRate m_flow_smooth(min=Modelica.Constants.small)=1e-3
    "Mass flow rate below which the densities of the two arriving fluids are blended"
    annotation (Dialog(tab="Advanced"));
equation
  dp = dheight*d*g_n;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                                                    Text(
          extent={{-30,-50},{30,-70}},
          textColor={0,0,0},
          textString="dheight")}),                               Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Static pressure change between two heights, for a connection without a pipe. It has no resistance, so another component must determine the flow. By default the density is that of the arriving fluid, so <code>dp</code> changes when the flow reverses between fluids of different density.</p>
<p>Below the flow <code>m_flow_smooth</code> the density goes over from one arriving fluid to the other. The default of 1e-3 kg/s suits pipes of some centimeters; as a guide, set 0.5 % of the nominal flow. In narrow pipes a too large value gives a mixed density in normal flow; in wide pipes a too small one can stop the run where the flow reverses with the lighter fluid on top.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/FittingsAndResistances/ElevationChange.html\">Height and buoyancy without a pipe</a> (web page).</p>
</html>"));
end ElevationChange;
