model GasCushion "Water rises in a closed vessel and compresses the air above it"
  package Air = Modelica.Media.Air.SimpleAir;
  parameter Modelica.Units.SI.Volume V_vessel=1;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.Volumes.ExpansionTank_1Port tank(
    redeclare package Medium = Modelica.Media.Water.StandardWater,
    A=0.5, level_start=1,
    p_start=2e5,
    p_surface=cushion.medium.p,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.Volumes.SimpleVolume cushion(
    redeclare package Medium = Air,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.GenericVolume
        (V=V_vessel - tank.V),
    p_start=2e5,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T fill(
    redeclare package Medium = Modelica.Media.Water.StandardWater,
    m_flow=1, T=293.15, nPorts=1);

equation
  connect(fill.ports[1], tank.port);
  annotation (experiment(StopTime=200, Tolerance=1e-6));
end GasCushion;
