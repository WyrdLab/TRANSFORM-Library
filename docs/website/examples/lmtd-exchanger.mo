model NeededConductance "Conductance that a counter flow cooler needs for a given heat flow"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T hot(
    redeclare package Medium = Medium, m_flow=1, T=360, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium, m_flow=2, T=290, nPorts=1);

  TRANSFORM.HeatExchangers.LMTD_HX_UA cooler(
    redeclare package Medium_1 = Medium,
    redeclare package Medium_2 = Medium,
    counterCurrent=true,
    Q_flow0=180e3,
    T_start_1=340,
    T_start_2=300,
    m_flow_start_1=1,
    m_flow_start_2=2);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot_out(
    redeclare package Medium = Medium, p=1e5, T=320, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold_out(
    redeclare package Medium = Medium, p=1e5, T=310, nPorts=1);

equation
  connect(hot.ports[1], cooler.port_a1);
  connect(cooler.port_b1, hot_out.ports[1]);
  connect(cold.ports[1], cooler.port_a2);
  connect(cooler.port_b2, cold_out.ports[1]);
  annotation (experiment(StopTime=1));
end NeededConductance;
