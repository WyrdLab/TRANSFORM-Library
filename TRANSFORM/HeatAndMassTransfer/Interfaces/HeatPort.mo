within TRANSFORM.HeatAndMassTransfer.Interfaces;
connector HeatPort
  "Interface for one-dimensional heat transfer"
  flow Modelica.Units.SI.HeatFlowRate Q_flow
    "Heat flow rate, positive into the component";
  Modelica.Units.SI.Temperature T "Temperature at the connection point";
  annotation (Documentation(info="<html>
<p>Variables of a heat port, without an icon. In a component use <a href=\"modelica://TRANSFORM.HeatAndMassTransfer.Interfaces.HeatPort_Flow\">HeatPort_Flow</a> or <a href=\"modelica://TRANSFORM.HeatAndMassTransfer.Interfaces.HeatPort_State\">HeatPort_State</a>. Connected ports share the temperature, and their heat flows add up to zero.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Interfaces/HeatPort.html\">Connectors</a> (web page).</p>
</html>"));
end HeatPort;
