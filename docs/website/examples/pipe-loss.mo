model OilThroughATube "Pressure drop of oil in a level tube with a loss at each end"
  package Medium = TRANSFORM.Media.Fluids.DOWTHERM.LinearDOWTHERM_A_95C;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=0.5, T=368.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.PipeLoss tube(
    redeclare package Medium = Medium,
    redeclare model Geometry =
      TRANSFORM.Fluid.ClosureRelations.Geometry.Models.PipeLossResistance.Circle(
        dimension_avg=0.025, dlength=3, roughness=2.5e-5),
    K_ab=1.5, K_ba=1.5);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=1e5, T=368.15, nPorts=1);

equation
  connect(inlet.ports[1], tube.port_a);
  connect(tube.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=1));
end OilThroughATube;
