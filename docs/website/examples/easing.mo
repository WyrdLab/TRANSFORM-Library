model FlowReduction "Mass flow rate reduced from 10 to 4 kg/s between 20 and 40 s"
  import Modelica.Units.SI;
  parameter SI.Time t_begin=20 "Begin of the change";
  parameter SI.Time duration=20 "Duration of the change";
  SI.MassFlowRate m_flow=TRANSFORM.Math.Easing.Sine.easeInOut(
    pos=4, neg=10,
    x=time - t_begin - duration/2,
    deltax=duration/2);
  Real slope(unit="kg/s2")=der(m_flow) "Rate of change";
  annotation (experiment(StopTime=60));
end FlowReduction;
