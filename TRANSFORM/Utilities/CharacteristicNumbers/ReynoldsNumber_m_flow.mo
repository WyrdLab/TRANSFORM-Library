within TRANSFORM.Utilities.CharacteristicNumbers;
function ReynoldsNumber_m_flow "Reynolds number from mass flow rate and viscosity"
  extends Modelica.Icons.Function;
  input SI.MassFlowRate m_flow "Mass flow rate";
  input SI.DynamicViscosity mu "Dynamic viscosity";
  input SI.Length D
    "Characteristic dimension (e.g., hydraulic diameter)";
  input SI.Area A
    "Cross-sectional area of the flow";
  output SI.ReynoldsNumber Re "Reynolds number";
algorithm
  Re := abs(m_flow).*D./(A.*mu);
  annotation (Documentation(info="<html>
<p>Reynolds number from the mass flow rate: <code>Re = abs(m_flow)*D/(A*mu)</code>. Examples for <code>D</code> are on the page of <a href=\"modelica://TRANSFORM.Utilities.CharacteristicNumbers.ReynoldsNumber\">ReynoldsNumber</a>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Utilities/CharacteristicNumbers/ReynoldsNumber_m_flow.html\">Characteristic numbers and time constants</a> (web page).</p>
</html>"));
end ReynoldsNumber_m_flow;
