model DissolvingWall "A substance dissolves from the wall of a tube into water"
  inner TRANSFORM.Fluid.SystemTF systemTF;
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater(
    extraPropertiesNames={"Substance"}, C_nominal={1e-6});
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(redeclare package Medium = Medium,
    m_flow=0.1, T=293.15, C={0}, nPorts=1);
  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface pipe(redeclare package Medium = Medium,
    redeclare model Geometry = TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe(
      dimension=0.02, length=10, nV=10),
    use_TraceMassTransfer=true,
    redeclare model TraceMassTransfer = TRANSFORM.Fluid.ClosureRelations.MassTransfer.Models.DistributedPipe_TraceMass_1D_MultiTransferSurface.Shs_SinglePhase_2Region(
      MMs={0.1},
      redeclare model DiffusionCoeff = TRANSFORM.Media.ClosureModels.MassDiffusionCoefficient.Models.GenericCoefficient(
        D_ab0=1.5e-9)));
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Mass.Concentration wall[10](each nC=1, each C={1});
equation
  connect(inlet.ports[1], pipe.port_a);
  connect(pipe.port_b, outlet.ports[1]);
  connect(wall.port, pipe.massPorts[:, 1]);
  annotation(experiment(StopTime=200));
end DissolvingWall;
