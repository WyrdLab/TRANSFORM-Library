model OneDataSheet "The same data sheet in Pump and in Pump_Controlled, both at 80 % of the nominal speed"
  package Medium = Modelica.Media.Water.StandardWater;
  package HeadFromFlow = TRANSFORM.Fluid.ClosureRelations.PumpCharacteristics.Models;
  package FlowFromHead = TRANSFORM.Fluid.Machines.BaseClasses.PumpCharacteristics;
  inner TRANSFORM.Fluid.System system;
  inner TRANSFORM.Fluid.SystemTF systemTF;
  parameter Modelica.Units.SI.VolumeFlowRate V_flow[4]={0, 0.025, 0.05, 0.075};
  parameter Modelica.Units.SI.Length head[4]={40, 37.5, 30.6, 18};
  parameter Modelica.Units.SI.Power W[4]={9e3, 14.5e3, 18.7e3, 20.4e3} "Shaft power";

  TRANSFORM.Fluid.Machines.Pump pumpA(
    redeclare package Medium = Medium,
    N_nominal=1450, N_input=1160, m_flow_nominal=50, dp_nominal=3e5, d_nominal=998.3,
    redeclare model FlowChar = HeadFromFlow.Head.PerformanceCurve (
      V_flow_curve=V_flow, head_curve=head),
    use_powerCharacteristic=true,
    redeclare model PowerChar = HeadFromFlow.Power.PerformanceCurve (
      V_flow_curve=V_flow, W_curve=W, useDensityScaling=true),
    p_a_start=2e5, p_b_start=3.5e5, T_start=293.15, m_flow_start=40);
  TRANSFORM.Fluid.Machines.Pump_Controlled pumpB(
    redeclare package Medium = Medium,
    N_nominal=1450, N_input=1160, m_flow_nominal=50, dp_nominal=3e5, d_nominal=998.3,
    redeclare model FlowChar = FlowFromHead.Flow.PerformanceCurve (
      head_curve=head[{4,3,2,1}], V_flow_curve=V_flow[{4,3,2,1}]),
    use_powerCharacteristic=true,
    redeclare model PowerChar = FlowFromHead.Power.PerformanceCurve (
      V_flow_curve=V_flow, W_curve=W),
    p_a_start=2e5, p_b_start=3.5e5, T_a_start=293.15, m_flow_start=40);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT inlet(
    redeclare package Medium = Medium, p=2e5, T=293.15, nPorts=2);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium, p=3.5e5, T=293.15, nPorts=2);

equation
  connect(inlet.ports[1], pumpA.port_a);
  connect(pumpA.port_b, outlet.ports[1]);
  connect(inlet.ports[2], pumpB.port_a);
  connect(pumpB.port_b, outlet.ports[2]);
  annotation (experiment(StopTime=1, Tolerance=1e-6));
end OneDataSheet;
