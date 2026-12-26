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
  Real g(unit="s/m2") "Slope of the line, head per flow";
  SI.VolumeFlowRate a "Flow past the end where the resistance starts";
  SItf.NonDim r=if abs(r_N) >= r_N_small then 1 else 2*abs(r_N)*r_N_small/(r_N^2 + r_N_small^2)
    "Factor on the slope of the line, which grows with 1/r_N";
algorithm
  if head > heads[2] or head < heads[1] then
    dh := if head > heads[2] then head - heads[2] else heads[1] - head;
    dV := r*abs(V_flow_line - (if head > heads[2] then V_flows[2] else V_flows[1]));
    // From the flow a on, the head k_res*(dV - a)^2 of the resistance adds to the line dh = g*dV, with the same slope
    // at a. Above the last head it starts no earlier than at zero flow: it is the resistance to reverse flow
    if 2*k_res*dV^2 > dh then
      g := dh/dV;
      a := if head > heads[2] then max(g/(2*k_res), V_flows[2]) else g/(2*k_res);
      if dV > a then
        dV := a + 2*g*(dV - a)/(g + sqrt(g^2 + 4*k_res*g*(dV - a)));
      end if;
    end if;
    V_flow := if head > heads[2] then V_flows[2] - dV else V_flows[1] + dV;
  else
    V_flow := V_flow_line;
  end if;
  annotation (smoothOrder=1, Documentation(info="<html>
<p>Volume flow rate of a pump at a head outside its curve: above the head of the last point, where the flow reverses, or below that of the first.</p>
<h4>Equations</h4>
<pre>dV = s*dh                                      while 2*k_res*s^2*dh &lt; 1
dV = sqrt(dh/k_res - 1/(2*k_res*s)^2)          beyond</pre>
<p>Here <code>dh</code> is the head past the end of the curve, <code>dV</code> the flow past it and <code>s</code> the slope of the straight line. The two parts meet with the same value and slope. Far from the curve the head is <code>k_res*dV^2</code>, that of a flow resistance, whatever the speed. Above the head of a last point that lies above zero flow, the straight line goes on at least to zero flow. <code>headPastEnds</code> is the same law for a curve that gives the head.</p>
<p>By the affinity laws <code>s</code> grows with one over the speed. Below <code>r_N_small</code> it is held near its value there, so that the flow of a stopped pump also changes smoothly at zero head.</p>
</html>"));
end flowPastEnds;
