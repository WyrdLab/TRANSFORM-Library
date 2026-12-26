within TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Functions;
function headPastEnds
  "Head that the resistance of the pump adds to the straight lines past the ends of a pump curve"
  extends TRANSFORM.Icons.Function;
  input SI.VolumeFlowRate V_flow "Volume flow rate";
  input SI.VolumeFlowRate V_flows[2] "Flows at the ends of the curve at the speed of the pump, the lower one first";
  input Real slopes[2](each unit="s/m2") "Fall of the head per flow at V_flows, not negative";
  input Real k_res(unit="s2/m5") "Flow resistance of the pump, head/V_flow^2";
  output SI.Length dhead "Head to add: positive below V_flows[1], negative above V_flows[2]";
algorithm
  // The square starts with slope 0 at the flow slope/(2*k_res) past the end, so the head stays smooth. Below the
  // first point it starts no earlier than at zero flow: it is the resistance to reverse flow
  dhead := k_res*(max(0, min(0, V_flows[1] - slopes[1]/(2*k_res)) - V_flow)^2
     - max(0, V_flow - V_flows[2] - slopes[2]/(2*k_res))^2);
  annotation (smoothOrder=1, Documentation(info="<html>
<p>Head of a pump at a flow outside its curve, on top of the straight line that continues the curve: below the flow of the first point, where the flow reverses, or above that of the last.</p>
<h4>Equations</h4>
<pre>dh = slope*dV + k_res*max(0, dV - a)^2,    a = slope/(2*k_res)</pre>
<p>Here <code>dV</code> is the flow past the end of the curve and <code>dh</code> the head past it. Below a first point above zero flow, <code>a</code> is at least the flow of that point: the straight line goes on at least to zero flow. The function gives the second term only, with its sign. Add it to the head of the straight line. Far from the curve the head is <code>k_res*dV^2</code>, that of a flow resistance, whatever the speed. <code>flowPastEnds</code> is the same law for a curve that gives the flow.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/PumpCharacteristics/Functions/headPastEnds.html\">Pump characteristics, head from flow</a> (web page).</p>
</html>"));
end headPastEnds;
