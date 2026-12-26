model DryingWetSteam "A moisture separator behind a high-pressure turbine"
  package Water = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_h wetSteam(
    redeclare package Medium = Water,
    m_flow=100, h=2.57563e6, nPorts=1);

  TRANSFORM.Fluid.Volumes.MoistureSeparator separator(
    redeclare package Medium = Water,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.GenericVolume (V=20),
    eta_sep=0.95,
    p_start=1e6, use_T_start=false, h_start=2.57563e6);

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance steamLine(
    redeclare package Medium = Water,
    R=1000);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph reheater(
    redeclare package Medium = Water,
    p=0.91e6, h=2.7e6, nPorts=1);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph drainTank(
    redeclare package Medium = Water,
    p=1e6, h=7.6e5, nPorts=1);

equation
  connect(wetSteam.ports[1], separator.port_a);
  connect(separator.port_b, steamLine.port_a);
  connect(steamLine.port_b, reheater.ports[1]);
  connect(separator.port_Liquid, drainTank.ports[1]);
  annotation (experiment(StopTime=100));
end DryingWetSteam;
