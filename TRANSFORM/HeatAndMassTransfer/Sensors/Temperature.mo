within TRANSFORM.HeatAndMassTransfer.Sensors;
model Temperature "Ideal sensor for temperature"
   extends BaseClasses.PartialAbsoluteSensor;
   extends BaseClasses.PartialRotationIcon_withValueIndicator(final var=T,
       redeclare replaceable function iconUnit =
         SItf.Conversions.Functions.Temperature_K.to_degC
       constrainedby SItf.Conversions.Functions.Temperature_K.BaseClasses.to);
   Modelica.Blocks.Interfaces.RealOutput T(
    final quantity="ThermodynamicTemperature",
    final unit="K",
    displayUnit="degC",
    min=0) "Temperature in port" annotation (Placement(transformation(
           extent={{100,-10},{120,10}}), iconTransformation(extent={{100,-10},{
             120,10}})));
equation
   T = port.T;
  annotation (
    Documentation(info="<html>
<p>Ideal sensor for the temperature at the connected port, in K. It takes no heat and has no delay. <code>iconUnit</code> and <code>precision</code> change only the number on the icon.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Sensors/Temperature.html\">Heat boundaries, joints and sensors</a> (web page).</p>
</html>"),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{
            100,100}})),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}), graphics={
        Line(points={{70,0},{100,0}}, color={0,0,127}),
        Line(points={{0,-70},{0,-100}}, color={191,0,0}),
        Text(
          extent={{150,44},{30,14}},
          textColor={0,0,0},
          textString="T")}));
end Temperature;
