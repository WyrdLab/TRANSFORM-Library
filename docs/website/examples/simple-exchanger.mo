model CoolerWithVolumes "Counter flow cooler whose hot inlet becomes 20 K hotter"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  Modelica.Blocks.Sources.Step T_hot(offset=340, height=20, startTime=200);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T hot(
    redeclare package Medium = Medium, m_flow=1, use_T_in=true, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium, m_flow=2, T=290, nPorts=1);

  TRANSFORM.HeatExchangers.Simple_HX cooler(
    redeclare package Medium_1 = Medium,
    redeclare package Medium_2 = Medium,
    nV=5,
    V_1=0.01,
    V_2=0.02,
    UA=5000,
    R_1=5000,
    R_2=2500,
    T_a_start_1=340,
    T_a_start_2=290,
    energyDynamics_1=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot_out(
    redeclare package Medium = Medium, p=1e5, T=320, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold_out(
    redeclare package Medium = Medium, p=1e5, T=300, nPorts=1);

equation
  connect(T_hot.y, hot.T_in);
  connect(hot.ports[1], cooler.port_a1);
  connect(cooler.port_b1, hot_out.ports[1]);
  connect(cold.ports[1], cooler.port_a2);
  connect(cooler.port_b2, cold_out.ports[1]);
  annotation (experiment(StopTime=400, Interval=1, Tolerance=1e-6));
end CoolerWithVolumes;
