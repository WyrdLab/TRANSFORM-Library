model CondenserUnderLoad "Steam condenses on tubes with cooling water"
  package Water = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h steam(
    redeclare package Medium = Water,
    m_flow=10, h=2.3e6, nPorts=1);

  TRANSFORM.Fluid.Volumes.Condenser condenser(
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.TwoVolume_withLevel.withInternals.Cylinder_wInternalPipe (
        orientation="Horizontal", length=5, r_inner=1.5,
        nTubes=1800, r_tube_inner=0.008, th_tube=0.002),
    alphaInt_WExt=8000,
    R_b_coolant=20,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    level_start=0.5, p_start=1e4, T_start_wall=300);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h condensate(
    redeclare package Medium = Water,
    m_flow=-10, h=2e5, nPorts=1);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T coolant(
    redeclare package Medium = Water,
    m_flow=500, T=293.15, nPorts=1);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT coolantOutlet(
    redeclare package Medium = Water,
    p=2e5, T=300, nPorts=1);

equation
  connect(steam.ports[1], condenser.portSteamFeed);
  connect(condenser.portFluidDrain, condensate.ports[1]);
  connect(coolant.ports[1], condenser.portCoolant_a);
  connect(condenser.portCoolant_b, coolantOutlet.ports[1]);
  annotation (experiment(StopTime=600));
end CondenserUnderLoad;
