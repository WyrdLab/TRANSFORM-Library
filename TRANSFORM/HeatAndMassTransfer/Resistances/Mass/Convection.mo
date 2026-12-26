within TRANSFORM.HeatAndMassTransfer.Resistances.Mass;
model Convection "Convective mass transfer resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Mass.BaseClasses.PartialResistance;
  input SI.Area surfaceArea "Mass transfer surface area"
    annotation (Dialog(group="Inputs"));
  input SItf.CoefficientOfMassTransfer alphaM[nC]
    "Mass transfer coefficient" annotation (Dialog(group="Inputs"));
equation
  // eps^2, not eps: diffusion coefficients in solids go down to about 1e-20 m2/s
  for i in 1:nC loop
    R[i] = 1/max(Modelica.Constants.eps^2, alphaM[i]*surfaceArea);
  end for;
    annotation (defaultComponentName="convection",
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(extent={{
              -40,-100},{40,-30}}, fileName="modelica://TRANSFORM/Resources/Images/Icons/Convection.jpg")}),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Convective mass transfer resistance between a surface and a fluid, for a user specified mass transfer coefficient. <code>ConvectionMedia</code> instead computes the coefficients with a mass transfer model chosen from a list and the fluid's properties.</p>
<h4>Equations</h4>
<p>For each substance <code>i</code>, with the molar flow rate from <code>port_a</code> to <code>port_b</code>:</p>
<pre>
R[i] = 1/(alphaM[i]*surfaceArea)
n_flow[i] = (port_a.C[i] - port_b.C[i])/R[i]
</pre>
<h4>Assumptions and limits</h4>
<ul>
<li>The substances do not affect each other.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Mass/Convection.html\">Resistances for diffusion and mass transfer</a> (web page).</p>
</html>"));
end Convection;
