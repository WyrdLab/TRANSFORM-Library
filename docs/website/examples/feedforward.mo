model SpeedForFlow "The speed of a pump is calculated from the flow that is wanted"
  package Medium = Modelica.Media.Water.StandardWater;
  package Curves = TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Models;
  parameter Modelica.Units.SI.VolumeFlowRate V_curve[4]={0, 0.025, 0.05, 0.075};
  parameter Modelica.Units.SI.Height head_curve[4]={40, 37.5, 30.6, 18};
  inner TRANSFORM.Fluid.System system;
  Real m_flow_ref=if time < 10 then 50 else 30 "Wanted flow in kg/s";

  TRANSFORM.Controls.FeedForward.getRPM_centrifugalPump speed(
    q_nom=V_curve, head_nom=head_curve, omega_RPM_nom=1450, d_nom=998.3,
    m_flow_ref=m_flow_ref,
    dp=1e5 + 2e5*(m_flow_ref/50)^2) "Height of the tank and loss of the line";

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT lowerTank(
    redeclare package Medium = Medium, p=2e5, T=293.15, nPorts=1);
  TRANSFORM.Fluid.Machines.Pump pump(
    redeclare package Medium = Medium,
    N_nominal=1450, m_flow_nominal=50, dp_nominal=3e5, d_nominal=998.3,
    redeclare model FlowChar = Curves.Head.PerformanceCurve (
      V_flow_curve=V_curve, head_curve=head_curve),
    p_a_start=2e5, p_b_start=5e5, T_start=293.15, m_flow_start=50,
    controlType="RPM", use_port=true);
  TRANSFORM.Fluid.FittingsAndResistances.NominalLoss line(
    redeclare package Medium = Medium,
    dp_nominal=2e5, m_flow_nominal=50, d_nominal=998.3);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT upperTank(
    redeclare package Medium = Medium, p=3e5, T=293.15, nPorts=1);

equation
  connect(speed.y, pump.inputSignal);
  connect(lowerTank.ports[1], pump.port_a);
  connect(pump.port_b, line.port_a);
  connect(line.port_b, upperTank.ports[1]);
  annotation (experiment(StopTime=20, Tolerance=1e-6));
end SpeedForFlow;
