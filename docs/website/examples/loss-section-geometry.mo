model SlotAndTube "The same oil flow through a flat slot and through a round tube"
  package Medium = TRANSFORM.Media.Fluids.DOWTHERM.LinearDOWTHERM_A_95C;
  import S = TRANSFORM.Fluid.ClosureRelations.Geometry.Models.PipeLossResistance;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=0.01, T=368.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.PipeLoss slot(
    redeclare package Medium = Medium,
    redeclare model Geometry = S.Rectangle (a0=0.03, b0=0.003, dlength=2));

  TRANSFORM.Fluid.FittingsAndResistances.PipeLoss tube(
    redeclare package Medium = Medium,
    redeclare model Geometry = S.Circle (
        use_Dimension=false,
        crossArea_avg=0.03*0.003,
        perimeter_avg=2*(0.03 + 0.003),
        dlength=2));

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=1e5, T=368.15, nPorts=1);

equation
  connect(inlet.ports[1], slot.port_a);
  connect(slot.port_b, tube.port_a);
  connect(tube.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=1));
end SlotAndTube;
