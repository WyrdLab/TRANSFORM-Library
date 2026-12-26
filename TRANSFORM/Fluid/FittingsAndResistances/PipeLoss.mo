within TRANSFORM.Fluid.FittingsAndResistances;
model PipeLoss "Pipe pressure loss model without a fluid volume"
  extends TRANSFORM.Icons.UnderConstruction;
  // With a static head the sign of dp is not that of the flow
  extends TRANSFORM.Fluid.FittingsAndResistances.BaseClasses.PartialResistancenew(
    x_flow=m_flow, x_flow_smooth=m_flow_blend);
  outer TRANSFORM.Fluid.SystemTF systemTF "System properties";
  //   parameter Boolean use_Dimension=true
  //     "=true to specify characteristic dimension else cross-sectional area and wetted perimeter"
  //     annotation (Evaluate=true);
  //
  //   input SI.Length dimension=0.01
  //     "Characteristic dimension (e.g., hydraulic diameter) at {port_a,port_b}"
  //     annotation (Dialog(group="Inputs", enable=use_Dimension));
  //   input SI.Area crossArea=0.25*Modelica.Constants.pi*dimension*dimension
  //     "Cross sectional area at {port_a,port_b}"
  //     annotation (Dialog(group="Inputs", enable=not use_Dimension));
  //   input SI.Length perimeter=Modelica.Constants.pi*dimension
  //     "Wetted perimeter at {port_a,port_b}"
  //     annotation (Dialog(group="Inputs", enable=not use_Dimension));
  //   input SI.Length dlength=1.0 "Pipe length"
  //     annotation (Dialog(group="Inputs"));
  //   input SI.Length dheight=0 "Height change (port_b - port_a)"
  //     annotation (Dialog(group="Inputs"));
  // input SI.Height roughness=2.5e-5 "Average height of surface asperities"
  //   annotation (Dialog(group="Inputs"));
  replaceable model Geometry =
      TRANSFORM.Fluid.ClosureRelations.Geometry.Models.PipeLossResistance.Circle
    constrainedby TRANSFORM.Fluid.ClosureRelations.Geometry.Models.PipeLossResistance.PartialGeometry
    "Cross section, length, height change and roughness" annotation (choicesAllMatching=true);
  Geometry geometry "Shape and dimensions" annotation (Placement(transformation(extent={{-96,84},{-84,96}})));
  input SI.Acceleration g_n=systemTF.g_n "Gravitational acceleration"
    annotation (Dialog(group="Inputs"));
  input SItf.NonDim K_ab=0 "Minor loss coefficient. Flow in direction a -> b"
    annotation (Dialog(group="Inputs"));
  input SItf.NonDim K_ba=0 "Minor loss coefficient. Flow in direction b -> a"
    annotation (Dialog(group="Inputs"));
  input SItf.NonDim CFs[2]={1.0,1.0}
    "Frictional loss correction factors: {Laminar, Turbulent}"
    annotation (Dialog(group="Inputs"));
  SI.ReynoldsNumber Re "Reynolds number";
  SItf.NonDim K "Minor loss coefficient";
  SI.Velocity v_a "Velocity at port_a";
  SI.Velocity v_b "Velocity at port_b";
  Real fRe2_lam "Laminar friction factor*Re^2";
  Real fRe2_turb "Turbulent friction factor*Re^2";
  Real fRe2 "Friction factor*Re^2";
  SI.PressureDifference dp_K "Minor pressure loss";
  SI.PressureDifference dp_f "Friction pressure loss";
  SI.PressureDifference dp_g "Static head of the fluid in the pipe";
  SI.Density db=Medium.density(state_b) "Density at port_b";
  SI.Density da=Medium.density(state_a) "Density at port_a";
  SI.MassFlowRate m_flow_blend "Mass flow rate below which the two port states are blended";
protected
  // At zero flow the static head jumps from one fluid to the other. The width of the blend is a share of the
  // flow whose losses are as large as this jump, so that it fits narrow and wide pipes. With the denser fluid
  // on top there are two flows for one pressure difference, and the width has to be small
  constant Real share=0.003 "Width of the blend as a share of that flow";
  constant Real G_min(unit="kg/(m2.s)")=1e-3 "Smallest width of the blend, per flow area";
  SI.Density d_mean=0.5*(da + db);
  SI.PressureDifference dp_jump=noEvent(max(g_n*geometry.dheight*(da - db), 0)) "Jump of the static head with the lighter fluid on top";
  SI.MassFlowRate m_flow_lam=noEvent(if dp_jump > 0 then dp_jump*d_mean*geometry.crossArea*geometry.dimension^2/(
    16*max(geometry.dlength, Modelica.Constants.eps)*(Medium.dynamicViscosity(state_a) + Medium.dynamicViscosity(state_b))) else 0) "Laminar flow with this loss";
  SI.MassFlowRate m_flow_turb=geometry.crossArea*sqrt(2*d_mean*dp_jump/noEvent(max(0.02*geometry.dlength/geometry.dimension +
    max(abs(K_ab), abs(K_ba)), 1))) "Turbulent flow with this loss, for a friction factor of 0.02 and at least one velocity head";
equation
  m_flow_blend = geometry.crossArea*G_min + share*noEvent(min(m_flow_lam, m_flow_turb));
  Re = abs(m_flow)*geometry.dimension/(geometry.crossArea*Medium.dynamicViscosity(state));
  K = noEvent(if m_flow >= 0 then K_ab else -K_ba);
  dp = dp_f + dp_K + dp_g;
  dp_K = K*m_flow^2/(2*Medium.density(state)*geometry.crossArea^2);
  fRe2_lam = CFs[1]*geometry.ks[1]*
    TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.TubesAndConduits.SinglePhase.fRe2_Laminar_Local_Developed_Circular(
    Re);
  fRe2_turb = CFs[2]*geometry.ks[2]*
    TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.TubesAndConduits.SinglePhase.fRe2_Turbulent_Local_Developed_SwameeJain(
    Re,
    geometry.dimension,
    geometry.roughness);
  fRe2 = TRANSFORM.Math.spliceTanh(
    fRe2_turb,
    fRe2_lam,
    Re - Re_center,
    Re_width);
  dp_f = 0.5*fRe2*geometry.dlength*Medium.dynamicViscosity(state)^2/(geometry.dimension*
    geometry.dimension*geometry.dimension*Medium.density(state))*noEvent(if m_flow >= 0 then +1 else -1);
  dp_g = g_n*geometry.dheight*Medium.density(state);
  v_a = abs(m_flow)/(Medium.density(state)*geometry.crossArea);
  v_b = abs(m_flow)/(Medium.density(state)*geometry.crossArea);
  annotation (Documentation(info="<html>
<p><b>Under construction.</b> This class is still being developed: any release may change, move or remove it without a deprecation period.</p>
<p>Friction, the loss of fittings and the static head of a straight pipe with a constant cross section, without a fluid volume. The section and the length are set in <code>Geometry</code>.</p>
<h4>Equations</h4>
<p><code>port_a.p - port_b.p = dp_f + dp_K + dp_g</code></p>
<ul>
<li><code>dp_f</code>: friction, with the factor of a round pipe (laminar below <code>Re_lam</code>, Swamee-Jain above <code>Re_turb</code>, blended between), times the factor of the shape and <code>CFs</code>.</li>
<li><code>dp_K = K*m_flow^2/(2*d*A^2)</code> with the sign of the flow: <code>K_ab</code> forward, <code>K_ba</code> backward.</li>
<li><code>dp_g = g_n*dheight*d</code>: static head, with the density <code>d</code> of the arriving fluid and the rise <code>dheight</code> of the pipe from <code>port_a</code> to <code>port_b</code>, from the length and the angle of <code>Geometry</code> or given there.</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>With the lighter fluid on top, near zero flow, <code>d</code> goes over from one density to the other. This happens below <code>m_flow_blend</code>: about 0.3 % of the flow whose losses are as large as the difference between the static heads of the two arriving fluids, plus 0.001 kg/s for each m2 of flow area.</li>
<li>With the denser fluid on top, a pressure difference between the two static heads can drive a flow in either direction.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/FittingsAndResistances/PipeLoss.html\">Pipe friction without a volume</a> (web page).</p>
</html>"), Icon(coordinateSystem(preserveAspectRatio=false), graphics={
        Rectangle(
          extent={{-60,40},{60,-40}},
          lineColor={0,0,0},
          fillPattern=FillPattern.HorizontalCylinder,
          fillColor={0,127,255}), Line(points={{-70,0},{-42,0},{-36,18},{-24,
              -18},{-12,18},{0,-18},{12,18},{24,-18},{36,18},{42,0},{70,0}},
            color={0,0,0})}),                                    Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end PipeLoss;
