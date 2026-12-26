within TRANSFORM.Fluid.Volumes;
model IdealCondenser "Ideal condenser model at a fixed pressure"
  import Modelica.Fluid.Types.Dynamics;
  extends BaseClasses.Icon_TwoVolume;
  outer Modelica.Fluid.System system "System properties";
  replaceable package Medium = Modelica.Media.Water.StandardWater constrainedby Modelica.Media.Interfaces.PartialMedium
                                            "Medium in component" annotation(choicesAllMatching=true);
  Interfaces.FluidPort_State            port_a(redeclare package Medium =
        Medium) "Steam port" annotation (Placement(transformation(extent={{-90,80},
            {-50,120}},
          rotation=0), iconTransformation(extent={{-80,60},{-60,80}})));
  Interfaces.FluidPort_State            port_b(redeclare package Medium =
        Medium) "Condensed liquid port" annotation (Placement(transformation(extent={{-20,-120},{20,-80}},
          rotation=0), iconTransformation(extent={{-10,-90},{10,-70}})));
  /* Parameters */
  parameter SI.Pressure p "Condenser operating pressure";
  parameter SI.Volume V_total=10
    "Total volume (liquid + vapor)";
  /* Assumptions */
  parameter Dynamics massDynamics=system.massDynamics
    "Formulation of mass balance"
    annotation(Evaluate=true, Dialog(tab = "Assumptions", group="Dynamics"));
  /* Initialziation */
  parameter SI.Volume V_liquid_start=0.15*V_total
    "Start value of the liquid volume"  annotation(Dialog(tab="Initialization"));
  parameter TRANSFORM.Units.ExtraProperty C_start[Medium.nC]=fill(0, Medium.nC)
    "Start value of the trace substances, mass-specific" annotation(Dialog(tab="Initialization", enable=Medium.nC > 0));
  parameter Boolean set_m_flow = false "= true to drain what enters, false to set port_b.p = p" annotation(Dialog(tab="Advanced"));
  //Variables
  Medium.SaturationProperties sat "Saturation properties";
  Medium.SpecificEnthalpy h_fsat = Medium.bubbleEnthalpy(sat) "Specific enthalpy of saturated liquid";
  Medium.SpecificEnthalpy h_gsat = Medium.dewEnthalpy(sat) "Specific enthalpy of saturated vapor";
  SI.Density rho_fsat = Medium.bubbleDensity(sat) "Density of saturated liquid";
  SI.Density rho_gsat = Medium.dewDensity(sat) "Density of saturated steam";
  SI.Mass m_total "Total mass, steam+liquid";
  SI.Mass m_liquid "Liquid mass";
  SI.Mass m_vapor "Steam mass";
  // The state: a tool that takes the mass or the energy instead has no start value for it
  SI.Volume V_liquid(start=V_liquid_start, stateSelect=StateSelect.prefer) "Liquid volume";
  SI.Volume V_vapor "Steam volume";
  SI.Energy E "Internal energy";
  TRANSFORM.Units.ExtraProperty C[Medium.nC](nominal={min(1, Medium.C_nominal[j]) for j in 1:Medium.nC}, each stateSelect=StateSelect.prefer, start=C_start)
    "Trace substances, mass-specific, the same in liquid and vapor";
  SI.Power Q_total "Heat flow rate into the fluid (negative when condensing)";
initial equation
  // der(m_total) = 0 would only say that the flows balance at the start: at a given pressure the amount of liquid is in no equation.
  // SteadyStateInitial therefore starts at V_liquid_start too.
  if massDynamics == Dynamics.FixedInitial or massDynamics == Dynamics.SteadyStateInitial then
    V_liquid = V_liquid_start;
    C = C_start;
  end if;
equation
  assert(V_liquid < V_total, "Liquid volume has exceed the total condenser volume.");
  assert(V_liquid > -1e-6*V_total, "The condenser is empty: more liquid was drained than there was.");
  assert(set_m_flow or massDynamics <> Dynamics.SteadyState,
    "A steady mass balance needs set_m_flow = true. With set_m_flow = false the amount of liquid still changes with the flows.", AssertionLevel.warning);
  sat.psat = p;
  sat.Tsat = Medium.saturationTemperature(p);
  m_liquid = V_liquid*rho_fsat;
  m_vapor = V_vapor*rho_gsat;
  V_total = V_vapor + V_liquid;
  m_total = m_liquid + m_vapor;
  E = m_liquid*h_fsat + m_vapor*h_gsat - p*V_total;
  //Energy and Mass Balances
  der(m_total) = port_a.m_flow + port_b.m_flow;
  der(E) = port_a.m_flow*actualStream(port_a.h_outflow) + port_b.m_flow*actualStream(port_b.h_outflow) + Q_total;
  // Trace substances: der(m_total*C) = flow rates, with C as the state
  m_total*der(C) + C*der(m_total) = port_a.m_flow*actualStream(port_a.C_outflow) + port_b.m_flow*actualStream(port_b.C_outflow);
  // Boundary Conditions
  port_a.p = p;
  if set_m_flow then
    port_b.m_flow = -port_a.m_flow;
  else
    port_b.p = p;
  end if;
  port_a.h_outflow = h_gsat;
  port_b.h_outflow = h_fsat;
  port_a.C_outflow = C;
  port_b.C_outflow = C;
  annotation (defaultComponentName="condenser",
    Icon(graphics={
        Polygon(
          points={{-166,78},{-166,78}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Line(
          points={{100,40},{-59.1953,40},{-64,40},{-68,36},{-70,30},{-68,24},{
              -64,20},{-60,20},{58,20},{64,20},{68,16},{70,10},{68,4},{64,0},{
              58,0},{-58,0},{-64,0},{-68,-4},{-70,-10},{-68,-16},{-64,-20},{-58,
              -20},{100,-20}},
          color={0,0,0},
          smooth=Smooth.Bezier),
        Polygon(
          points={{10,40},{16,38},{20,36},{20,34},{22,36},{26,38},{32,38},{34,
              38},{36,40},{10,40}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{22,32},{20,28}},
          lineColor={0,0,0},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-60,20},{-54,18},{-50,16},{-50,14},{-48,16},{-44,18},{-38,18},
              {-36,18},{-34,20},{-60,20}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-48,12},{-50,8}},
          lineColor={0,0,0},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{4,0},{10,-2},{14,-4},{14,-6},{16,-4},{20,-2},{26,-2},{28,-2},
              {30,0},{4,0}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{14,-8},{12,-12}},
          lineColor={0,0,0},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-66,-20},{-60,-22},{-56,-24},{-56,-26},{-54,-24},{-50,-22},{
              -44,-22},{-42,-22},{-40,-20},{-66,-20}},
          lineColor={0,0,0},
          smooth=Smooth.Bezier,
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Ellipse(
          extent={{-56,-28},{-58,-32}},
          lineColor={0,0,0},
          fillColor={85,170,255},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{0,62},{88,50}},
          textColor={0,0,0},
          textString="IDEAL"),
        Ellipse(
          extent={{8,30},{-8,-30}},
          lineColor={0,0,0},
          fillColor={0,122,236},
          fillPattern=FillPattern.Solid,
          origin={0,-80},
          rotation=90,
          visible=set_m_flow)}),
    Documentation(revisions="<html>
</html>", info="<html>
<p>Condenser that stays at the pressure <code>p</code> and turns the steam that enters at <code>port_a</code> into saturated liquid at <code>port_b</code>, whatever heat flow that takes. That heat flow rate is <code>Q_total</code>, which is negative when heat is removed; it is not passed to any port. The vapor in the vessel is saturated; steam that enters superheated gives off its superheat at once. <code>Condenser</code> has coolant tubes and computes its pressure.</p>
<h4>Use</h4>
<ul>
<li>With <code>set_m_flow=false</code>, <code>port_b</code> is at the pressure <code>p</code> and what is connected to it sets the flow, for example a pump. With <code>true</code> the drain takes what enters, and what is connected to it has to hold a pressure.</li>
<li>The height of the liquid does not add to the pressure at <code>port_b</code>.</li>
<li>With <code>set_m_flow=true</code> what enters is drained and the amount of liquid stays. With <code>set_m_flow=false</code> it follows from the flows, also with <code>massDynamics=SteadyState</code>. <code>SteadyStateInitial</code> starts at <code>V_liquid_start</code>, as <code>FixedInitial</code> does. The run stops when the vessel is full or more is drained than it holds.</li>
<li>Trace substances are mixed evenly over the liquid and the vapor.</li>
<li>The default of <code>massDynamics</code> comes from a <code>Modelica.Fluid.System</code> named <code>system</code>, not from <code>systemTF</code>.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/Volumes/IdealCondenser.html\">Condenser at a given pressure</a> (web page).</p>
</html>"));
end IdealCondenser;
