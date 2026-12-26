model FeedwaterHeating "Steam heats feedwater to the boiling point"
  package Water = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h feedwater(
    redeclare package Medium = Water,
    m_flow=90, h=504e3, nPorts=1);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph steamLine(
    redeclare package Medium = Water,
    p=5e5, h=2.9e6, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance steamValve(
    redeclare package Medium = Water,
    R=1000);

  TRANSFORM.Fluid.Volumes.Deaerator deaerator(
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.TwoVolume_withLevel.Cylinder (
        orientation="Horizontal", length=10, r_inner=1.5, th_wall=0.02),
    level_start=1.5, p_start=5e5,
    d_wall=7800, cp_wall=500, Twall_start=425,
    use_VaporMass=true,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h feedPump(
    redeclare package Medium = Water,
    m_flow=-95, h=640e3, nPorts=1);

equation
  connect(feedwater.ports[1], deaerator.feed);
  connect(steamLine.ports[1], steamValve.port_a);
  connect(steamValve.port_b, deaerator.steam);
  connect(deaerator.drain, feedPump.ports[1]);
  annotation (experiment(StopTime=1200));
end FeedwaterHeating;
