model SodiumAtRest "Heat passes through sodium at rest in a closed pipe"
  package Medium = TRANSFORM.Media.Fluids.Sodium.ConstantPropertyLiquidSodium;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface pipe(
    redeclare package Medium = Medium,
    redeclare model Geometry = TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe(
      dimension=0.1, length=0.5, nV=10),
    redeclare model FluidConduction = TRANSFORM.Fluid.ClosureRelations.FluidConduction.Models.DistributedVolume_1D.Conduction,
    use_HeatTransfer=true,               // Ideal: heat ports at the fluid temperature
    exposeState_a=false, exposeState_b=true,  // port_b stays closed
    p_a_start=1e5, p_b_start=1e5, T_a_start=600);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT pressure(
    redeclare package Medium = Medium,
    p=1e5, T=600, nPorts=1);

  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.HeatFlow heater(Q_flow=100);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature cooler(T=600);

equation
  connect(pressure.ports[1], pipe.port_a);
  connect(heater.port, pipe.heatPorts[1, 1]);
  connect(cooler.port, pipe.heatPorts[10, 1]);
  annotation (experiment(StopTime=10000));
end SodiumAtRest;
