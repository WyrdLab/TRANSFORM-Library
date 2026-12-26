model TankOnMoon "One place for the gravity and the start values of a model"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;

  inner TRANSFORM.Fluid.SystemTF systemTF(
    redeclare package Medium = Medium,
    g_n_start=1.62,
    T_start=313.15,
    energyDynamics=TRANSFORM.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T coldWater(
    redeclare package Medium = Medium,
    m_flow=1, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Volumes.SimpleVolume tank(
    redeclare package Medium = Medium,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.GenericVolume(V=1),
    energyDynamics=systemTF.energyDynamics,
    T_start=systemTF.T_start);

  TRANSFORM.Fluid.FittingsAndResistances.ElevationChange riser(
    redeclare package Medium = Medium,
    dheight=10);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);

equation
  connect(coldWater.ports[1], tank.port_a);
  connect(tank.port_b, riser.port_a);
  connect(riser.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=1000));
end TankOnMoon;
