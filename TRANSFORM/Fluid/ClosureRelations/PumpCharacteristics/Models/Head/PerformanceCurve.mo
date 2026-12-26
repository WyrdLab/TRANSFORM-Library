within TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Models.Head;
model PerformanceCurve
  "Spline | Head from V_flow | User specified points"
  extends PartialFlowChar;
  parameter SI.VolumeFlowRate V_flow_curve[:]={0,V_flow_nominal,1.5*
      V_flow_nominal}
    "Volume flow rate at each point (single pump)";
  parameter SI.Length head_curve[size(V_flow_curve, 1)]={2*head_nominal,
      head_nominal,0} "Head at each point";
  final parameter Real d_curve[size(V_flow_curve, 1)]=
      TRANSFORM.Math.splineDerivatives(
      x=V_flow_curve,
      y=head_curve,
      ensureMonotonicity=TRANSFORM.Math.isMonotonic(x=head_curve, strict=false))
    "Spline slope at each point";
  Real s(start=V_flow_start/unit_V_flow)
    "Curvilinear abscissa for the flow curve in parametric form (either volume flow rate or head)";
  final parameter SI.Length head_start=
      TRANSFORM.Math.PerformanceCurve(
      V_flow_start,
      V_flow_curve,
      head_curve,
      d_curve,
      N_nominal/N_nominal) "Head at V_flow_start and nominal speed";
protected
  Real r_D_flow=(diameter/diameter_nominal)^n_D
    "Affinity law: how flow scales with the impeller diameter";
  // Of the start equation, as in Modelica.Fluid.Machines.BaseClasses.PartialPump. To the nominal flow without a
  // start flow, since a flat line has no flow for a given head
  final parameter SI.VolumeFlowRate V_flow_secant=if abs(V_flow_start) > 0.01*V_flow_nominal then V_flow_start
       else V_flow_nominal "Flow at the second point of the line";
  final parameter Real dhead_dV(unit="s/m2")=(TRANSFORM.Math.PerformanceCurve(
      V_flow_secant,
      V_flow_curve,
      head_curve,
      d_curve,
      1) - TRANSFORM.Math.PerformanceCurve(
      0,
      V_flow_curve,
      head_curve,
      d_curve,
      1))/V_flow_secant "Slope of the line through the head at zero flow and at V_flow_secant";
  // Past the ends of the curve
  final parameter Integer n=size(V_flow_curve, 1) "Number of points";
  // A single point is a constant head at any flow: no resistance
  final parameter Real k_res(unit="s2/m5")=if n < 2 then Modelica.Constants.eps else max(Modelica.Constants.eps, abs(head_curve[n] - head_curve[1]))/max(
    Modelica.Constants.eps, abs(V_flow_curve[1]*abs(V_flow_curve[1]) - V_flow_curve[n]*abs(V_flow_curve[n])))
    "Flow resistance of the pump: head = head_shutoff - k_res*V_flow^2 has the ends of the curve";
  SI.Length dhead_ends=TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Functions.headPastEnds(
      V_flow,
      abs(N/N_nominal)*r_D_flow*{V_flow_curve[1],V_flow_curve[n]},
      abs(N/N_nominal)*(diameter/diameter_nominal)^2/r_D_flow*{max(0, -d_curve[1]),max(0, -d_curve[n])},
      k_res*(diameter/diameter_nominal)^2/r_D_flow^2) "Head of the resistance past the ends of the curve";
  // The slope does not follow the speed: with it a pump at rest would have a flat line, and the start solver would
  // begin with a flow without limit
  SI.Length head_line=affinityLaw*TRANSFORM.Math.PerformanceCurve(
      0,
      V_flow_curve,
      head_curve,
      d_curve,
      N/N_nominal) + dhead_dV*(diameter/diameter_nominal)^2*V_flow/r_D_flow "Head on the line of the start equation";
  constant SI.Height unit_head=1;
  constant SI.VolumeFlowRate unit_V_flow=1;
equation
  if checkValve then
    V_flow = homotopy(if s > 0 then s else 0, s);
    //V_flow = homotopy(TRANSFORM.Math.spliceTanh(V_flow,0,s,0.001),s);
  else
    s = 0;
  end if;
  if checkValve then
    head = homotopy(if s > 0 then affinityLaw*
      TRANSFORM.Math.PerformanceCurve(
            V_flow/r_D_flow,
            V_flow_curve,
            head_curve,
            d_curve,
            N/N_nominal) + dhead_ends else affinityLaw*
      TRANSFORM.Math.PerformanceCurve(
            0,
            V_flow_curve,
            head_curve,
            d_curve,
            N/N_nominal) - s*unit_head, head_line);
  else
    head = homotopy(affinityLaw*
      TRANSFORM.Math.PerformanceCurve(
            V_flow/r_D_flow,
            V_flow_curve,
            head_curve,
            d_curve,
            N/N_nominal) + dhead_ends, head_line);
  end if;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Head from a cubic spline through the points of <code>V_flow_curve</code> and <code>head_curve</code>, scaled by the affinity laws. Outside the points it continues as a straight line and further away as a flow resistance (<code>ClosureRelations.PumpCharacteristics.Functions.headPastEnds</code>), at zero speed too. Give points over the whole range of flow the pump will see in normal running.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The default points are 2, 1 and 0 times the nominal head at 0, 1 and 1.5 times the nominal flow. Only the nominal point follows from your data.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/PumpCharacteristics/Models/Head/PerformanceCurve.html\">Pump characteristics, head from flow</a> (web page).</p>
</html>"));
end PerformanceCurve;
