within TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Functions;
function flowPastEnds
  "Flow of a pump curve past its ends: a straight line, then no more than the resistance of the pump lets through"
  extends TRANSFORM.Icons.Function;
  input SI.VolumeFlowRate V_flow_line "Flow of the curve with straight lines past its ends, at the speed of the pump";
  input SI.Length head "Pump head";
  input SI.Length heads[2] "Heads at the ends of the curve at the speed of the pump, the lower one first";
  input SI.VolumeFlowRate V_flows[2] "Flows at heads";
  input Real k_res(unit="s2/m5") "Flow resistance of the pump, head/V_flow^2";
  input SItf.NonDim r_N "Relative speed N/N_nominal";
  input SItf.NonDim r_N_small=0.05 "Relative speed below which the line gets no steeper";
  output SI.VolumeFlowRate V_flow "Volume flow rate";
protected
  SI.Length dh "Head past the end, positive";
  SI.VolumeFlowRate dV "Flow past the end, positive";
  SI.VolumeFlowRate dV_line "dV of the straight line";
  Real g(unit="s/m2") "Slope of the line, head per flow";
  SI.VolumeFlowRate a "Flow past the end where the resistance starts";
  SItf.NonDim r=if abs(r_N) >= r_N_small then 1 else 2*abs(r_N)*r_N_small/(r_N^2 + r_N_small^2)
    "Factor on the slope of the line, which grows with 1/r_N";
algorithm
  if head > heads[2] or head < heads[1] then
    dh := if head > heads[2] then head - heads[2] else heads[1] - head;
    dV_line := r*abs(V_flow_line - (if head > heads[2] then V_flows[2] else V_flows[1]));
    dV := dV_line;
    // From the flow a on, the head k_res*(dV - a)^2 of the resistance adds to the line dh = g*dV, with the same slope
    // at a. Above the last head it starts no earlier than at zero flow: it is the resistance to reverse flow
    if 2*k_res*dV_line^2 > dh then
      g := dh/dV_line;
      a := if head > heads[2] then max(g/(2*k_res), V_flows[2]) else g/(2*k_res);
      if dV_line > a then
        // Two variables: OpenModelica 1.27 differentiates y := f(y) with the new y
        dV := a + 2*g*(dV_line - a)/(g + sqrt(g^2 + 4*k_res*g*(dV_line - a)));
      end if;
    end if;
    V_flow := if head > heads[2] then V_flows[2] - dV else V_flows[1] + dV;
  else
    V_flow := V_flow_line;
  end if;
  annotation (smoothOrder=1, Documentation(info="<html>
<p>Volume flow rate of a pump at a head outside its curve: above the head of the last point, where the flow reverses, or below that of the first.</p>
<h4>Equations</h4>
<pre>dh = dV/s + k_res*max(0, dV - a)^2,    a = 1/(2*k_res*s)</pre>
<p>Here <code>dh</code> is the head past the end of the curve, <code>dV</code> the flow past it and <code>s</code> the slope of the straight line. The function solves this for <code>dV</code> and returns the whole flow, not a correction. Far from the curve the head is <code>k_res*dV^2</code>, that of a flow resistance, whatever the speed. Above the head of a last point that lies above zero flow, <code>a</code> is at least the flow of that point: the straight line goes on at least to zero flow. <code>headPastEnds</code> is the same law for a curve that gives the head.</p>
<p>By the affinity laws <code>s</code> grows with one over the speed. Below <code>r_N_small</code> it is held near its value there, so that the flow of a stopped pump also changes smoothly at zero head.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/PumpCharacteristics/Functions/flowPastEnds.html\">Pump characteristics, head from flow</a> (web page).</p>
</html>"));
end flowPastEnds;
