model LyingVessel "A lying vessel fills with saturated water"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h feed(
    redeclare package Medium = Medium,
    m_flow=5, h=504.7e3, nPorts=1);

  TRANSFORM.Fluid.Volumes.Deaerator vessel(
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.TwoVolume_withLevel.Cylinder (
        orientation="Horizontal",
        length=5,
        r_inner=1,
        th_wall=0.01),
    level_start=0.5,
    use_T_start=false,
    h_start=504.7e3,
    p_start=2e5,
    d_wall=7800, cp_wall=500, alpha_internal=0,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph steam(
    redeclare package Medium = Medium,
    p=2e5, h=2706e3, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance vent(
    redeclare package Medium = Medium,
    R=100);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h drain(
    redeclare package Medium = Medium,
    m_flow=0, h=504.7e3, nPorts=1);

equation
  connect(feed.ports[1], vessel.feed);
  connect(vessel.steam, vent.port_a);
  connect(vent.port_b, steam.ports[1]);
  connect(vessel.drain, drain.ports[1]);
  annotation (experiment(StopTime=1200));
end LyingVessel;
