within TRANSFORM.Media.ClosureModels.MassDiffusionCoefficient.Models;
model GenericCoefficient "Mass diffusion | User defined"
extends PartialMassDiffusionCoefficient;
  input SI.DiffusionCoefficient D_ab0=Modelica.Constants.eps "Diffusion coefficient, the default is close to 0"
    annotation (Dialog(group="Inputs"));
  input SI.DiffusionCoefficient D_abs0[nC]=fill(D_ab0,nC) "Diffusion coefficient of each substance"
    annotation (Dialog(group="Inputs"));
equation
  D_abs = D_abs0;
  annotation (defaultComponentName = "massDiffusionCoeff",
Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Diffusion coefficients given by the user, in m2/s: <code>D_ab0</code> for all substances, or <code>D_abs0</code> for each. Both are inputs and may change in time, for example with <code>T</code>.</p>
<p>The default is <code>Modelica.Constants.eps</code>, 2.2e-16 m2/s: a substance needs about 40 years to cross 0.5 mm, but only about an hour to cross 1 micrometer. Set a value.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/ClosureModels/MassDiffusionCoefficient/Models/GenericCoefficient.html\">Solubility and diffusion of gases in liquids and metals</a> (web page).</p>
</html>"));
end GenericCoefficient;
