within TRANSFORM.Fluid.TraceComponents;
model TraceSeparator "Separator model that moves trace substances to a carrier fluid"
  replaceable package Medium =
    Modelica.Media.Interfaces.PartialMedium "Medium the substances are removed from" annotation (
      choicesAllMatching=true);
  replaceable package Medium_carrier =
    Modelica.Media.Interfaces.PartialMedium "Medium of the carrier fluid" annotation (
      choicesAllMatching=true);
  // No limits of m_flow: a tool may take them as a fact and leave a reversed flow out of the mixing
  Interfaces.FluidPort_Flow port_a(redeclare package Medium = Medium) "Fluid port a (design inlet)"
    annotation (Placement(transformation(extent={{-110,50},{-90,70}}),
        iconTransformation(extent={{-110,50},{-90,70}})));
  Interfaces.FluidPort_Flow port_b(redeclare package Medium = Medium) "Fluid port b (design outlet)"
    annotation (Placement(transformation(extent={{90,50},{110,70}}),
        iconTransformation(extent={{90,50},{110,70}})));
  Interfaces.FluidPort_Flow port_a_carrier(redeclare package Medium =
        Medium_carrier) "Carrier fluid inlet"
    annotation (Placement(transformation(extent={{-110,-70},{-90,-50}}),
        iconTransformation(extent={{-110,-70},{-90,-50}})));
  Interfaces.FluidPort_Flow port_b_carrier(redeclare package Medium =
        Medium_carrier) "Carrier fluid outlet, with the separated substances"
    annotation (Placement(transformation(extent={{90,-70},{110,-50}}),
        iconTransformation(extent={{90,-70},{110,-50}})));
  parameter Boolean use_port_sepFluid=true
    "= false without port_sepFluid: no fluid is separated" annotation (Evaluate=true, HideResult=true, choices(checkBox=true));
  Interfaces.FluidPort_Flow port_sepFluid(redeclare package Medium = Medium,
      m_flow=-m_flow_sep,
      h_outflow=port_b.h_outflow,
      Xi_outflow=port_b.Xi_outflow,
      C_outflow=port_b.C_outflow) if use_port_sepFluid "Outlet of the fluid given by m_flow_sepFluid"
    annotation (Placement(transformation(extent={{90,-10},{110,10}}),
        iconTransformation(extent={{90,-10},{110,10}})));
  parameter Integer iSep[:]={2,3}
    "Indices of the separated substances in Medium";
  final parameter Integer nSep=size(iSep, 1) "# of substances separated";
  parameter Integer iCar[nSep]={i for i in 1:nSep}
    "Indices of the separated substances in Medium_carrier";
  input SItf.NonDim[nSep] eta=fill(1, nSep) "Fraction of each separated substance removed"
    annotation (Dialog(group="Inputs"));
  input SI.MassFlowRate m_flow_sepFluid=0
    "Mass flow rate of fluid leaving at port_sepFluid"
    annotation (Dialog(group="Inputs", enable=use_port_sepFluid));
  parameter SI.MassFlowRate m_flow_small_carrier(min=Modelica.Constants.eps)=1e-9
    "Carrier flow below which less goes over, down to nothing at rest"
    annotation (Dialog(tab="Advanced"));
  SItf.NonDim share_carrier=smooth(1, noEvent(if x_carrier >= 1 then 1.0 elseif x_carrier > 0 then x_carrier^2*(3 - 2*x_carrier) else 0.0))
    "Share of eta that goes over: 1 with carrier flow, 0 at rest";
  SItf.NonDim[Medium.nC] eta_sep=TRANSFORM.Math.replaceArrayValues(
      zeros(Medium.nC),
      iSep,
      share_carrier*eta) "Fraction removed of every trace substance in Medium";
  SItf.NonDim[Medium.nC] eta_notSep=TRANSFORM.Math.replaceArrayValues(
      fill(1, Medium.nC),
      iSep,
      fill(1, nSep) - share_carrier*eta) "Fraction kept of every trace substance in Medium";
  SItf.ExtraPropertyFlowRate[Medium.nC] mC_flows
    "Flow rate of substances before separation";
  SItf.ExtraPropertyFlowRate[Medium.nC] mC_flows_sep "Flow rate of substances separated";
   SItf.ExtraPropertyFlowRate[Medium.nC] mC_flows_notSep
     "Flow rate of substances not separated";
  SItf.ExtraProperty[Medium.nC] Cs_notSep
     "Concentration of substances after separation";
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
protected
  SItf.ExtraProperty[Medium_carrier.nC] Cs_in_carrier=inStream(port_a_carrier.C_outflow)
    "Trace substances flowing in at port_a_carrier";
  SI.MassFlowRate m_flow_sep=if use_port_sepFluid then m_flow_sepFluid else 0 "Flow that leaves at port_sepFluid";
  SItf.ExtraPropertyFlowRate[Medium.nC] mC_flows_in "Flow rate of substances that enters at port_a, nothing with a reversed flow";
  SItf.NonDim x_carrier=port_a_carrier.m_flow/m_flow_small_carrier;
  Real share_per_flow(unit="s/kg")=smooth(0, noEvent(if x_carrier >= 1 then 1/max(port_a_carrier.m_flow, m_flow_small_carrier) elseif x_carrier > 0 then x_carrier*(3 - 2*x_carrier)/m_flow_small_carrier else 0.0))
    "share_carrier/port_a_carrier.m_flow, without 0/0 at rest";
equation
  assert(min(eta) >= -1e-6 and max(eta) <= 1 + 1e-6, "Each fraction eta that the separator removes must be between 0 and 1");
  assert(noEvent(port_a.m_flow >= -1e-9 and port_a_carrier.m_flow >= -1e-9), "The flow of a fluid through the separator is reversed. It only separates for flow from port_a to port_b and from port_a_carrier to port_b_carrier",
    AssertionLevel.warning);
  assert(noEvent(m_flow_sep >= -1e-9 and m_flow_sep <= max(port_a.m_flow, 0) + 1e-9), "m_flow_sepFluid is larger than the flow into port_a, so that fluid is drawn in through port_b, or negative",
    AssertionLevel.warning);
  for i in 1:nSep loop
    assert(sum(if iSep[j] == iSep[i] then 1 else 0 for j in 1:nSep) == 1, "Each trace substance may stand only once in iSep");
    assert(iCar[i] >= 1 and iCar[i] <= Medium_carrier.nC, "Each entry of iCar must be the index of a trace substance of Medium_carrier");
  end for;
  // Equations, not an algorithm: OpenModelica gave the result of an algorithm several output steps late.
  for k in 1:Medium_carrier.nC loop
    port_b_carrier.C_outflow[k] = Cs_in_carrier[k] + share_per_flow*sum(if iCar[i] == k then eta[i]*mC_flows_in[iSep[i]] else 0 for i in 1:nSep);
  end for;
  mC_flows = port_a.m_flow*actualStream(port_a.C_outflow);
  mC_flows_in = noEvent(max(port_a.m_flow, 0))*inStream(port_a.C_outflow);
  mC_flows_sep = eta_sep .* mC_flows_in;
  mC_flows_notSep + mC_flows_sep = mC_flows;
  // From the concentration, not from the flow rates: with these it would be 0/0 without flow.
  Cs_notSep = eta_notSep .* inStream(port_a.C_outflow);
  port_a.p = port_b.p;
  port_a_carrier.p = port_b_carrier.p;
  port_a.m_flow + port_b.m_flow = m_flow_sep;
  port_a_carrier.m_flow + port_b_carrier.m_flow = 0;
  port_a.h_outflow = inStream(port_b.h_outflow);
  port_b.h_outflow = inStream(port_a.h_outflow);
  port_a.Xi_outflow = inStream(port_b.Xi_outflow);
  port_b.Xi_outflow = inStream(port_a.Xi_outflow);
  port_a.C_outflow = inStream(port_b.C_outflow);
  port_b.C_outflow = Cs_notSep;
  port_a_carrier.h_outflow = inStream(port_b_carrier.h_outflow);
  port_b_carrier.h_outflow = inStream(port_a_carrier.h_outflow);
  port_a_carrier.Xi_outflow = inStream(port_b_carrier.Xi_outflow);
  port_b_carrier.Xi_outflow = inStream(port_a_carrier.Xi_outflow);
  port_a_carrier.C_outflow = inStream(port_b_carrier.C_outflow);
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-100,100},{100,-100}},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          pattern=LinePattern.None),
        Text(
          extent={{-149,132},{151,92}},
          textColor={0,0,255},
          textString="%name",
          visible=DynamicSelect(true,showName)),
        Polygon(
          points={{-90,80},{-90,80}},
          pattern=LinePattern.None,
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-90,-48},{-60,-48},{-40,0},{40,0},{60,-48},{90,-48},{90,-70},
              {52,-70},{30,-20},{-30,-20},{-50,-70},{-90,-70},{-90,-48}},
          lineColor={0,0,0},
          pattern=LinePattern.None,
          fillColor={244,125,35},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-90,48},{-60,48},{-40,0},{40,0},{60,48},{90,48},{90,70},{52,70},
              {30,20},{-30,20},{-50,70},{-90,70},{-90,48}},
          lineColor={0,0,0},
          pattern=LinePattern.None,
          fillColor={0,110,220},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{90,10},{90,-10},{76,-10},{54,-34},{46,-16},{70,10},{90,10}},
          lineColor={0,0,0},
          pattern=LinePattern.None,
          fillColor={0,110,220},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-10,-34},{-2,-50},{-10,-34}},
          lineColor={0,0,0},
          pattern=LinePattern.None,
          fillColor={0,110,220},
          fillPattern=FillPattern.Solid),
        Polygon(
          points={{-4,26},{0,26},{0,-14},{8,-14},{-2,-34},{-12,-14},{-4,-14},{
              -4,26}},
          lineColor={0,0,0},
          pattern=LinePattern.None,
          fillColor={0,202,0},
          fillPattern=FillPattern.Solid)}),                      Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Moves trace substances from one fluid to a carrier fluid, such as a gas that strips them. The fraction <code>eta</code> of each substance listed in <code>iSep</code> goes over and arrives as the substance of <code>Medium_carrier</code> at the same position in <code>iCar</code>. Several substances may go to the same one of the carrier: their flows are added. The two fluids exchange no heat.</p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>m_flow_sepFluid</code> is fluid that leaves through <code>port_sepFluid</code>, not into the carrier, with the composition of the fluid after the separation. Without separated fluid set <code>use_port_sepFluid = false</code>: a port that is shown must be connected.</li>
<li>Keep <code>m_flow_sepFluid</code> between zero and the flow that enters at <code>port_a</code>. Outside this range a warning is given.</li>
<li>It only separates while both fluids flow in the design direction. When one is reversed, with a warning, or at rest, nothing goes over and each fluid keeps its substances.</li>
<li>From the carrier flow <code>m_flow_small_carrier</code> on, the full fraction <code>eta</code> goes over. Below it the share <code>x&sup2;(3 - 2x)</code> of <code>eta</code> does, with <code>x = port_a_carrier.m_flow/m_flow_small_carrier</code>, so that the transfer ends smoothly. What leaves the first fluid always arrives in the carrier. A very small carrier flow holds the substances at a very high concentration; a larger <code>m_flow_small_carrier</code> limits it.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/TraceComponents/TraceSeparator.html\">Separators for trace substances</a> (web page).</p>
</html>"));
end TraceSeparator;
