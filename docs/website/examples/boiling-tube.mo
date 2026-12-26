model BoilingTube "Water boils away in a heated tube at 70 bar until the wall dries out"
  inner TRANSFORM.Fluid.SystemTF systemTF;
  package Medium = Modelica.Media.Water.StandardWater;
  parameter Integer nV=20;
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(redeclare package Medium = Medium,
    m_flow=0.08, T=548.15, nPorts=1);
  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface tube(redeclare package Medium = Medium,
    p_a_start=71e5, p_b_start=70e5, T_a_start=548.15, m_flow_a_start=0.08,
    redeclare model Geometry = TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe(
      dimension=0.01, length=4, nV=nV),
    use_HeatTransfer=true,
    redeclare model HeatTransfer = TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface.Alphas_TwoPhase_4Region(
      q_CHF=8e5));
  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph outlet(redeclare package Medium = Medium,
    p=70e5, h=2.5e6, nPorts=1);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.HeatFlow heater[nV](
    each Q_flow=8e5*Modelica.Constants.pi*0.01*4/nV);
equation
  connect(inlet.ports[1], tube.port_a);
  connect(tube.port_b, outlet.ports[1]);
  connect(heater.port, tube.heatPorts[:, 1]);
  annotation(experiment(StopTime=50));
end BoilingTube;
