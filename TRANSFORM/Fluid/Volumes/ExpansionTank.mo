within TRANSFORM.Fluid.Volumes;
model ExpansionTank "Tank with a liquid level and two ports at its bottom"
  extends TRANSFORM.Fluid.Interfaces.Records.Medium_fluid;
  outer TRANSFORM.Fluid.SystemTF systemTF "System properties";
  //   package Medium = Modelica.Media.Water.StandardWater (extraPropertiesNames={"CO2"},
  //         C_nominal={1.519E-1});
  import Modelica.Fluid.Types.Dynamics;
  parameter SI.Area A "Cross-sectional area";
  parameter SI.Volume V0=0 "Volume at zero level";
  input SI.Pressure p_surface=p_start "Liquid surface/gas pressure" annotation(Dialog(group="Inputs"));
  parameter Boolean allowFlowReversal=true
    "= true to allow flow reversal, false restricts to design direction"
    annotation (Dialog(tab="Advanced"));
  parameter SI.Pressure p_start = 1e5 "Start pressure" annotation(Dialog(tab="Initialization"));
  parameter SI.Length level_start "Start level"
    annotation (Dialog(tab="Initialization"));
  parameter Boolean use_T_start=true "= true to start from T_start, false from h_start" annotation (Dialog(tab="Initialization"));
  parameter SI.Temperature T_start=293.15 "Start temperature"
    annotation (Dialog(tab="Initialization",enable=use_T_start));
  parameter SI.SpecificEnthalpy h_start = Medium.specificEnthalpy_pTX(p_start,T_start,X_start) "Start specific enthalpy"
    annotation (Dialog(tab="Initialization",enable=not use_T_start));
  parameter Dynamics massDynamics=Dynamics.DynamicFreeInitial
    "Formulation of mass balances"
    annotation (Evaluate=true, Dialog(tab="Advanced", group="Dynamics"));
  parameter Dynamics traceDynamics=massDynamics
    "Formulation of trace substance balances"
    annotation (Evaluate=true, Dialog(tab="Advanced", group="Dynamics"));
  parameter SI.MassFraction X_start[Medium.nX]=Medium.X_default "Mass fraction"
    annotation (Dialog(
      tab="Initialization",
      group="Start Value: Species Mass Fraction",
      enable=Medium.nXi > 0));
  parameter SItf.ExtraProperty C_start[Medium.nC]=fill(0, Medium.nC)
    "Mass-specific value" annotation (Dialog(
      tab="Initialization",
      group="Start Value: Trace Substances",
      enable=Medium.nC > 0));
  input SI.Acceleration g_n=systemTF.g_n "Gravitational acceleration"
    annotation (Dialog(tab="Advanced", group="Inputs"));
  parameter SI.Acceleration g_n_start=systemTF.g_n_start "Gravitational acceleration for the start pressures"
    annotation (Dialog(tab="Initialization"));
  Medium.ThermodynamicState state_liquid "Thermodynamic state of the liquid";
  SI.Length level(start=level_start, stateSelect=StateSelect.prefer)
    "Liquid level";
  SI.Volume V "Liquid volume";
  SI.Mass m(start=m_start) "Liquid mass";
  SI.InternalEnergy U(start=m_start*Medium.specificInternalEnergy(state_start)) "Liquid internal energy";
  Medium.SpecificEnthalpy h(start=h_start, stateSelect=if massDynamics == Dynamics.SteadyState and Medium.nXi > 0 then StateSelect.default else StateSelect.prefer)
    "Liquid specific enthalpy";
  Medium.AbsolutePressure p(start=p_start + Medium.density(state_start)*g_n_start*level_start) "Bottom pressure";
  SI.Mass mXi[Medium.nXi](start=m_start*X_start[1:Medium.nXi]) "Species mass";
  SItf.ExtraPropertyExtrinsic mC[Medium.nC] "Trace substance extrinsic value";
  SI.MassFraction Xi[Medium.nXi](each stateSelect=if massDynamics == Dynamics.SteadyState then StateSelect.default else StateSelect.prefer, start=X_start[1:Medium.nXi])
    "Structurally independent mass fractions";
  SItf.ExtraProperty C[Medium.nC](nominal={min(1, Medium.C_nominal[j]) for j in 1:Medium.nC}, each stateSelect=if traceDynamics == Dynamics.SteadyState and massDynamics == Dynamics.SteadyState then StateSelect.default else StateSelect.prefer, start=C_start)
    "Trace substance mass-specific value";
  // Species Balance
  SI.MassFlowRate mXib[Medium.nXi]
    "Net species mass flow rates into the tank";
  // Trace Balance
  SItf.ExtraPropertyFlowRate mCb[Medium.nC]
    "Net trace substance flow rates into the tank";
  TRANSFORM.Fluid.Interfaces.FluidPort_State port_a(
    redeclare package Medium = Medium,
    m_flow(min=if allowFlowReversal then -Modelica.Constants.inf else 0),
    h_outflow(start=h_start),
    p(start=Medium.density(Medium.setState_phX(p_start, h_start, X_start))*
          g_n_start*level_start + p_start))
    "Fluid port a at the tank bottom (design inlet)"
    annotation (Placement(transformation(extent={{-90,-70},{-50,-30}}, rotation=
           0), iconTransformation(extent={{-80,-70},{-60,-50}})));
  TRANSFORM.Fluid.Interfaces.FluidPort_State port_b(
    redeclare package Medium = Medium,
    m_flow(max=if allowFlowReversal then +Modelica.Constants.inf else 0),
    h_outflow(start=h_start),
    p(start=Medium.density(Medium.setState_phX(p_start, h_start, X_start))*
          g_n_start*level_start + p_start))
    "Fluid port b at the tank bottom (design outlet)"
    annotation (Placement(transformation(extent={{50,-70},{90,-30}}, rotation=0),
        iconTransformation(extent={{60,-70},{80,-50}})));
  parameter Boolean use_HeatPort = false "= true to add a heat port" annotation(Dialog(tab="Advanced",group="Heat Transfer"),Evaluate=true);
  input SI.HeatFlowRate Q_gen=0 "Internal heat generation" annotation(Dialog(tab="Advanced",group="Heat Transfer"));
  parameter Boolean use_TraceMassPort = false "= true to add a trace mass port" annotation(Dialog(tab="Advanced",group="Trace Mass Transfer"),Evaluate=true);
  parameter Real MMs[Medium.nC]=fill(1, Medium.nC)
    "Molar mass [kg/mol], or atoms per mole if C counts atoms"
    annotation (Dialog(tab="Advanced",group="Trace Mass Transfer", enable=use_TraceMassPort));
  input SItf.ExtraPropertyFlowRate mC_gen[Medium.nC]=fill(0,Medium.nC) "Internal trace mass generation"
    annotation (Dialog(tab="Advanced",group="Trace Mass Transfer"));
  HeatAndMassTransfer.Interfaces.HeatPort_State heatPort(T=Medium.temperature(state_liquid), Q_flow=
        Q_flow_internal)                                                                      if use_HeatPort "Heat port at the liquid temperature"
    annotation (Placement(transformation(extent={{-10,-94},{10,-74}}),
        iconTransformation(extent={{-10,-94},{10,-74}})));
  HeatAndMassTransfer.Interfaces.MolePort_State traceMassPort(
    nC=Medium.nC,
    C=C .* Medium.density(state_liquid) ./ MMs,
    n_flow=mC_flow_internal ./ MMs)                                                                                            if use_TraceMassPort "Trace substance port at the liquid concentration"
    annotation (Placement(transformation(extent={{30,-86},{50,-66}}),
        iconTransformation(extent={{30,-86},{50,-66}})));
  // Visualization
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  parameter SI.MassFlowRate m_flow_small(min=Modelica.Constants.eps)=1e-9
    "Flow below which the mass fractions and trace substances of a steady tank go over to their start values" annotation(Dialog(tab="Advanced"));
protected
  // A tool may take m, U and mXi as states instead of level, h and Xi: they need the same start.
  final parameter Medium.ThermodynamicState state_start=Medium.setState_phX(p_start, h_start, X_start) "State of the liquid at the start";
  final parameter SI.Mass m_start=(V0 + A*level_start)*Medium.density(state_start) "Mass at the start";
  // noEvent: in steady operation the two flows of the tank are equal but for rounding
  SI.MassFlowRate m_flows_in[2]=noEvent({max(port_a.m_flow, 0),max(port_b.m_flow, 0)}) "Mass flow rates into the tank";
  SI.MassFlowRate m_flow_mix=noEvent(max(sum(m_flows_in), m_flow_small)) "Inflow, filled up with the start content to m_flow_small";
  SI.MassFlowRate m_flow_max=noEvent(max(m_flow_mix, sum(m_flows_in) - port_a.m_flow - port_b.m_flow))
    "Larger one of the flows into and out of the tank, at least m_flow_small";
  SI.HeatFlowRate Q_flow_internal;
  SItf.ExtraPropertyFlowRate mC_flow_internal[Medium.nC];
initial equation
  if massDynamics == Dynamics.FixedInitial then
    h = h_start;
    level = level_start;
    Xi = X_start[1:Medium.nXi];
  elseif massDynamics == Dynamics.SteadyStateInitial then
    der(h) = 0;
    der(level) = 0;
    der(Xi) = zeros(Medium.nXi);
  end if;
  // Trace Balance
  if traceDynamics == Dynamics.FixedInitial then
    C = C_start;
  elseif traceDynamics == Dynamics.SteadyStateInitial then
    der(mC) = zeros(Medium.nC);
  end if;
equation
  if not use_HeatPort then
    Q_flow_internal = 0;
  end if;
  if not use_TraceMassPort then
    mC_flow_internal = zeros(Medium.nC);
  end if;
  // Set liquid properties
  state_liquid = Medium.setState_phX(p_surface, h, Xi);
  assert(V > -1e-6*A, "The tank is empty: more liquid has left it than it held. Stop the outflow before, or start with more liquid.");
  V = V0 + A*level;
  m = V*Medium.density(state_liquid);
  U = m*Medium.specificInternalEnergy(state_liquid);
  p - p_surface = Medium.density(state_liquid)*g_n*level;
  mXi = m*Xi;
  mC = m*C;
  if massDynamics == Dynamics.SteadyState then
    // The tank holds its level and temperature and so gives a closed loop its pressure.
    assert(noEvent(abs(port_a.m_flow + port_b.m_flow) <= 1e-6*m and abs(port_a.m_flow*actualStream(port_a.h_outflow) + port_b.m_flow*
      actualStream(port_b.h_outflow) + Q_flow_internal + Q_gen) <= 1e-3*m),
      "The flows or the heat of a tank with massDynamics = SteadyState do not balance. It holds the level and the temperature: the difference of mass and energy is lost. Choose another massDynamics to follow them.",
      AssertionLevel.warning);
    if Medium.nXi > 0 then
      // Energy and density follow from the mass fractions, which can change.
      der(level) = 0;
      h = Medium.specificEnthalpy_pTX(p_surface, Medium.temperature(state_start), Xi);
    else
      der(m) = 0;
      der(U) = 0;
    end if;
  else
    der(m) = port_a.m_flow + port_b.m_flow;
    // Work of the liquid surface, d*(h - u)*der(V): p*der(V), but with singleState u does not follow p.
    der(U) = port_a.m_flow*actualStream(port_a.h_outflow) + port_b.m_flow*
      actualStream(port_b.h_outflow)+Q_flow_internal+Q_gen - (if Medium.singleState then Medium.density(state_liquid)*(h -
      Medium.specificInternalEnergy(state_liquid)) else p_surface)*der(V);
  end if;
  // Species Balance
  if massDynamics == Dynamics.SteadyState then
    // Mixture of what flows in: a mass that the tank takes up or adds has the content of the tank. A balance of the flows,
    // 0 = mXib, would give a wrong content with unequal flows and 0 = 0 without flow.
    for i in 1:Medium.nXi loop
      Xi[i] = (m_flows_in[1]*inStream(port_a.Xi_outflow[i]) + m_flows_in[2]*inStream(port_b.Xi_outflow[i])
         + (m_flow_mix - sum(m_flows_in))*X_start[i])/m_flow_mix;
    end for;
  else
    der(mXi) = mXib;
  end if;
  // Trace Balance. Steady only with a steady mass: see BaseClasses.PartialVolume
  if traceDynamics == Dynamics.SteadyState and massDynamics == Dynamics.SteadyState then
    // As the species. What the tank generates spreads over the larger flow, so that not more than that leaves.
    for i in 1:Medium.nC loop
      C[i] = (m_flows_in[1]*inStream(port_a.C_outflow[i]) + m_flows_in[2]*inStream(port_b.C_outflow[i])
         + (m_flow_mix - sum(m_flows_in))*C_start[i])/m_flow_mix + (mC_gen[i] + mC_flow_internal[i])/m_flow_max;
    end for;
  else
    // C is the state: see BaseClasses.PartialVolume
    m*der(C) + C*der(m) = mCb;
  end if;
  for i in 1:Medium.nXi loop
    mXib[i] = port_a.m_flow*actualStream(port_a.Xi_outflow[i]) + port_b.m_flow*
      actualStream(port_b.Xi_outflow[i]);
  end for;
  for i in 1:Medium.nC loop
    mCb[i] = port_a.m_flow*actualStream(port_a.C_outflow[i]) + port_b.m_flow*
      actualStream(port_b.C_outflow[i]) + mC_gen[i] + mC_flow_internal[i];
  end for;
  port_a.h_outflow = h;
  port_b.h_outflow = h;
  port_a.p = p;
  port_b.p = p;
  for i in 1:Medium.nXi loop
    port_a.Xi_outflow[i] = Xi[i];
    port_b.Xi_outflow[i] = Xi[i];
  end for;
  for i in 1:Medium.nC loop
    port_a.C_outflow[i] = C[i];
    port_b.C_outflow[i] = C[i];
  end for;
  annotation (defaultComponentName="tank",Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},
            {100,100}}), graphics={
        Ellipse(
          extent={{-85,85},{85,-85}},
          fillColor={0,128,255},
          fillPattern=FillPattern.Sphere,
          pattern=LinePattern.None,
          lineColor={0,0,0}),
        Ellipse(
          extent={{-85,-85},{85,85}},
          pattern=LinePattern.None,
          lineColor={135,135,135},
          fillColor={255,255,255},
          fillPattern=FillPattern.Sphere,
          startAngle=0,
          endAngle=180),
        Text(
          extent={{-151,134},{149,94}},
          textColor={0,0,255},
          textString="%name",
          visible=DynamicSelect(true,showName))}),
                                     Diagram(coordinateSystem(
          preserveAspectRatio=true, extent={{-100,-100},{100,100}})),
    Documentation(info="<html>
<p>Liquid tank under a cover gas, with both ports at its bottom. <code>ExpansionTank_1Port</code> has one port, and <code>DumpTank</code> is filled at the liquid surface.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The cover gas is not modeled: a rising level does not compress it, and <code>p_surface</code> keeps the value it is given.</li>
<li>The tank has no height: the level can rise without end. A tank that runs empty stops the run with a message. With <code>V0</code> above zero that is at a level below zero.</li>
<li>The balance of the trace substances is steady only when both <code>traceDynamics</code> and <code>massDynamics</code> are <code>SteadyState</code>. A tank whose mass can change stores them also with <code>traceDynamics=SteadyState</code>.</li>
</ul>
<h4>Use</h4>
<p>With <code>massDynamics=SteadyState</code> the tank holds its level and its temperature at the start values, and with them the pressure at its ports. It does not balance the flows: mass or heat that enters and does not leave is lost, with a warning. Use another <code>massDynamics</code> to follow them. The mass fractions, and with <code>traceDynamics=SteadyState</code> the trace substances, are those of the mixture of the inflows, also for a mass that the tank takes up or adds. Without inflow the tank has its start values <code>X_start</code> and <code>C_start</code>: set them where a loop can come to rest.</p>
<p>When a port connects directly to a component that holds a pressure (a volume, or a pipe end that exposes its state), that pressure ties the tank's level and temperature to it, and a tool keeps only some of them as states. With a free start (<code>massDynamics=DynamicFreeInitial</code>), the tank may then start from the other component's start pressure instead of its own start values. Start the tank with <code>massDynamics=FixedInitial</code> and that component with <code>massDynamics=DynamicFreeInitial</code>, or join the two through a flow resistance.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/Volumes/ExpansionTank.html\">Tanks with a liquid level</a> (web page).</p>
</html>"));
end ExpansionTank;
