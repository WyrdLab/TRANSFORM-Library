model BoilingWaterRiser "Boiling water at 70 bar rises 2 m through a tube of 12 mm"
  package Water = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;
  parameter Modelica.Units.SI.MassFlowRate m_flow=0.113 "1000 kg/(m2.s)";
  parameter Modelica.Units.SI.SpecificEnthalpy h=1.6e6 "Steam quality of 0.22";

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h inlet(
    redeclare package Medium = Water,
    m_flow=m_flow, h=h, nPorts=1);

  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface tube(
    redeclare package Medium = Water,
    redeclare model Geometry =
      TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe (
        dimension=0.012, length=2, angle=Modelica.Constants.pi/2, nV=5),
    redeclare model FlowModel =
      TRANSFORM.Fluid.ClosureRelations.PressureLoss.Models.DistributedPipe_1D.TwoPhase_Developed_2Region_NumStable,
    p_a_start=70.2e5, p_b_start=70e5,
    use_Ts_start=false, h_a_start=h, h_b_start=h, m_flow_a_start=m_flow);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph outlet(
    redeclare package Medium = Water,
    p=70e5, h=h, nPorts=1);

  Modelica.Units.SI.PressureDifference dp=tube.port_a.p - tube.port_b.p;
equation
  connect(inlet.ports[1], tube.port_a);
  connect(tube.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=100));
end BoilingWaterRiser;
