within TRANSFORM.HeatAndMassTransfer.Resistances.Heat;
model Fin "Fin convection resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Heat.BaseClasses.PartialResistance;
  input SI.Efficiency eta "Fin efficiency" annotation(Dialog(group="Inputs"));
  input SI.Area surfaceArea "Heat transfer surface area" annotation(Dialog(group="Inputs"));
  input SI.CoefficientOfHeatTransfer alpha "Convection heat transfer coefficient" annotation(Dialog(group="Inputs"));
equation
  R = 1/max(Modelica.Constants.eps, eta*alpha*surfaceArea);
  annotation (defaultComponentName="fin",
  Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(extent={{
              -40,-100},{40,-30}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/Fin.jpg")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Heat transfer from fins to the fluid around them, as a resistance between the base of the fins and the fluid, <code>R = 1/(eta*alpha*surfaceArea)</code>. If one of the three is 0, practically no heat flows.</p>
<h4>Use</h4>
<ul>
<li>Take the efficiency <code>eta</code> from a model in <code>FinEfficiency</code>. <code>surfaceArea</code> is the area of that model times the number of fins.</li>
<li>The free wall between the fins is not included. Add a <code>Convection</code> beside this component.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Heat/Fin.html\">Fins and their efficiency</a> (web page).</p>
</html>"));
end Fin;
