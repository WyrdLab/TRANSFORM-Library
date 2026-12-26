model GivenCoefficient "Heated pipe with a given coefficient and a fouling layer"
  inner TRANSFORM.Fluid.SystemTF systemTF;
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  package HeatTransferModels = TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface;
  parameter Real Rf(unit="m2.K/W") = 2e-4 "Fouling factor";
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(redeclare package Medium = Medium,
    m_flow=0.1, T=293.15, nPorts=1);
  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface pipe(redeclare package Medium = Medium,
    redeclare model Geometry = TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe(
      dimension=0.02, length=10, nV=10),
    use_HeatTransfer=true,
    redeclare model HeatTransfer = HeatTransferModels.Alphas(
      alpha0=2000, R_add=Rf/(Modelica.Constants.pi*0.02*1)));  // surface of one segment, 1 m long
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature wall[10](each T=353.15);
equation
  connect(inlet.ports[1], pipe.port_a);
  connect(pipe.port_b, outlet.ports[1]);
  connect(wall.port, pipe.heatPorts[:, 1]);
  annotation(experiment(StopTime=100));
end GivenCoefficient;
