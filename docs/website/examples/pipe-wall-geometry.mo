model InsulatedPipe "Heat loss of a steel pipe with insulation"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=1, T=363.15, nPorts=1);

  TRANSFORM.Fluid.Pipes.GenericPipe_withWallx2 pipe(
    redeclare package Medium = Medium,
    redeclare package Material = TRANSFORM.Media.Solids.SS316,
    redeclare package Material_2 = TRANSFORM.Media.Solids.FiberGlassGeneric,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.Pipe_Wallx2.StraightPipe (
        nV=5,
        dimension=0.05,
        length=10,
        th_wall=0.003,
        th_wall_2=0.04,
        nR=2,
        nR_2=10),
    use_HeatTransferOuter=true,
    p_a_start=1e5, T_a_start=363.15, m_flow_a_start=1);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=1e5, T=363.15, nPorts=1);

  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature outside[5](each T=293.15);
  Modelica.Units.SI.HeatFlowRate Q_loss=sum(outside.port.Q_flow);

equation
  connect(inlet.ports[1], pipe.port_a);
  connect(pipe.port_b, outlet.ports[1]);
  connect(outside.port, pipe.heatPorts);
  annotation (experiment(StopTime=200000));
end InsulatedPipe;
