model TurbulentTube "Cooling water in a hot tube, turbulent Nusselt number of Gnielinski"
  inner TRANSFORM.Fluid.SystemTF systemTF;
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  package HM = TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface;
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(redeclare package Medium = Medium,
    m_flow=0.3, T=293.15, nPorts=1);
  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface pipe(redeclare package Medium = Medium,
    redeclare model Geometry = TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe(
      dimension=0.02, length=5, nV=10),
    use_HeatTransfer=true,
    redeclare model HeatTransfer = HM.Nus_SinglePhase_2Region_modelBased(
      redeclare model Nus_region2 = HM.BaseClasses.SinglePhase.Nu_Gnielinski));
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature wall[10](each T=353.15);
equation
  connect(inlet.ports[1], pipe.port_a);
  connect(pipe.port_b, outlet.ports[1]);
  connect(wall.port, pipe.heatPorts[:, 1]);
  annotation(experiment(StopTime=100));
end TurbulentTube;
