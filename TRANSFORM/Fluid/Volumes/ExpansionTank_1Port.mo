within TRANSFORM.Fluid.Volumes;
model ExpansionTank_1Port "Tank with a liquid level and one port at or below its bottom"
   extends TRANSFORM.Fluid.Interfaces.Records.Medium_fluid;
  outer TRANSFORM.Fluid.SystemTF systemTF "System properties";
//    package Medium = TRANSFORM.Media.Fluids.FLiBe.LinearFLiBe_pT (extraPropertiesNames={"CO2"},
//          C_nominal={1.519E-1});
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
  Medium.SpecificEnthalpy h(start=h_start, stateSelect=StateSelect.prefer)
    "Liquid specific enthalpy";
  Medium.AbsolutePressure p(start=p_start + Medium.density(state_start)*g_n_start*level_start) "Bottom pressure";
  SI.Mass mXi[Medium.nXi](start=m_start*X_start[1:Medium.nXi]) "Species mass";
  SItf.ExtraPropertyExtrinsic mC[Medium.nC] "Trace substance extrinsic value";
  SI.MassFraction Xi[Medium.nXi](each stateSelect=StateSelect.prefer, start=X_start[1:Medium.nXi])
    "Structurally independent mass fractions";
  SItf.ExtraProperty C[Medium.nC](nominal={min(1, Medium.C_nominal[j]) for j in 1:Medium.nC}, each stateSelect=StateSelect.prefer, start=C_start)
    "Trace substance mass-specific value";
  // Species Balance
  SI.MassFlowRate mXib[Medium.nXi]
    "Net species mass flow rates into the tank";
  // Trace Balance
  SItf.ExtraPropertyFlowRate mCb[Medium.nC]
    "Net trace substance flow rates into the tank";
  TRANSFORM.Fluid.Interfaces.FluidPort_State port(
    redeclare package Medium = Medium,
    m_flow(min=if allowFlowReversal then -Modelica.Constants.inf else 0),
    h_outflow(start=h_start),
    p(start=Medium.density(Medium.setState_phX(
          p_start,
          h_start,
          X_start))*g_n_start*(level_start + dheight) + p_start))
    "Fluid port below the tank bottom by dheight (design inlet)"
    annotation (Placement(transformation(extent={{-20,-100},{20,-60}}, rotation=
           0), iconTransformation(extent={{-10,-94},{10,-74}})));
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
    annotation (Placement(transformation(extent={{74,-10},{94,10}}),
        iconTransformation(extent={{74,-10},{94,10}})));
  HeatAndMassTransfer.Interfaces.MolePort_State traceMassPort(
    nC=Medium.nC,
    C=C .* Medium.density(state_liquid) ./ MMs,
    n_flow=mC_flow_internal ./ MMs)                                                                                            if use_TraceMassPort "Trace substance port at the liquid concentration"
    annotation (Placement(transformation(extent={{50,-70},{70,-50}}),
        iconTransformation(extent={{50,-68},{70,-48}})));
  // Visualization
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  parameter SI.Length dheight = 0 "Height of the tank bottom above the port";
protected
  // A tool may take m, U and mXi as states instead of level, h and Xi: they need the same start.
  final parameter Medium.ThermodynamicState state_start=Medium.setState_phX(p_start, h_start, X_start) "State of the liquid at the start";
  final parameter SI.Mass m_start=(V0 + A*level_start)*Medium.density(state_start) "Mass at the start";
  SI.HeatFlowRate Q_flow_internal;
  SItf.ExtraPropertyFlowRate mC_flow_internal[Medium.nC];
initial equation
  if massDynamics == Dynamics.FixedInitial then
    if use_T_start then
      h = Medium.specificEnthalpy_pTX(
        p_start,
        T_start,
        X_start);
    else
      h = h_start;
    end if;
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
    // With one port there is no steady through-flow, so the level and the temperature are held.
    assert(noEvent(abs(port.m_flow) <= 1e-6*m and abs(Q_flow_internal + Q_gen) <= 1e-3*m),
      "Flow or heat enters or leaves a tank with one port and massDynamics = SteadyState, which holds the level and the temperature: this mass and energy are lost. Choose another massDynamics.",
      AssertionLevel.warning);
    der(m) = 0;
    der(U) = 0;
  else
    der(m) =port.m_flow;
    // Work of the liquid surface, d*(h - u)*der(V): p*der(V), but with singleState u does not follow p.
    der(U) =port.m_flow*actualStream(port.h_outflow) + Q_flow_internal + Q_gen
      - (if Medium.singleState then Medium.density(state_liquid)*(h -
      Medium.specificInternalEnergy(state_liquid)) else p_surface)*der(V);
  end if;
  // Species Balance
  if massDynamics == Dynamics.SteadyState then
    der(mXi) = zeros(Medium.nXi);
  else
    der(mXi) = mXib;
  end if;
  // Trace Balance. Held only with a held mass: see BaseClasses.PartialVolume
  if traceDynamics == Dynamics.SteadyState and massDynamics == Dynamics.SteadyState then
    for i in 1:Medium.nC loop
      assert(noEvent(abs(mC_gen[i] + mC_flow_internal[i]) <= 1e-6*m*Medium.C_nominal[i]),
        "Trace substances are given to or taken from a tank with one port, massDynamics = SteadyState and traceDynamics = SteadyState, which holds their content: this amount is lost. Choose another traceDynamics.",
        AssertionLevel.warning);
    end for;
    m*der(C) + C*der(m) = zeros(Medium.nC);
  else
    // C is the state: see BaseClasses.PartialVolume
    m*der(C) + C*der(m) = mCb;
  end if;
  for i in 1:Medium.nXi loop
    mXib[i] =port.m_flow*actualStream(port.Xi_outflow[i]);
  end for;
  for i in 1:Medium.nC loop
    mCb[i] =port.m_flow*actualStream(port.C_outflow[i]) + mC_gen[i] + mC_flow_internal[i];
  end for;
  port.h_outflow = h;
  port.p = p + Medium.density(state_liquid)*g_n*dheight;
  for i in 1:Medium.nXi loop
    port.Xi_outflow[i] = Xi[i];
  end for;
  for i in 1:Medium.nC loop
    port.C_outflow[i] = C[i];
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
<p>Liquid tank under a cover gas at pressure <code>p_surface</code>, with one port at its bottom. The port pressure is <code>p_surface</code> plus the liquid head over <code>level + dheight</code>, where <code>dheight</code> is any height between the tank bottom and the port. The limits of <code>ExpansionTank</code>, and what its page says about starting the tank, apply here too.</p>
<h4>Use</h4>
<p><code>massDynamics=SteadyState</code> holds the level, the temperature and the mass fractions at their start values, and with <code>traceDynamics=SteadyState</code> the trace substances too, as nothing flows through a tank with one port. A flow or heat that still enters or leaves is lost, and so are trace substances that <code>mC_gen</code> or <code>traceMassPort</code> give or take, with a warning. A loop that breathes into the tank therefore needs its own concentrations as <code>C_start</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/Volumes/ExpansionTank_1Port.html\">Tanks with a liquid level</a> (web page).</p>
</html>"));
end ExpansionTank_1Port;
