model FlatChannel "Water rises in a flat channel that is heated on one broad side"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=0.5, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface channel(
    redeclare package Medium = Medium,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe (
        nV=10,
        crossArea=0.04*0.01,
        perimeter=2*(0.04 + 0.01),
        length=4,
        angle=Modelica.Constants.pi/6,
        surfaceArea={0.04*4}),
    use_HeatTransfer=true,
    redeclare model HeatTransfer =
        TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface.Alphas
        (alpha0=5000),
    p_a_start=1.2e5, p_b_start=1e5, T_a_start=293.15, m_flow_a_start=0.5);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);

  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature plate[10](each T=353.15);

equation
  connect(inlet.ports[1], channel.port_a);
  connect(channel.port_b, outlet.ports[1]);
  connect(plate.port, channel.heatPorts[:, 1]);
  annotation (experiment(StopTime=100));
end FlatChannel;
