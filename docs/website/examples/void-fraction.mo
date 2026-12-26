model SteamAndWaterRiser "Boiling water at 70 bar rises 10 m; the steam is twice as fast as the water"
  package Water = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;
  parameter Modelica.Units.SI.MassFlowRate m_flow=2;
  parameter Modelica.Units.SI.SpecificEnthalpy h=1.42e6 "Steam quality of 0.10";

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h inlet(
    redeclare package Medium = Water,
    m_flow=m_flow, h=h, nPorts=1);

  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface riser(
    redeclare package Medium = Water,
    redeclare model Geometry =
      TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe (
        dimension=0.1, length=10, angle=Modelica.Constants.pi/2, nV=5),
    redeclare model FlowModel =
      TRANSFORM.Fluid.ClosureRelations.PressureLoss.Models.DistributedPipe_1D.TwoPhase_Developed_2Region_NumStable (
        redeclare model VoidFraction =
          TRANSFORM.Fluid.ClosureRelations.VoidFraction.Homogeneous_wSlipVelocity (S=2)),
    use_slipMass=true,
    p_a_start=70.3e5, p_b_start=70e5,
    use_Ts_start=false, h_a_start=h, h_b_start=h, m_flow_a_start=m_flow);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph outlet(
    redeclare package Medium = Water,
    p=70e5, h=h, nPorts=1);

  Real alpha=riser.flowModel.mediaProps[3].alphaV "Void fraction in the middle";
  Modelica.Units.SI.PressureDifference dp=riser.port_a.p - riser.port_b.p;
equation
  connect(inlet.ports[1], riser.port_a);
  connect(riser.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=100));
end SteamAndWaterRiser;
