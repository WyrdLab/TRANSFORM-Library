model BranchOffAPipe "A 45 degree branch takes a quarter of the water out of a pipe"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT supply(
    redeclare package Medium = Medium,
    p=3e5, T=293.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.TeeJunctionVolumeLoss tee(
    redeclare package Medium = Medium,
    V=2e-4, d_run=0.05, d_branch=0.04,
    angle=Modelica.Units.Conversions.from_deg(45),
    p_start=3e5, T_start=293.15,
    Rnom=1e3);                           // Pa per kg/s, only for the start

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T straight(
    redeclare package Medium = Medium,
    m_flow=-3, T=293.15, nPorts=1);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T branch(
    redeclare package Medium = Medium,
    m_flow=-1, T=293.15, nPorts=1);

  Modelica.Units.SI.PressureDifference dp_run=tee.port_1.p - tee.port_2.p;
  Modelica.Units.SI.PressureDifference dp_branch=tee.port_1.p - tee.port_3.p;

equation
  connect(supply.ports[1], tee.port_1);
  connect(tee.port_2, straight.ports[1]);
  connect(tee.port_3, branch.ports[1]);
  annotation (experiment(StopTime=1));
end BranchOffAPipe;
