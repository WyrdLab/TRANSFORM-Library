within TRANSFORM.Fluid.Machines.BaseClasses.PumpCharacteristics.Flow;
model PerformanceCurve
  "Spline | V_flow from head | User specified points"
  extends PartialFlowChar;
  parameter SI.Length head_curve[:]={0,head_nominal,2*head_nominal} "Head at each point, increasing";
  parameter SI.VolumeFlowRate V_flow_curve[size(head_curve, 1)]={1.5*V_flow_nominal,V_flow_nominal,0}
    "Volume flow rate at each point (single pump)";
  final parameter Real d_curve[size(head_curve, 1)]=
      TRANSFORM.Math.splineDerivatives(
      x=head_curve,
      y=V_flow_curve,
      ensureMonotonicity=TRANSFORM.Math.isMonotonic(x=V_flow_curve, strict=false))
    "Spline slope at each point";

  Real s(start=V_flow_start/unit_V_flow)
    "Flow the curve gives, negative or zero above the shut-off head (checkValve = true only)";

protected
  constant SI.Height unit_head=1;
  constant SI.VolumeFlowRate unit_V_flow=1;
  final parameter Integer n=size(head_curve, 1) "Number of points";
  final parameter Real k_res(unit="s2/m5")=abs(head_curve[n] - head_curve[1])/max(Modelica.Constants.eps,
    abs(V_flow_curve[1]*abs(V_flow_curve[1]) - V_flow_curve[n]*abs(V_flow_curve[n])))
    "Flow resistance of the pump: head = head_shutoff - k_res*V_flow^2 has the ends of the curve";

equation
  // The curve function is called with a relative speed of 1: affinityLaw_head and
  // affinityLaw_flow already scale for speed, and the function would divide by it again.
  // With the check valve, s is the curve's flow also when it is negative (head above the
  // shut-off head), so it is defined while the valve is closed and the valve opens again.
  // abs(): a shaft turning backwards must not turn a head above the shut-off head into forward flow.
  if checkValve then
    V_flow = homotopy(if s > 0 then s*unit_V_flow else 0, s*unit_V_flow);
    s*unit_V_flow = TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Functions.flowPastEnds(
      abs(affinityLaw_flow)*TRANSFORM.Math.PerformanceCurve(
        head/affinityLaw_head,
        head_curve,
        V_flow_curve,
        d_curve,
        1),
      head,
      affinityLaw_head*{head_curve[1],head_curve[n]},
      abs(affinityLaw_flow)*{V_flow_curve[1],V_flow_curve[n]},
      k_res/(diameter/diameter_nominal)^(2*n_D - 2),
      N/N_nominal);
  else
    s = 0;
    V_flow = TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Functions.flowPastEnds(
      affinityLaw_flow*TRANSFORM.Math.PerformanceCurve(
        head/affinityLaw_head,
        head_curve,
        V_flow_curve,
        d_curve,
        1),
      head,
      affinityLaw_head*{head_curve[1],head_curve[n]},
      affinityLaw_flow*{V_flow_curve[1],V_flow_curve[n]},
      k_res/(diameter/diameter_nominal)^(2*n_D - 2),
      N/N_nominal);
  end if;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Volume flow rate from a cubic spline through the points of <code>head_curve</code> and <code>V_flow_curve</code>, scaled by the affinity laws. Each head must have one flow, so a curve whose head first rises with flow cannot be used; for such a curve use <code>Pump</code> or <code>Pump_FourQuadrant</code>. Outside the points it continues as a straight line and further away as a flow resistance (<code>ClosureRelations.PumpCharacteristics.Functions.flowPastEnds</code>), at zero speed too, so a head above the shut-off head gives reverse flow. With <code>checkValve = true</code> the flow is zero there instead, and it returns when the head falls below the shut-off head.</p>
</html>"));
end PerformanceCurve;
