model SodiumPool "1 m3 of sodium is heated with 1 MW from 700 K for 100 s"
  package Medium = TRANSFORM.Media.Fluids.Sodium.LinearSodium_pT;
  inner TRANSFORM.Fluid.SystemTF systemTF;
  TRANSFORM.Fluid.Volumes.SimpleVolume pool(
    redeclare package Medium = Medium,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.GenericVolume
        (V=1),
    p_start=1e5, T_start=700,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    use_HeatPort=true);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT overflow(
    redeclare package Medium = Medium, p=1e5, T=700, nPorts=1);
  Modelica.Thermal.HeatTransfer.Sources.FixedHeatFlow heater(Q_flow=1e6);
  Modelica.Units.SI.Temperature T=pool.medium.T;
  Modelica.Units.SI.Mass m=pool.m;
equation
  connect(pool.port_b, overflow.ports[1]);
  connect(heater.port, pool.heatPort);
  annotation (experiment(StopTime=100, Tolerance=1e-8));
end SodiumPool;
