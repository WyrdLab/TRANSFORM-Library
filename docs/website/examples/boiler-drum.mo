model Drum "Drum with risers, downcomers, feedwater and steam in balance"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.Volumes.BoilerDrum drum(
    redeclare package Medium = Medium,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.TwoVolume_withLevel.Cylinder
        (orientation="Horizontal", length=8, r_inner=0.8, th_wall=0.08),
    p_vapor_start=70e5,
    level_start=0.8,
    d_wall=7800, cp_wall=500, Twall_start=559,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h risers(
    redeclare package Medium = Medium,
    m_flow=100, h=1.42e6, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T downcomers(
    redeclare package Medium = Medium,
    m_flow=-100, T=558, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T feedwater(
    redeclare package Medium = Medium,
    m_flow=10, T=503.15, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T steam(
    redeclare package Medium = Medium,
    m_flow=-10, T=560, nPorts=1);

equation
  connect(risers.ports[1], drum.riserPort);
  connect(downcomers.ports[1], drum.downcomerPort);
  connect(feedwater.ports[1], drum.feedwaterPort);
  connect(steam.ports[1], drum.steamPort);
  annotation (experiment(StopTime=300, Tolerance=1e-6));
end Drum;
