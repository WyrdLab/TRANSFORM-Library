model AirVessel "A closed vessel without heat loss is filled with compressed air"
  package Medium = Modelica.Media.Air.SimpleAir;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T compressor(
    redeclare package Medium = Medium,
    m_flow=0.02, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Volumes.SimpleVolume vessel(
    redeclare package Medium = Medium,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.GenericVolume
        (V=2),
    p_start=1e5, T_start=293.15,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

equation
  connect(compressor.ports[1], vessel.port_a);
  annotation (experiment(StopTime=100));
end AirVessel;
