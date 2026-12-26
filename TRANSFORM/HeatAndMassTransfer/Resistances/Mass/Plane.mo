within TRANSFORM.HeatAndMassTransfer.Resistances.Mass;
model Plane "Plane wall diffusion resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Mass.BaseClasses.PartialResistance;
  input SI.Length L "Wall thickness parallel to flow"
    annotation (Dialog(group="Inputs"));
  input SI.Area crossArea "Cross-sectional area perpendicular to flow"
    annotation (Dialog(group="Inputs"));
  input SI.DiffusionCoefficient D_ab[nC] "Diffusion coefficient"
    annotation (Dialog(group="Inputs"));
equation
  // eps^2, not eps: diffusion coefficients in solids go down to about 1e-20 m2/s
  for i in 1:nC loop
    R[i] = L/max(Modelica.Constants.eps^2, D_ab[i]*crossArea);
  end for;
  annotation (
    defaultComponentName="plane",
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(extent={{
              -40,-100},{40,-30}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/Plane.jpg")}),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Diffusion resistance across a plane wall, <code>R = L/(D_ab*crossArea)</code> for each substance. The concentrations at both ports are those in the wall; at a surface to a fluid or gas put a <code>SolubilityInterface</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Mass/Plane.html\">Resistances for diffusion and mass transfer</a> (web page).</p>
</html>"));
end Plane;
