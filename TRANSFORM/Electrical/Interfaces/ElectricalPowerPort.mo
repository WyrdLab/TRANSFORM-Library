within TRANSFORM.Electrical.Interfaces;
connector ElectricalPowerPort "Electrical power connector"
  flow SI.Power W "Active power, positive into the component";
  SI.Frequency f "Frequency";
  annotation (Documentation(info="<html>
<p>Variables of an electrical port, without an icon. In a component use <a href=\"modelica://TRANSFORM.Electrical.Interfaces.ElectricalPowerPort_Flow\">ElectricalPowerPort_Flow</a> or <a href=\"modelica://TRANSFORM.Electrical.Interfaces.ElectricalPowerPort_State\">ElectricalPowerPort_State</a>; the first one explains the variables and their signs.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Electrical/Interfaces/ElectricalPowerPort.html\">Connectors</a> (web page).</p>
</html>"));
end ElectricalPowerPort;
