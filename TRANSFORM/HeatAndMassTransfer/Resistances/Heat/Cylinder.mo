within TRANSFORM.HeatAndMassTransfer.Resistances.Heat;
model Cylinder "Radial cylinder conduction resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Heat.BaseClasses.PartialResistance;
  import Modelica.Math.log;
  import Modelica.Constants.pi;
  input SI.Length L "Cylinder length" annotation(Dialog(group="Inputs"));
  input SI.Length r_in "Inner radius, 0 for a solid cylinder" annotation(Dialog(group="Inputs"));
  input SI.Length r_out "Outer radius" annotation(Dialog(group="Inputs"));
  input SI.ThermalConductivity lambda "Thermal conductivity" annotation(Dialog(group="Inputs"));
equation
  assert(r_in >= -1e-6*r_out and r_out >= (1 - 1e-6)*r_in, "r_in must not be negative and r_out not smaller than r_in: the resistance would be wrong or negative");
  R = if r_in > 0 then log(max(r_out, r_in)/max(r_in, Modelica.Constants.small))/max(Modelica.Constants.eps, 2*pi*L*lambda) else 1/max(Modelica.Constants.eps, 4*pi*L*lambda);
  annotation (defaultComponentName="cylinder",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-40,-100},{40,-30}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/Cylinder.jpg")}),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Conduction resistance of a cylinder in the radial direction.</p>
<ul>
<li>With <code>r_in = 0</code> the cylinder is solid, and <code>R</code> joins its centerline temperature to its surface temperature for heat generated uniformly inside it.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Heat/Cylinder.html\">Conduction and contact resistances</a> (web page).</p>
</html>"));
end Cylinder;
