model TwoFlowModels "Water rises by 2 m through a smooth pipe of 25 mm and 10 m"
  package Water = Modelica.Media.Water.StandardWater;
  package FlowModels =
    TRANSFORM.Fluid.ClosureRelations.PressureLoss.Models.DistributedPipe_1D;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  model Pipe = TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface (
    redeclare package Medium = Modelica.Media.Water.StandardWater,
    redeclare model Geometry =
      TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe (
        dimension=0.025, length=10, angle=asin(2/10), roughness=1e-6, nV=5),
    p_a_start=2.2e5, p_b_start=2e5, T_a_start=293.15, m_flow_a_start=0.5);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet[2](
    redeclare each package Medium = Water,
    each m_flow=0.5, each T=293.15, each nPorts=1);

  Pipe standard(redeclare model FlowModel =
    FlowModels.SinglePhase_Developed_2Region_NumStable) "Default flow model";
  Pipe blasius(redeclare model FlowModel =
    FlowModels.SinglePhase_ReynoldsRelation_NumStable (
      A=0, B=0.3164*10/0.025/5, C=0.25)) "f = 0.3164/Re^0.25, shared by 5 segments";

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Water,
    p=2e5, T=293.15, nPorts=2);

  Modelica.Units.SI.PressureDifference dp_standard=standard.port_a.p - standard.port_b.p;
  Modelica.Units.SI.PressureDifference dp_blasius=blasius.port_a.p - blasius.port_b.p;
equation
  connect(inlet[1].ports[1], standard.port_a);
  connect(inlet[2].ports[1], blasius.port_a);
  connect(standard.port_b, outlet.ports[1]);
  connect(blasius.port_b, outlet.ports[2]);
  annotation (experiment(StopTime=100));
end TwoFlowModels;
