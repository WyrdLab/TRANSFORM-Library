within TRANSFORM.HeatAndMassTransfer.Interfaces;
connector MolePort "Interface for one-dimensional trace substance transfer"
  parameter Integer nC = 1 "# of substances";
  flow SI.MolarFlowRate n_flow[nC]
    "Molar flow rate of each substance, positive into the component";
  Modelica.Units.SI.Concentration C[nC]
    "Concentration of each substance at the connection point";
  annotation (Documentation(info="<html>
<p>Variables of a port for trace substances, without an icon. In a component use <a href=\"modelica://TRANSFORM.HeatAndMassTransfer.Interfaces.MolePort_Flow\">MolePort_Flow</a> or <a href=\"modelica://TRANSFORM.HeatAndMassTransfer.Interfaces.MolePort_State\">MolePort_State</a>. Connected ports share the concentrations, and the molar flows of each substance add up to zero.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Interfaces/MolePort.html\">Connectors</a> (web page).</p>
</html>"));
end MolePort;
