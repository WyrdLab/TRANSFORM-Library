model ThreeResistancesInALine "Flow between two tanks through a valve with a spring, a cooler and a filter"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT upstream(
    redeclare package Medium = Medium,
    p=1.2e5, T=293.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.PressureLoss springValve(
    redeclare package Medium = Medium,
    dp0=5e3) "The spring takes 5 kPa at any flow";

  TRANSFORM.Fluid.FittingsAndResistances.NominalLoss cooler(
    redeclare package Medium = Medium,
    dp_nominal=1e4, m_flow_nominal=2,
    p_nominal=1.2e5, T_nominal=293.15) "Data sheet: 10 kPa at 2 kg/s";

  TRANSFORM.Fluid.FittingsAndResistances.SpecifiedResistance filter(
    redeclare package Medium = Medium,
    R=5e3) "Laminar flow in fine pores: 5 kPa for each kg/s";

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT downstream(
    redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);

equation
  connect(upstream.ports[1], springValve.port_a);
  connect(springValve.port_b, cooler.port_a);
  connect(cooler.port_b, filter.port_a);
  connect(filter.port_b, downstream.ports[1]);
  annotation (experiment(StopTime=1));
end ThreeResistancesInALine;
