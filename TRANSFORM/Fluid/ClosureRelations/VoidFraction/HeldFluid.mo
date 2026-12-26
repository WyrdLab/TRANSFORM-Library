within TRANSFORM.Fluid.ClosureRelations.VoidFraction;
model HeldFluid "Mass and energy held in volumes where vapor and liquid move at different speeds"
  replaceable package Medium = Modelica.Media.Water.StandardWater
    constrainedby Modelica.Media.Interfaces.PartialTwoPhaseMedium "Medium properties" annotation (choicesAllMatching=true);
  replaceable model VoidFraction = Homogeneous_wSlipVelocity constrainedby PartialVoidFraction "Void fraction"
    annotation (choicesAllMatching=true);
  parameter Integer n(min=1) = 1 "# of volumes";
  input SI.Pressure ps[n] "Pressure" annotation (Dialog(group="Inputs"));
  input SI.SpecificEnthalpy hs[n] "Enthalpy of the flowing mixture" annotation (Dialog(group="Inputs"));
  input SI.Density ds[n] "Density that the medium gives for ps and hs" annotation (Dialog(group="Inputs"));
  Modelica.Blocks.Interfaces.RealOutput ds_slip[n](each unit="kg/m3") "Density of the held fluid less ds"
    annotation (Placement(transformation(extent={{100,30},{120,50}})));
  Modelica.Blocks.Interfaces.RealOutput us_slip[n](each unit="J/m3")
    "Internal energy per volume of the held fluid less that of the same mass of the flowing mixture"
    annotation (Placement(transformation(extent={{100,-50},{120,-30}})));
  VoidFraction voidFraction[n](x_abs=xs, rho_p=rhos_l, rho_s=rhos_v) annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  SI.QualityFactor xs[n]={noEvent(if ps[i] < Medium.fluidConstants[1].criticalPressure then max(0.0, min(1.0, (hs[i] - hs_l[i])/max(hs_v[i] - hs_l[i], 1e-6)))
       else 1.0) for i in 1:n} "Share of the vapor in the mass flow";
  SItf.VoidFraction alphasV_hom[n]={rhos_l[i]*xs[i]/(rhos_v[i]*(1 - xs[i]) + rhos_l[i]*xs[i]) for i in 1:n} "Void fraction without slip";
protected
  // The states of a volume are pressure and enthalpy: these properties need derivatives that every tool finds
  function rho_l_p "Density of the saturated liquid from the pressure"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    output SI.Density y;
  algorithm
    y := Medium.bubbleDensity(Medium.setSat_p(p));
    annotation (derivative=rho_l_p_der);
  end rho_l_p;
  function rho_l_p_der "Time derivative of rho_l_p"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    input Real p_der;
    output Real y_der;
  algorithm
    y_der := Medium.dBubbleDensity_dPressure(Medium.setSat_p(p))*p_der;
  end rho_l_p_der;
  function rho_v_p "Density of the saturated vapor from the pressure"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    output SI.Density y;
  algorithm
    y := Medium.dewDensity(Medium.setSat_p(p));
    annotation (derivative=rho_v_p_der);
  end rho_v_p;
  function rho_v_p_der "Time derivative of rho_v_p"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    input Real p_der;
    output Real y_der;
  algorithm
    y_der := Medium.dDewDensity_dPressure(Medium.setSat_p(p))*p_der;
  end rho_v_p_der;
  function h_l_p "Enthalpy of the saturated liquid from the pressure"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    output SI.SpecificEnthalpy y;
  algorithm
    y := Medium.bubbleEnthalpy(Medium.setSat_p(p));
    annotation (derivative=h_l_p_der);
  end h_l_p;
  function h_l_p_der "Time derivative of h_l_p"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    input Real p_der;
    output Real y_der;
  algorithm
    y_der := Medium.dBubbleEnthalpy_dPressure(Medium.setSat_p(p))*p_der;
  end h_l_p_der;
  function h_v_p "Enthalpy of the saturated vapor from the pressure"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    output SI.SpecificEnthalpy y;
  algorithm
    y := Medium.dewEnthalpy(Medium.setSat_p(p));
    annotation (derivative=h_v_p_der);
  end h_v_p;
  function h_v_p_der "Time derivative of h_v_p"
    extends Modelica.Icons.Function;
    input SI.Pressure p;
    input Real p_der;
    output Real y_der;
  algorithm
    y_der := Medium.dDewEnthalpy_dPressure(Medium.setSat_p(p))*p_der;
  end h_v_p_der;
  SI.SpecificInternalEnergy us[n]={hs[i] - ps[i]/ds[i] for i in 1:n} "Internal energy of the flowing mixture";
  SI.Density rhos_l[n]={rho_l_p(ps[i]) for i in 1:n};
  SI.Density rhos_v[n]={rho_v_p(ps[i]) for i in 1:n};
  SI.SpecificEnthalpy hs_l[n]={h_l_p(ps[i]) for i in 1:n};
  SI.SpecificEnthalpy hs_v[n]={h_v_p(ps[i]) for i in 1:n};
equation
  for i in 1:n loop
    ds_slip[i] = (alphasV_hom[i] - voidFraction[i].alphaV)*(rhos_l[i] - rhos_v[i]);
    us_slip[i] = (alphasV_hom[i] - voidFraction[i].alphaV)*(rhos_l[i]*(hs_l[i] - us[i]) - rhos_v[i]*(hs_v[i] - us[i]));
  end for;
  annotation (defaultComponentName="heldFluid", Icon(coordinateSystem(preserveAspectRatio=false), graphics={Rectangle(extent={{-100,100},{100,-100}}, lineColor={0,0,0}, fillColor={255,255,255}, fillPattern=FillPattern.Solid), Text(extent={{-94,20},{94,-20}}, textColor={0,0,0}, textString="%name")}),
    Documentation(info="<html>
<p>Mass and energy that a volume holds beyond those of a mixture without slip. Vapor that moves faster than the liquid takes less room than its share of the flow, so the volume holds more liquid. A pipe with <code>use_slipMass = true</code> uses it.</p>
<h4>Equations</h4>
<pre>ds_slip = (alphaV_hom - alphaV)*(rho_l - rho_v)
us_slip = (alphaV_hom - alphaV)*(rho_l*(h_l - u) - rho_v*(h_v - u)),  u = h - p/d
m = V*(d + ds_slip)
U = m*u + V*us_slip</pre>
<p><code>alphaV</code> comes from <code>VoidFraction</code>, <code>alphaV_hom</code> is its value for a slip ratio of 1. Liquid and vapor are saturated.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The enthalpy <code>h</code> is that of the flowing mixture, <code>x*h_v + (1 - x)*h_l</code> with the share <code>x</code> of the vapor in the mass flow. With a slip ratio above 1 the held fluid has a lower mean enthalpy.</li>
<li>Without slip, in subcooled liquid and in superheated vapor both results are zero.</li>
<li>The tools differentiate the void fraction with respect to time. A slip ratio that depends on the mass flow rate can therefore fail to translate, or make it a state.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/VoidFraction/HeldFluid.html\">Void fraction</a> (web page).</p>
</html>"));
end HeldFluid;
