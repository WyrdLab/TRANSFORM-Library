within TRANSFORM.HeatAndMassTransfer.Resistances.Heat;
model Contact "Thermal contact resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Heat.BaseClasses.PartialResistance;
  input SI.Area surfaceArea "Heat transfer surface area" annotation(Dialog(group="Inputs"));
  input SI.ThermalInsulance Rc_pp "Contact resistance per unit area" annotation(Dialog(group="Inputs"));
equation
  R = Rc_pp/max(Modelica.Constants.eps, surfaceArea);
  annotation (defaultComponentName="contact",
  Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(extent={{
              -40,-100},{40,-30}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/Contact.jpg")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Thermal contact resistance at the interface between two solids that touch, <code>R = Rc_pp/surfaceArea</code>. <code>Rc_pp</code> is the resistance of 1 m2 in m2.K/W.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Heat/Contact.html\">Conduction and contact resistances</a> (web page).</p>
</html>"));
end Contact;
