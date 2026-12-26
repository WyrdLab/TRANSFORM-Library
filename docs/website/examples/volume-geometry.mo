model UprightVessel "Warm water enters a full upright vessel at the bottom"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=2, T=333.15, nPorts=1);

  TRANSFORM.Fluid.Volumes.SimpleVolume vessel(
    redeclare package Medium = Medium,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    p_start=2e5, T_start=293.15,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.LumpedVolume.Cylinder (
        crossArea=0.2,
        length=3,
        angle=Modelica.Constants.pi/2));

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance valve(
    redeclare package Medium = Medium,
    R=1e4);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

equation
  connect(inlet.ports[1], vessel.port_a);
  connect(vessel.port_b, valve.port_a);
  connect(valve.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=300));
end UprightVessel;
