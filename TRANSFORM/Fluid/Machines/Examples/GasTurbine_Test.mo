within TRANSFORM.Fluid.Machines.Examples;
model GasTurbine_Test "Compressor, heater and turbine on one shaft, started from rest"
  extends TRANSFORM.Icons.Example;
  package Medium = Modelica.Media.Air.DryAirNasa "Air";

  parameter SI.MassFlowRate m_flow_nominal=20 "Nominal mass flow rate";
  parameter SI.Pressure p_ambient=101325 "Ambient pressure";
  parameter SI.Temperature T_ambient=288.15 "Ambient temperature";
  parameter SI.Pressure p_high=5.2*p_ambient "Pressure between compressor and turbine";
  parameter SI.Temperature T_hot=1200 "Nominal temperature before the turbine";
  parameter Modelica.Units.NonSI.AngularVelocity_rpm N_nominal=9000 "Nominal speed";
  final parameter SI.AngularVelocity omega_nominal=Modelica.Units.Conversions.from_rpm(N_nominal) "Nominal speed";
  parameter SI.Power W_net_nominal=3e6 "Nominal power of the generator";
  parameter SI.Power W_starter=1.5e6 "Power of the starter at half the nominal speed";
  parameter SI.SpecificEnthalpy q_nominal=Medium.specificEnthalpy_pTX(p_high, T_hot, Medium.X_default) -
      Medium.specificEnthalpy_pTX(p_high, 490, Medium.X_default) "Nominal heat per mass of air";

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT inlet(redeclare package Medium = Medium, p=p_ambient, T=T_ambient,
    nPorts=1) "Air" annotation (Placement(transformation(extent={{-100,-4},{-80,16}})));
  TRANSFORM.Fluid.Machines.Compressor compressor(redeclare package Medium = Medium, p_a_start=p_ambient,
    T_a_start=T_ambient, p_outlet_nominal=p_high, m_flow_nominal=m_flow_nominal, N_nominal=N_nominal)
    annotation (Placement(transformation(extent={{-60,-10},{-40,10}})));
  TRANSFORM.Fluid.Volumes.SimpleVolume heater(redeclare package Medium = Medium, p_start=p_ambient,
    T_start=T_ambient, use_HeatPort=true, redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.GenericVolume (V=2)) "Heater"
    annotation (Placement(transformation(extent={{-10,20},{10,40}})));
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.HeatFlow heat(use_port=true) "Heat of the fuel"
    annotation (Placement(transformation(extent={{-10,60},{10,80}})));
  Modelica.Blocks.Sources.RealExpression fuel(y=max(0, compressor.m_flow)*q_nominal*max(0, min((time - 10)/40, 10*(
        1.05 - rotor.w/omega_nominal)))) "Heat in step with the air, raised from 10 s and held back by the governor" annotation (Placement(transformation(extent={{-60,60},{-40,80}})));
  TRANSFORM.Fluid.Machines.Turbine_SinglePhase_Stodola turbine(redeclare package Medium = Medium,
    p_a_start=p_high, p_b_start=p_ambient, T_a_start=T_hot, m_flow_nominal=m_flow_nominal, eta_is=0.88,
    use_etaCurve=true, N_nominal=N_nominal) annotation (Placement(transformation(extent={{40,-10},{60,10}})));
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(redeclare package Medium = Medium, p=p_ambient, T=T_ambient,
    nPorts=1) "Exhaust" annotation (Placement(transformation(extent={{100,-4},{80,16}})));
  Modelica.Mechanics.Rotational.Components.Inertia rotor(J=60, w(start=0, fixed=true), phi(start=0, fixed=true))
    "Rotor of compressor, turbine and generator" annotation (Placement(transformation(extent={{-10,-10},{10,10}})));
  Modelica.Mechanics.Rotational.Sources.Torque starter "Starter" annotation (Placement(transformation(extent={{-90,-50},{-70,-30}})));
  Modelica.Blocks.Sources.RealExpression starterTorque(y=2*W_starter/omega_nominal*max(0, min(1, 5*(0.9 - rotor.w/
        omega_nominal)))) "Starter torque, 0 above 90 % speed" annotation (Placement(transformation(extent={{-120,-50},{-100,-30}})));
  Modelica.Mechanics.Rotational.Sources.Torque generator "Generator" annotation (Placement(transformation(extent={{100,-50},{80,-30}})));
  Modelica.Blocks.Sources.RealExpression load(y=-W_net_nominal/omega_nominal*(rotor.w/omega_nominal)^2*max(0, min(1, (
        time - 80)/20))) "Load torque, raised from 80 to 100 s" annotation (Placement(transformation(extent={{80,-90},{100,-70}})));
  TRANSFORM.Utilities.ErrorAnalysis.UnitTests unitTests(n=6, x={rotor.w,compressor.m_flow,compressor.p_ratio,
        compressor.surgeMargin,heater.medium.T,turbine.Q_mech}) annotation (Placement(transformation(extent={{100,80},{120,100}})));
equation
  connect(inlet.ports[1], compressor.port_a) annotation (Line(points={{-80,6},{-60,6}}, color={0,127,255}));
  connect(compressor.port_b, heater.port_a) annotation (Line(points={{-40,6},{-26,6},{-26,30},{-6,30}}, color={0,127,255}));
  connect(heater.port_b, turbine.port_a) annotation (Line(points={{6,30},{26,30},{26,6},{40,6}}, color={0,127,255}));
  connect(turbine.port_b, outlet.ports[1]) annotation (Line(points={{60,6},{80,6}}, color={0,127,255}));
  connect(fuel.y, heat.Q_flow_ext) annotation (Line(points={{-39,70},{-4,70}}, color={0,0,127}));
  connect(heat.port, heater.heatPort) annotation (Line(points={{10,70},{20,70},{20,50},{0,50},{0,36}}, color={191,0,0}));
  connect(compressor.shaft_b, rotor.flange_a) annotation (Line(points={{-40,0},{-10,0}}, color={0,0,0}));
  connect(rotor.flange_b, turbine.shaft_a) annotation (Line(points={{10,0},{40,0}}, color={0,0,0}));
  connect(starterTorque.y, starter.tau) annotation (Line(points={{-99,-40},{-92,-40}}, color={0,0,127}));
  connect(starter.flange, compressor.shaft_a) annotation (Line(points={{-70,-40},{-66,-40},{-66,0},{-60,0}}, color={0,0,0}));
  connect(turbine.shaft_b, generator.flange) annotation (Line(points={{60,0},{66,0},{66,-40},{80,-40}}, color={0,0,0}));
  connect(load.y, generator.tau) annotation (Line(points={{101,-80},{110,-80},{110,-40},{102,-40}}, color={0,0,127}));
  annotation (experiment(StopTime=150, Interval=0.1, Tolerance=1e-06, __Dymola_Algorithm="Dassl"),
    Diagram(coordinateSystem(extent={{-120,-100},{120,100}})),
    Documentation(info="<html>
<p>A small gas turbine: air is compressed, heated and expanded, and the turbine drives the compressor and a generator. The starter turns the shaft from rest and lets go at 90 % of the nominal speed. The heat rises from 10 s, until the governor reduces it near the nominal speed. The generator takes its load from 80 s to 100 s.</p>
<p>The speed settles where the power of the turbine is that of the compressor and the generator.</p>
<p>The heat is that of the fuel; the composition of the gas does not change.</p>
</html>"));
end GasTurbine_Test;
