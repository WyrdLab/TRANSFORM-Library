model HeatedTube "Water in a steel tube with electric heaters on the outside"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=0.2, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Pipes.GenericPipe_withWall tube(
    redeclare package Medium = Medium,
    redeclare package Material = TRANSFORM.Media.Solids.SS316,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.Pipe_Wall.StraightPipe
        (dimension=0.02, length=2, th_wall=0.005, nV=5, nR=5),
    redeclare model HeatTransfer =
        TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface.Nus_SinglePhase_2Region,
    use_HeatTransferOuter=true,
    p_a_start=2e5, T_a_start=293.15, m_flow_a_start=0.2,
    T_a1_start=293.15, T_a2_start=293.15);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.HeatFlow heater[5](each Q_flow=10e3/5);

equation
  connect(inlet.ports[1], tube.port_a);
  connect(tube.port_b, outlet.ports[1]);
  connect(heater.port, tube.heatPorts);
  annotation (experiment(StopTime=200));
end HeatedTube;
