within TRANSFORM.HeatAndMassTransfer.Resistances.Heat;
model Plane "Plane wall conduction resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Heat.BaseClasses.PartialResistance;
  input SI.Length L "Wall thickness parallel to heat flow" annotation(Dialog(group="Inputs"));
  input SI.Area crossArea "Cross-sectional area perpendicular to heat flow" annotation(Dialog(group="Inputs"));
  input SI.ThermalConductivity lambda "Thermal conductivity" annotation(Dialog(group="Inputs"));
equation
  R = L/max(Modelica.Constants.eps, lambda*crossArea);
  annotation (defaultComponentName="plane",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(
            extent={{-40,-100},{40,-30}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/Plane.jpg")}),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Conduction resistance across a plane wall, <code>R = L/(lambda*crossArea)</code>. It stores no heat.</p>
<h4>Use</h4>
<ul>
<li>For a conductivity that depends on the temperature, give <code>lambda</code> as an expression with the mean of the two port temperatures.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Heat/Plane.html\">Conduction and contact resistances</a> (web page).</p>
</html>"));
end Plane;
