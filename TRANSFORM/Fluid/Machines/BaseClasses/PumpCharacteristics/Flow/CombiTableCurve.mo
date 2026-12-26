within TRANSFORM.Fluid.Machines.BaseClasses.PumpCharacteristics.Flow;
model CombiTableCurve "Table | V_flow from head | User specified table"
  extends PartialFlowChar(final checkValve=false);

   parameter Real flowChar[:,:]=fill(
       0.0,
       0,
       2) "Head [m] in column 1, volume flow rate [m3/s] in column 2";

  Modelica.Blocks.Tables.CombiTable1Dv FlowChar(table=flowChar,
      smoothness=Modelica.Blocks.Types.Smoothness.ContinuousDerivative) "Flow over head at nominal speed"
    annotation (Placement(transformation(extent={{-10,-10},{10,10}})));

protected
  final parameter Integer n=size(flowChar, 1) "Number of points";
  // Sums over at most one row: the table is empty by default
  final parameter SI.Length heads[2]={sum(flowChar[i, 1] for i in 1:min(n, 1)),sum(flowChar[i, 1]
    for i in max(n, 1):n)} "Heads of the first and the last point";
  final parameter SI.VolumeFlowRate V_flows[2]={sum(flowChar[i, 2] for i in 1:min(n, 1)),sum(flowChar[
    i, 2] for i in max(n, 1):n)} "Flows of the first and the last point";
  final parameter Real k_res(unit="s2/m5")=abs(heads[2] - heads[1])/max(Modelica.Constants.eps, abs(
    V_flows[1]*abs(V_flows[1]) - V_flows[2]*abs(V_flows[2])))
    "Flow resistance of the pump: head = head_shutoff - k_res*V_flow^2 has the ends of the curve";

equation

  V_flow = TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Functions.flowPastEnds(
    affinityLaw_flow*FlowChar.y[1],
    head,
    affinityLaw_head*heads,
    affinityLaw_flow*V_flows,
    k_res/(diameter/diameter_nominal)^(2*n_D - 2),
    N/N_nominal);
  head = affinityLaw_head*FlowChar.u[1];

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Volume flow rate from a table of head and flow at nominal speed, scaled by the affinity laws, for <code>Pump_Controlled</code> and <code>Pump_Mechanical</code>.</p>
<h4>Use</h4>
<ul>
<li>Give the points in <code>flowChar</code>, the head increasing from row to row. The table is empty by default, and the pump does not run without it.</li>
<li>Outside the table the curve continues as in <code>PerformanceCurve</code>, so a head above the shut-off head gives reverse flow. There is no check valve.</li>
<li><code>PerformanceCurve_table</code> takes the same table. It uses a monotone cubic spline, where this model uses the Akima interpolation of <code>Modelica.Blocks.Tables.CombiTable1Dv</code>, and it has the option <code>checkValve</code> and a default curve through the nominal point. The two agree at the points of the table.</li>
</ul>
</html>"));
end CombiTableCurve;
