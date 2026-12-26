within TRANSFORM.Fluid.FittingsAndResistances;
model ElevationChange "Elevation pressure change (i.e., port_a.p - port_b.p = dp = dheight*d*g_n)"
  extends BaseClasses.PartialResistance;
  outer TRANSFORM.Fluid.SystemTF systemTF "System properties";
  input SI.Length dheight=0 "Height change (port_b - port_a)"
    annotation (Dialog(group="Inputs"));
  input SI.Acceleration g_n=systemTF.g_n "Gravitational acceleration"
    annotation (Dialog(group="Inputs"));
  input SI.Density d = Medium.density(state) "Density" annotation (Dialog(group="Inputs"));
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
</html>"));
end ElevationChange;
