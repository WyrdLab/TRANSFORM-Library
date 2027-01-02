within TRANSFORM.Fluid.Machines;
model Turbine_SinglePhase_Stodola "Single-phase turbine model with Stodola's law"
  extends BaseClasses.PartialTurbine(eta_is=1.0,eta_mech=1.0,SF_eta_is=if use_etaCurve then etaCurve.y[1]/(
      perSpeed*noEvent(max(omega, omega_curve))) else 1);

  parameter Real partialArc_nominal=1 "Nominal partial arc admission fraction";
  parameter SI.MassFlowRate m_flow_nominal=m_flow_start "Nominal mass flow rate";
  // Nominal Inlet Parameters for Kt
  parameter Boolean use_Stodola=true
    "= true to use Stodola's law, false for flow ~ inlet pressure"
    annotation (Dialog(group="Stodola's Law Coefficient"));
  parameter SI.Area Kt_constant=0.01 "User specified flow area coefficient"
    annotation (Dialog(group="Stodola's Law Coefficient", enable=if not
          use_NominalInlet and use_Stodola then true else false));
  parameter Boolean use_NominalInlet=true
    "= true to size Kt at the nominal point, false to use Kt_constant"
    annotation (Dialog(group="Stodola's Law Coefficient", enable=use_Stodola));
  parameter SI.Pressure p_inlet_nominal=p_a_start "Nominal inlet pressure";
  parameter SI.Pressure p_outlet_nominal=p_b_start "Nominal outlet pressure"
    annotation (Dialog(group="Stodola's Law Coefficient", enable=(
          use_NominalInlet and use_Stodola) or use_etaCurve));
  parameter Boolean use_T_nominal=true
    "= true to size Kt from T_nominal, false from d_nominal" annotation (Dialog(group="Stodola's Law Coefficient",
        enable=if use_NominalInlet and use_Stodola then true else false));
  parameter SI.Temperature T_nominal=if use_T_start then T_a_start else
      Medium.temperature_phX(p_inlet_nominal, h_a_start, X_start) "Nominal inlet temperature"
    annotation (Dialog(group="Stodola's Law Coefficient", enable=(
          use_NominalInlet and use_T_nominal and use_Stodola) or use_etaCurve));
  parameter SI.Density d_nominal=d_inlet_T_nominal "Nominal inlet density" annotation (Dialog(group="Stodola's Law Coefficient",
        enable=if use_NominalInlet and not use_T_nominal and use_Stodola then true
           else false));
  final parameter SI.Area Kt(fixed=false) "Flow area coefficient";

  parameter Boolean use_etaCurve=false
    "= true to change the isentropic efficiency with the speed, eta_is is then its nominal value"
    annotation (Evaluate=true, Dialog(group="Efficiency at Other Speeds"));
  parameter Modelica.Units.NonSI.AngularVelocity_rpm N_nominal=0 "Nominal shaft speed"
    annotation (Dialog(group="Efficiency at Other Speeds", enable=use_etaCurve));
  parameter Real table_eta[:,2]=[0, 0; 0.2, 0.36; 0.4, 0.64; 0.6, 0.84; 0.8, 0.96; 1, 1; 1.2, 0.96; 1.4, 0.84;
      1.6, 0.64; 1.8, 0.36; 2, 0]
    "Efficiency over its nominal value, against speed over the root of the ideal enthalpy drop, relative to the nominal point"
    annotation (Dialog(group="Efficiency at Other Speeds", enable=use_etaCurve));

  Modelica.Blocks.Interfaces.RealInput partialArc "Partial arc admission fraction, 1 if not connected" annotation (Placement(
        transformation(extent={{-60,-50},{-40,-30}}, rotation=0),
        iconTransformation(extent={{-60,-50},{-40,-30}})));

Real p_ratio "Outlet to inlet pressure ratio";

  Modelica.Blocks.Tables.CombiTable1Ds etaCurve(table=table_eta, smoothness=Modelica.Blocks.Types.Smoothness.ContinuousDerivative,
    extrapolation=Modelica.Blocks.Types.Extrapolation.HoldLastPoint) "Efficiency against speed";

protected
  // An enthalpy also fixes the density of wet steam, a temperature does not. So h_a_start sets the
  // density, unless the user gives a T_nominal that is not the temperature at h_a_start.
  final parameter SI.Density d_inlet_T_nominal=if use_T_start or abs(T_nominal -
      Medium.temperature_phX(p_inlet_nominal, h_a_start, X_start)) > 0.05 then
      Medium.density(Medium.setState_phX(p_inlet_nominal, Medium.specificEnthalpy_pTX(p_inlet_nominal,
      T_nominal, X_start), X_start)) else Medium.density_phX(
      p_inlet_nominal, h_a_start, X_start) "Inlet density at T_nominal, or at h_a_start";
  final parameter SI.SpecificEnthalpy dh_ideal_nominal(fixed=false) "Nominal ideal enthalpy drop";
  // 1 for a speed that is not set, so that the message below comes and not a division by zero
  final parameter SI.AngularVelocity omega_nominal=if N_nominal > 0 then N_nominal*2*Modelica.Constants.pi/60 else 1
    "Nominal shaft speed";
  // Below it the torque keeps its value down to rest. The curve ends in 0, 0 and needs no larger omega_small
  final parameter SI.AngularVelocity omega_curve=min(omega_small, 0.001*omega_nominal) "Lowest speed for the efficiency curve";
  final parameter Medium.SpecificEnthalpy h_inlet_nominal=if use_T_start or abs(T_nominal - Medium.temperature_phX(
      p_inlet_nominal, h_a_start, X_start)) > 0.05 then Medium.specificEnthalpy_pTX(p_inlet_nominal, T_nominal,
      X_start) else h_a_start "Nominal inlet enthalpy";
  // 0 where it is not below 1, so that the message below comes and not a division by zero
  final parameter Real p_ratio_nominal=if p_outlet_nominal < p_inlet_nominal then p_outlet_nominal/
      p_inlet_nominal else 0 "Nominal outlet to inlet pressure ratio";
initial equation
  assert(p_outlet_nominal < p_inlet_nominal or not (use_Stodola and use_NominalInlet or use_etaCurve),
    "The nominal outlet pressure p_outlet_nominal = " + String(p_outlet_nominal) + " Pa must be below the nominal inlet "
      + "pressure p_inlet_nominal = " + String(p_inlet_nominal) + " Pa. By default they are the start pressures "
      + "p_b_start and p_a_start: set p_b_start, or p_outlet_nominal.");
  if use_NominalInlet and use_Stodola then
    if use_T_nominal then
      Kt = m_flow_nominal/(partialArc_nominal*sqrt(p_inlet_nominal*d_inlet_T_nominal)*
        Modelica.Fluid.Utilities.regRoot(1 - p_ratio_nominal^2));
    else
      Kt = m_flow_nominal/(partialArc_nominal*sqrt(p_inlet_nominal*d_nominal)*
        Modelica.Fluid.Utilities.regRoot(1 - p_ratio_nominal^2));
    end if;
  else
    Kt = Kt_constant;
  end if;

  if use_etaCurve then
    assert(N_nominal > 0, "The efficiency curve needs the nominal shaft speed: set N_nominal.");
    assert(table_eta[1, 1] == 0 and table_eta[1, 2] == 0,
      "The first row of table_eta must be 0, 0: with any efficiency at rest the torque at rest would be infinite.");
    assert(use_T_nominal or not (use_Stodola and use_NominalInlet) or abs(d_inlet_T_nominal/d_nominal - 1) < 0.05,
      "The efficiency curve needs the nominal inlet temperature too: set T_nominal to the temperature that belongs to d_nominal.");
    dh_ideal_nominal = if p_outlet_nominal < p_inlet_nominal then h_inlet_nominal - Medium.isentropicEnthalpy(
      p_outlet_nominal, Medium.setState_phX(p_inlet_nominal, h_inlet_nominal, X_start)) else 1;
  else
    dh_ideal_nominal = 1;
  end if;

equation
  p_ratio = port_b.p/port_a.p;
  etaCurve.u = if use_etaCurve then noEvent(max(omega, omega_curve))/omega_nominal/sqrt(
    noEvent(max(abs(dh_ideal/dh_ideal_nominal), 1e-3))) else 1;
  if cardinality(partialArc) == 0 then
    partialArc = 1.0 "Default value if not connected";
  end if;

  if use_Stodola then
    m_flow = homotopy(Kt*partialArc*sqrt(port_a.p*Medium.density(state_a))
      *Modelica.Fluid.Utilities.regRoot(1 - p_ratio^2), partialArc/
      partialArc_nominal*m_flow_nominal/p_inlet_nominal*port_a.p);
  else
    m_flow = homotopy(port_a.p*partialArc/partialArc_nominal*m_flow_nominal/p_inlet_nominal,
      partialArc/partialArc_nominal*m_flow_nominal/p_inlet_nominal*port_a.p);
  end if;

  annotation (
    defaultComponentName="turbine",
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>A turbine for a single-phase medium whose flow follows Stodola's law, the ellipse relation between flow and pressures of a turbine with many stages. <code>SteamTurbine</code> is its counterpart for steam.</p>
<h4>Equations</h4>
<pre>m_flow = Kt*partialArc*sqrt(p_in*d_in)*sqrt(1 - (p_out/p_in)^2)</pre>
<p>For an ideal gas this is <code>m_flow*sqrt(T_in)/p_in = k*sqrt(1 - (p_out/p_in)^2)</code> [Dixon1998, Eq. 4.32] with <code>k = Kt*partialArc/sqrt(R)</code>.</p>
<p>With <code>use_etaCurve = true</code> the isentropic efficiency is <code>eta_is</code> times <code>table_eta</code>, a curve over</p>
<pre>N/N_nominal*sqrt(dh_ideal_nominal/dh_ideal)</pre>
<p>Its default is the parabola of an ideal impulse stage, which has its best efficiency at the nominal point and twice the nominal torque at rest [Dixon1998].</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The flow does not depend on the speed.</li>
<li><code>partialArc</code> reduces the flow without a loss of efficiency. For throttling, put a valve before the turbine.</li>
</ul>
<h4>Use</h4>
<ul>
<li><code>Kt</code> is sized with the inlet density at <code>T_a_start</code>, or with <code>use_T_start = false</code> at <code>h_a_start</code>. For another nominal point set <code>T_nominal</code>, or <code>d_nominal</code> with <code>use_T_nominal = false</code>. With <code>use_T_start = false</code>, a <code>T_nominal</code> within 0.05 K of the temperature at <code>h_a_start</code> counts as that point, and <code>h_a_start</code> sets the density.</li>
<li><code>m_flow_nominal</code> is the flow at the nominal pressures and the admission <code>partialArc_nominal</code>.</li>
<li>The nominal pressures are the start pressures by default, so set <code>p_b_start</code> below <code>p_a_start</code>.</li>
<li>For a start from rest use <code>use_etaCurve = true</code>. Without it set <code>omega_small</code> (Advanced tab) to the rated speed. In both cases the torque falls in a straight line from twice the rated torque at rest, as in an ideal impulse stage. The default only keeps the torque finite, and it is then very large near rest.</li>
<li>The curve uses <code>p_outlet_nominal</code> and <code>T_nominal</code> in every case, also where <code>Kt</code> does not.</li>
</ul>
<h4>References</h4>
<p>[Dixon1998] Dixon, S. L. <i>Fluid Mechanics and Thermodynamics of Turbomachinery</i>. 4th ed., Butterworth-Heinemann, 1998.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/Machines/Turbine_SinglePhase_Stodola.html\">Turbine for gases</a> (web page).</p>
</html>"));
end Turbine_SinglePhase_Stodola;
