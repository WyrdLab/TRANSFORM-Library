within TRANSFORM.Fluid.Machines;
model Compressor "Compressor with a performance map"
  extends BaseClasses.PartialCompressor(eta_mech=1.0);
  replaceable record Map = BaseClasses.CompressorCharacteristics.AxialFiveStage constrainedby
    BaseClasses.CompressorCharacteristics.PartialMap "Performance map" annotation (choicesAllMatching=true);
  final parameter Map map "Performance map";

  parameter SI.Pressure p_inlet_nominal=p_a_start "Nominal inlet pressure"
    annotation (Dialog(group="Nominal Operating Parameters"));
  parameter SI.Temperature T_inlet_nominal=if use_T_start then T_a_start else Medium.temperature_phX(
      p_a_start, h_a_start, X_start) "Nominal inlet temperature"
    annotation (Dialog(group="Nominal Operating Parameters"));
  parameter SI.Pressure p_outlet_nominal=p_inlet_nominal*map.p_ratio[map.i_nominal, map.j_nominal]
    "Nominal outlet pressure" annotation (Dialog(group="Nominal Operating Parameters"));
  parameter SI.MassFlowRate m_flow_nominal "Nominal mass flow rate"
    annotation (Dialog(group="Nominal Operating Parameters"));
  parameter Modelica.Units.NonSI.AngularVelocity_rpm N_nominal "Nominal shaft speed"
    annotation (Dialog(group="Nominal Operating Parameters"));
  parameter SI.Efficiency eta_is_nominal=map.eta_is[map.i_nominal, map.j_nominal] "Nominal isentropic efficiency"
    annotation (Dialog(group="Nominal Operating Parameters"));
  parameter Real K_rest(min=0)=5
    "Ideal enthalpy drop over the machine at rest at the nominal mass flow rate, over the nominal ideal enthalpy rise"
    annotation (Dialog(tab="Advanced"));

  Real n "Speed over sound speed, relative to the nominal point";
  Real x(start=x_nominal) "Position on the speed line: 0 at surge, 1 at choke; outside 0 to 1 beyond the map";
  Real surgeMargin "Mass flow rate over that of the surge line at the same speed, minus 1; 0 at rest without flow";

protected
  final parameter Integer nN=size(map.N, 1) "Number of speed lines";
  final parameter Integer nx=size(map.m_flow, 2) "Number of points on a speed line";
  final parameter Real xs[nx]={(j - 1)/(nx - 1) for j in 1:nx} "Positions of the columns";
  final parameter Real ns[nN]=map.N/map.N[map.i_nominal] "Relative speeds of the rows";
  final parameter Real x_nominal=(map.j_nominal - 1)/(nx - 1) "Position of the nominal point";
  // Flow over speed and ideal enthalpy rise over speed squared, relative to the nominal point
  final parameter Real flows_map[nN,nx]={{map.m_flow[i, j]/ns[i]/map.m_flow[map.i_nominal, map.j_nominal] for j in 1:nx}
      for i in 1:nN} "Flows of the map";
  final parameter Real rises_map[nN,nx]={{(map.p_ratio[i, j]^((map.gamma - 1)/map.gamma) - 1)/ns[i]^2/(map.p_ratio[
      map.i_nominal, map.j_nominal]^((map.gamma - 1)/map.gamma) - 1) for j in 1:nx} for i in 1:nN} "Rises of the map";
  // The flow rises and the enthalpy rise falls along each line, so that a pressure or a flow given from outside
  // belongs to one point
  final parameter Real flows_rising[nN,nx]=-BaseClasses.CompressorCharacteristics.falling(-flows_map, 1e-4)
    "Flows, rising along each line";
  final parameter Real rises_falling[nN,nx]=BaseClasses.CompressorCharacteristics.falling(rises_map, 2e-3)
    "Rises, falling along each line";
  // Relative to the nominal point again, so that the nominal pressures always give the nominal flow
  final parameter Real flows[nN,nx]=flows_rising/flows_rising[map.i_nominal, map.j_nominal] "Flows used";
  final parameter Real rises[nN,nx]=rises_falling/rises_falling[map.i_nominal, map.j_nominal] "Rises used";
  // max: a wrong map gives the message below and not a division by zero
  final parameter Real works[nN,nx]={{rises[i, j]*map.eta_is[map.i_nominal, map.j_nominal]/max(map.eta_is[i, j],
      1e-3) for j in 1:nx} for i in 1:nN} "Actual enthalpy rise over speed squared";

  final parameter Medium.ThermodynamicState state_nominal=Medium.setState_pTX(p_inlet_nominal, T_inlet_nominal,
      X_start) "Nominal inlet state";
  final parameter SI.Density d_nominal=Medium.density(state_nominal) "Nominal inlet density";
  final parameter SI.Velocity a_nominal=Medium.velocityOfSound(state_nominal) "Nominal speed of sound";
  final parameter SI.SpecificEnthalpy dh_ideal_nominal=if p_outlet_nominal > p_inlet_nominal then
      Medium.isentropicEnthalpy(p_outlet_nominal, state_nominal) - Medium.specificEnthalpy(state_nominal) else 1
    "Nominal ideal enthalpy rise; 1 for wrong pressures, so that the message below comes";

  // Smooth along each speed line without new maxima or minima, linear from line to line. So the enthalpy rise
  // falls along x at every speed. Columns: flows, rises and works, each for all speed lines
  Modelica.Blocks.Tables.CombiTable1Ds lines(table=[xs, transpose(flows), transpose(rises), transpose(works)],
      smoothness=Modelica.Blocks.Types.Smoothness.MonotoneContinuousDerivative1) "Map along the speed lines";
  final parameter Real ns_e[nN + 2]=cat(1, {ns[1] - 1}, ns, {ns[nN] + 1}) "ns with one value added at each end";
  Real a_ratio=a_nominal/Medium.velocityOfSound(state_a) "Nominal speed of sound over that of the inlet";
  Real n_map=noEvent(min(max(n, ns[1]), ns[nN])) "Speed at which the map is read";
  Real weights[nN]={noEvent(max(0, min((n_map - ns_e[i])/(ns_e[i + 1] - ns_e[i]), (ns_e[i + 2] - n_map)/(ns_e[i + 2] -
      ns_e[i + 1])))) for i in 1:nN} "Weights of the speed lines, not 0 for the two beside n_map";
  Real flow_n=m_flow/m_flow_nominal*d_nominal/Medium.density(state_a)*a_ratio
    "Volume flow rate over speed of sound, relative to the nominal point";
  Real n_pos=noEvent(max(n, 0)) "Speed for the map, 0 when the shaft turns backward";
  // Not 0 at rest, so that a pressure difference drives a flow through the standing machine
  Real n_flow=noEvent(if n > 0.05 then n else (0.05^2 + n_pos^2)/0.1) "Speed for the flow beyond the map";
  // At rest the map has shrunk to one point, the middle of the speed lines
  Real dx=x - lines.u + (1 - n_pos/n_flow)*(lines.u - 0.5) "Distance from the map along the speed line";
  Real loss=noEvent(if dx > 0 then K_rest*(1 + 100*min(n_pos, 1.2)^2)*(0.1*n_flow*dx)^2 else -K_rest*min(flow_n, 0)^2)
     + 0.002*n_flow^2*dx "Enthalpy rise lost beyond the map";

initial equation
  assert(min(map.N[2:nN] - map.N[1:nN - 1]) > 0, "The speeds N of the performance map must rise from row to row.");
  assert(min(map.p_ratio) > 1 and min(map.m_flow) > 0 and min(map.eta_is) > 0,
    "The performance map must hold pressure ratios above 1, and flows and efficiencies above 0: end each speed line where its pressure ratio is still above 1.");
  assert(p_outlet_nominal > p_inlet_nominal, "The nominal outlet pressure p_outlet_nominal = " + String(p_outlet_nominal)
     + " Pa must be above the nominal inlet pressure p_inlet_nominal = " + String(p_inlet_nominal) + " Pa.");

equation
  n = omega*60/(2*Modelica.Constants.pi*N_nominal)*a_ratio;
  // Similar points of the map: volume flow rate over the speed of sound, enthalpy rise over its square
  flow_n = homotopy(n_pos*(weights*lines.y[1:nN]) + 0.1*n_flow*dx, n_flow*(1 + 0.5*(x - x_nominal)));
  dh_ideal/dh_ideal_nominal*a_ratio^2 = homotopy(n_pos^2*(weights*lines.y[nN + 1:2*nN]) - loss,
    n_flow^2*(1 - 0.5*(x - x_nominal)));
  // Beyond the map the work on the gas keeps its value: the machine never takes power from the gas
  dh_full = (n^2 + 1e-6)*(weights*lines.y[2*nN + 1:3*nN])*dh_ideal_nominal/eta_is_nominal/a_ratio^2;
  surgeMargin = (flow_n - n_pos*(weights*flows[:, 1]))/(n_flow*(weights*flows[:, 1]));

  lines.u = noEvent(min(max(x, 0), 1));

  annotation (
    defaultComponentName="compressor",
    Documentation(info="<html>
<p>A compressor whose flow, pressure and efficiency follow a performance map. The shaft speed and the pressures give the mass flow rate and the torque. It starts from rest and coasts down. Any medium can be used.</p>
<h4>Equations</h4>
<p>The map is read at the speed and the volume flow rate, both divided by the speed of sound at the inlet; the ideal enthalpy rise is divided by its square [Dixon1998, Chapter 1]. All are relative to the nominal point, so the map keeps its shape for another inlet state, another size and another gas. For an ideal gas these are the corrected speed and the corrected mass flow rate.</p>
<pre>n = N/N_nominal*a_nominal/a_in
m_flow/(d_in*a_in) = m_flow_nominal/(d_nominal*a_nominal)*n*flow(n, x)
dh_ideal/a_in^2    = dh_ideal_nominal/a_nominal^2*n^2*rise(n, x)</pre>
<p><code>x</code> is the position on a speed line, 0 at surge and 1 at choke.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>Beyond the surge line the pressure rises by about 2 % while the flow falls to 0. The oscillation of a real compressor in surge is not modeled: check that <code>surgeMargin</code> stays above 0.</li>
<li>Where the pressure of the map falls toward the surge line, it is held nearly constant instead. Choose the nominal point at the highest pressure of its speed line or to the right of it: further left, this lowers the pressure of the whole map a little.</li>
<li>At rest, and for flow from the outlet to the inlet, the machine is a resistance: <code>K_rest</code> (Advanced tab) sets its loss.</li>
<li>Below the lowest and above the highest speed line, the flow changes with the speed and the enthalpy rise with its square.</li>
<li>With another gas, or a nominal pressure ratio far from that of the map, the curves are an estimate.</li>
</ul>
<h4>Use</h4>
<ul>
<li>Give the nominal point. Its defaults are the start values at the inlet and the pressure ratio and efficiency of the map.</li>
<li>Choose <code>Map</code>, or extend <code>BaseClasses.CompressorCharacteristics.PartialMap</code> with the map of your machine.</li>
<li>Connect a speed source, or an <code>Inertia</code> and a drive, to the shaft.</li>
</ul>
<h4>References</h4>
<p>[Dixon1998] Dixon, S. L. <i>Fluid Mechanics and Thermodynamics of Turbomachinery</i>. 4th ed., Butterworth-Heinemann, 1998.</p>
</html>"));
end Compressor;
