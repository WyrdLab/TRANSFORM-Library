model Charge "Hot salt fills a storage tank from the top"
  package Salt = TRANSFORM.Media.Fluids.NaNO3KNO3.LinearNaNO3KNO3_6040mass_pT;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.Volumes.Thermocline tank(
    redeclare package Medium = Salt,
    A=20, length=10,
    levelFrac_start=0.1,
    T_start_upper=838.15,
    T_start_lower=563.15,
    m_flow_upper=50);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot(
    redeclare package Medium = Salt,
    p=2e5, T=838.15, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold(
    redeclare package Medium = Salt,
    p=2e5, T=563.15, nPorts=1);

equation
  connect(hot.ports[1], tank.port_upper);
  connect(cold.ports[1], tank.port_lower);
  annotation (experiment(StopTime=3600, Tolerance=1e-6));
end Charge;
