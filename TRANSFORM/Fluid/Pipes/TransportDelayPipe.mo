within TRANSFORM.Fluid.Pipes;
model TransportDelayPipe "Pipe model with plug flow transport delay"
  import TRANSFORM;
  outer TRANSFORM.Fluid.SystemTF systemTF "System properties";
  extends TRANSFORM.Fluid.Pipes.BaseClasses.PartialTwoPortPipe(
    final allowFlowReversal=true,
    final exposeState_a=false,
    final exposeState_b=false);
  parameter SI.Area crossArea "Cross-sectional flow area";
  parameter SI.Length length "Pipe length";
  //parameter SI.Density d;
  input SI.Acceleration g_n=systemTF.g_n "Gravitational acceleration"
    annotation (Dialog(group="Inputs"));
  parameter SI.Length dheight=0 "Height(port_b) - Height(port_a)";
  parameter SI.Height roughness=2.5e-5 "Average height of surface asperities";
  parameter SI.MassFlowRate m_flow_smooth=0.001
    "Smoothing tolerance around zero flow rate"
    annotation (Dialog(tab="Advanced"));
  parameter SI.ReynoldsNumber Re_lam(max=Re_turb) = 2300
    "Laminar transition Reynolds number" annotation (Dialog(tab="Advanced"));
  parameter SI.ReynoldsNumber Re_turb(min=Re_lam) = 4000
    "Turbulent transition Reynolds number" annotation (Dialog(tab="Advanced"));
  input SI.NusseltNumber fRe2_lam=
      TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.TubesAndConduits.SinglePhase.fRe2_Laminar_Local_Developed_Circular(
       Re) "Laminar friction factor*Re^2"
    annotation (Dialog(group="Inputs"));
  input SI.NusseltNumber fRe2_turb=
      TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.TubesAndConduits.SinglePhase.fRe2_Turbulent_Local_Developed_SwameeJain(
      Re,
      dimension,
      roughness) "Turbulent friction factor*Re^2"
    annotation (Dialog(group="Inputs"));
  input SItf.NonDim K_ab=0
    "Minor loss coefficients. Flow in direction a -> b"
    annotation (Dialog(group="Inputs"));
  input SItf.NonDim K_ba=0
    "Minor loss coefficients. Flow in direction b -> a"
    annotation (Dialog(group="Inputs"));
  input SI.PressureDifference dp_add_ab=0
    "Additional pressure losses. Flow in direction a -> b"
    annotation (Dialog(group="Inputs"));
  input SI.PressureDifference dp_add_ba=0
    "Additional pressure losses. Flow in direction b -> a"
    annotation (Dialog(group="Inputs"));
  SI.Volume V=crossArea*length "Pipe volume";
  Real u(unit="1/s") "Pipe volumes passed per time";
  Real x "Pipe volumes passed since the start";
  SI.PressureDifference dp "Pressure drop, port_a.p - port_b.p";
  SI.Velocity v(start=0) "Fluid velocity";
  SI.MassFlowRate m_flow "Mass flow rate from port_a to port_b";
  Medium.ThermodynamicState state_a "State of the fluid arriving at port_a";
  Medium.ThermodynamicState state_b "State of the fluid arriving at port_b";
  Medium.ThermodynamicState state "Upstream state, blended around zero flow";
  SI.Length dimension=2*(crossArea/Modelica.Constants.pi)^0.5 "Pipe diameter, from crossArea";
  SI.PressureDifference dp_fg "Pressure drop between states";
  SI.PressureDifference dp_f "Frictional pressure drop";
  SI.PressureDifference dp_g "Gravitational pressure drop";
  SI.ReynoldsNumber Re "Reynolds number";
  SItf.NonDim fRe2 "Friction factor*Re^2";
  //SI.Time time_a;
  //SI.Time time_b;
  SI.Time tau=length/max(1e-3, v) "Transit time for flow from port_a to port_b";
protected
  final parameter SI.ReynoldsNumber Re_center=0.5*(Re_lam + Re_turb)
    "Re smoothing transition center";
  final parameter SI.ReynoldsNumber Re_width=Re_turb - Re_center
    "Re smoothing transition width";
  // Dummy variables that are not used but if removed cause error (weird)
  Real Cin0=if Medium.nC > 0 then inStream(port_a.C_outflow[1]) else 0;
  Real Cin1=if Medium.nC > 0 then inStream(port_b.C_outflow[1]) else 0;
  Real Xin0=if Medium.nXi > 0 then inStream(port_a.Xi_outflow[1]) else 0;
  Real Xin1=if Medium.nXi > 0 then inStream(port_b.Xi_outflow[1]) else 0;
  // Many places, and no start values that are constant along the pipe: where fluid has left it, Dymola interpolates over
  // the rest of the place interval it was in, up to what enters there after a reversal, and joins intervals of equal value
  constant Integer nP=101 "Number of places of the start contents";
  constant Real places[nP]={(i - 1)/(nP - 1) for i in 1:nP} "Places of the start contents";
  SI.SpecificEnthalpy h_in_a=inStream(port_a.h_outflow) "Specific enthalpy arriving at port_a";
  SI.SpecificEnthalpy h_in_b=inStream(port_b.h_outflow) "Specific enthalpy arriving at port_b";
  SI.MassFraction Xi_in_a[Medium.nXi]=inStream(port_a.Xi_outflow) "Mass fractions arriving at port_a";
  SI.MassFraction Xi_in_b[Medium.nXi]=inStream(port_b.Xi_outflow) "Mass fractions arriving at port_b";
  SItf.ExtraProperty C_in_a[Medium.nC]=inStream(port_a.C_outflow) "Trace substances arriving at port_a";
  SItf.ExtraProperty C_in_b[Medium.nC]=inStream(port_b.C_outflow) "Trace substances arriving at port_b";
  Boolean forward "= true if the fluid flows from port_a to port_b";
  // Start contents: what arrives at the two ports at the start
  parameter SI.SpecificEnthalpy h_a0(fixed=false) "Specific enthalpy at port_a at the start";
  parameter SI.SpecificEnthalpy h_b0(fixed=false) "Specific enthalpy at port_b at the start";
  parameter SI.MassFraction Xi_a0[Medium.nXi](each fixed=false) "Mass fractions at port_a at the start";
  parameter SI.MassFraction Xi_b0[Medium.nXi](each fixed=false) "Mass fractions at port_b at the start";
  parameter SItf.ExtraProperty C_a0[Medium.nC](each fixed=false) "Trace substances at port_a at the start";
  parameter SItf.ExtraProperty C_b0[Medium.nC](each fixed=false) "Trace substances at port_b at the start";
  Real rise_a "At port_a: 1 + place in the pipe at the start for start contents, 0 for what entered since";
  Real rise_b "At port_b: 1 + place in the pipe at the start for start contents, 0 for what entered since";
  Real fall_a "At port_a: 2 - place in the pipe at the start for start contents, 0 for what entered since";
  Real fall_b "At port_b: 2 - place in the pipe at the start for start contents, 0 for what entered since";
  SItf.NonDim rest_a=(rise_a + fall_a)/3 "Share of the start contents in what leaves at port_a";
  SItf.NonDim rest_b=(rise_b + fall_b)/3 "Share of the start contents in what leaves at port_b";
  SItf.NonDim place_a=rise_a - rest_a "rest_a times the place in the pipe at the start, 0 at port_a, 1 at port_b";
  SItf.NonDim place_b=rise_b - rest_b "rest_b times the place in the pipe at the start, 0 at port_a, 1 at port_b";
  // What entered since the start; the place at the start where the start contents leave
  Real dh_a(unit="J/kg");
  Real dh_b(unit="J/kg");
  Real dXi_a[Medium.nXi];
  Real dXi_b[Medium.nXi];
  Real dC_a[Medium.nC];
  Real dC_b[Medium.nC];
initial equation
  x = 0;
  h_a0 = h_in_a;
  h_b0 = h_in_b;
  Xi_a0 = Xi_in_a;
  Xi_b0 = Xi_in_b;
  C_a0 = C_in_a;
  C_b0 = C_in_b;
equation
  state_a = Medium.setState_phX(
    port_a.p,
    inStream(port_a.h_outflow),
    inStream(port_a.Xi_outflow));
  state_b = Medium.setState_phX(
    port_b.p,
    inStream(port_b.h_outflow),
    inStream(port_b.Xi_outflow));
  state = Medium.setSmoothState(
    m_flow,
    state_a,
    state_b,
    m_flow_smooth);
  Re = abs(m_flow)*dimension/(Medium.dynamicViscosity(state)*crossArea);
  fRe2 = TRANSFORM.Math.spliceTanh(
    fRe2_turb,
    fRe2_lam,
    Re - Re_center,
    Re_width);
  dp_f = 0.5*fRe2*length*Medium.dynamicViscosity(state)^2/(dimension*dimension*
    dimension*Medium.density(state))*noEvent(if v >= 0 then +1 else -1);
  dp_g = g_n*dheight*Medium.density(state);
  dp_fg = dp_f + dp_g + TRANSFORM.Math.spliceTanh(
    dp_add_ab + 0.5*K_ab*Medium.density(state)*v*v,
    -dp_add_ba - 0.5*K_ba*Medium.density(state)*v*v,
    m_flow,
    m_flow_smooth);
  m_flow = port_a.m_flow;
  v = m_flow/(Medium.density(state)*crossArea);
  dp = dp_fg;
  port_a.p - port_b.p = dp;
  // Mass balance (no storage)
  port_a.m_flow + port_b.m_flow = 0;
  //Normalized speed of the fluid [1/s]
  u = port_a.m_flow/(Medium.density(state)*V);
  forward = v >= 0;
  // x never moves against the direction, not even while a tool searches the time of the reversal: OpenModelica stops then
  der(x) = noEvent(if forward then max(u, 0) else min(u, 0));
  // Transport along the pipe. initialValues has to be a parameter expression, so the start contents, linear between the values
  // that arrive at the two ports at the start, are carried by their share rest and their place in what leaves
  (rise_a,rise_b) = spatialDistribution(
    0,
    0,
    x,
    forward,
    places,
    1 .+ places);
  (fall_a,fall_b) = spatialDistribution(
    0,
    0,
    x,
    forward,
    places,
    2 .- places);
  (dh_a,dh_b) = spatialDistribution(
    h_in_a,
    h_in_b,
    x,
    forward,
    places,
    places);
  port_a.h_outflow = dh_a + rest_a*h_a0 + place_a*(h_b0 - h_a0 - 1);
  port_b.h_outflow = dh_b + rest_b*h_a0 + place_b*(h_b0 - h_a0 - 1);
  for i in 1:Medium.nXi loop
    (dXi_a[i],dXi_b[i]) = spatialDistribution(
      Xi_in_a[i],
      Xi_in_b[i],
      x,
      forward,
      places,
      places);
    port_a.Xi_outflow[i] = dXi_a[i] + rest_a*Xi_a0[i] + place_a*(Xi_b0[i] - Xi_a0[i] - 1);
    port_b.Xi_outflow[i] = dXi_b[i] + rest_b*Xi_a0[i] + place_b*(Xi_b0[i] - Xi_a0[i] - 1);
  end for;
  for i in 1:Medium.nC loop
    (dC_a[i],dC_b[i]) = spatialDistribution(
      C_in_a[i],
      C_in_b[i],
      x,
      forward,
      places,
      Medium.C_nominal[i]*places);
    port_a.C_outflow[i] = dC_a[i] + rest_a*C_a0[i] + place_a*(C_b0[i] - C_a0[i] - Medium.C_nominal[i]);
    port_b.C_outflow[i] = dC_b[i] + rest_b*C_a0[i] + place_b*(C_b0[i] - C_a0[i] - Medium.C_nominal[i]);
  end for;
  // Proposed method for determing time fluid is in pipe.
  // However, it is not bounded and perhaps not a good way
  //   (time_a,time_b) = spatialDistribution(
  //     time,
  //     time,
  //     x/length,
  //     v >= 0,
  //     {0.0,1.0},
  //     {0.0,0.0});
  //
  //   tau = noEvent(if v >= 0 then time - time_b else time - time_a);
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-90,40},{90,-40}},
          lineColor={0,0,0},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={0,127,255}),
        Line(points={{-80,-20}}, color={28,108,200}),
        Line(points={{-40,-20},{0,-20},{0,20},{40,20}}, color={0,0,0}),
        Line(points={{-58,18}}, color={28,108,200}),
        Line(
          points={{-40,-20},{6,-20},{6,20},{40,20}},
          color={255,0,0},
          pattern=LinePattern.Dash)}),
                                   Diagram(coordinateSystem(preserveAspectRatio=
           false)),
    Documentation(info="<html>
<p>Transport delay of enthalpy, species and trace substances along a pipe, in both flow directions. It is an ideal transport without diffusion: a step at the inlet is a step at the outlet once the wave has passed through the pipe.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The mass in the pipe is constant: the two ports have the same mass flow rate at any time, also while the density changes.</li>
<li>The fluid exchanges no heat with a wall, and friction and gravity use the state of the inflowing fluid for the whole pipe.</li>
<li>The pipe has no start values of its own: at the start its contents change linearly between what arrives at the two ports. The outlet therefore starts with the temperature of the component behind it.</li>
<li>In OpenModelica 1.27 the simulation can stop when the flow turns after it has flushed the pipe many times, or near rest. Just after a turn, the values that leave at a port can also be wrong by orders of magnitude at a single output point; the simulation goes on correctly. Both come from the operator <code>spatialDistribution</code> itself and depend on the tolerance: another one, such as 1e-8, can help.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/Pipes/TransportDelayPipe.html\">Pipe with transport delay</a> (web page).</p>
</html>"));
end TransportDelayPipe;
