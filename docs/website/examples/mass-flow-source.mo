model TankWithSupplyAndDemand "Water is supplied to a tank and drawn from it"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  Modelica.Blocks.Sources.Step demand(
    offset=-1.5, height=-1.0, startTime=600);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T supply(
    redeclare package Medium = Medium,
    m_flow=2, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Volumes.ExpansionTank tank(
    redeclare package Medium = Medium,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    A=1, level_start=1, T_start=293.15);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T consumer(
    redeclare package Medium = Medium,
    use_m_flow_in=true, nPorts=1);

equation
  connect(demand.y, consumer.m_flow_in);
  connect(supply.ports[1], tank.port_a);
  connect(tank.port_b, consumer.ports[1]);
  annotation (experiment(StopTime=900));
end TankWithSupplyAndDemand;
