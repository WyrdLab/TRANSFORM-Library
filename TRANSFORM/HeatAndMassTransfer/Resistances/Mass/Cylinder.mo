within TRANSFORM.HeatAndMassTransfer.Resistances.Mass;
model Cylinder "Radial cylinder diffusion resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Mass.BaseClasses.PartialResistance;
  import Modelica.Math.log;
  import Modelica.Constants.pi;
  input SI.Length L "Cylinder length" annotation(Dialog(group="Inputs"));
  input SI.Length r_in "Inner radius, 0 for a solid cylinder" annotation(Dialog(group="Inputs"));
  input SI.Length r_out "Outer radius" annotation(Dialog(group="Inputs"));
  input SI.DiffusionCoefficient D_ab[nC] "Diffusion coefficient" annotation(Dialog(group="Inputs"));
equation
  assert(r_in >= -1e-6*r_out and r_out >= (1 - 1e-6)*r_in, "r_in must not be negative and r_out not smaller than r_in: the resistance would be wrong or negative");
  // eps^2, not eps: diffusion coefficients in solids go down to about 1e-20 m2/s
  for i in 1:nC loop
    R[i] = if r_in > 0 then log(max(r_out, r_in)/max(r_in, Modelica.Constants.small))/max(Modelica.Constants.eps^2, 2*pi*L*D_ab[i]) else 1/max(Modelica.Constants.eps^2, 4*pi*L*D_ab[i]);
  end for;
  annotation (defaultComponentName="cylinder",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-40,-100},{40,-30}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/Cylinder.jpg")}),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Diffusion resistance of a cylinder in the radial direction.</p>
<ul>
<li>With <code>r_in = 0</code> the cylinder is solid, and <code>R</code> joins its centerline concentration to its surface concentration for a substance generated uniformly inside it.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Mass/Cylinder.html\">Resistances for diffusion and mass transfer</a> (web page).</p>
</html>"));
end Cylinder;
