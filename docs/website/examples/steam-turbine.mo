model TurbineAtPartLoad "Steam turbine whose inlet pressure falls from 60 to 42 bar"
  package Medium = Modelica.Media.Water.StandardWater;
  inner Modelica.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT steam(
    redeclare package Medium = Medium, use_p_in=true, T=773.15, nPorts=1);
  TRANSFORM.Fluid.Machines.SteamTurbine turbine(
    redeclare package Medium = Medium,
    m_flow_nominal=100, p_inlet_nominal=60e5, p_outlet_nominal=1e5, T_nominal=773.15,
    redeclare model Eta_wetSteam =
      TRANSFORM.Fluid.Machines.BaseClasses.WetSteamEfficiency.eta_Baumann (
        eta_nominal=0.88, alpha=0.8),
    eta_mech=0.98,
    p_a_start=60e5, p_b_start=1e5, T_a_start=773.15, T_b_start=373.15, m_flow_start=100);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph exhaust(
    redeclare package Medium = Medium, p=1e5, h=2.5e6, nPorts=1);
  Modelica.Mechanics.Rotational.Sources.ConstantSpeed generator(
    w_fixed=2*Modelica.Constants.pi*50);
  Modelica.Blocks.Sources.Ramp pressure(
    offset=60e5, height=-18e5, startTime=10, duration=10) "Inlet pressure";

equation
  connect(pressure.y, steam.p_in);
  connect(steam.ports[1], turbine.portHP);
  connect(turbine.portLP, exhaust.ports[1]);
  connect(turbine.shaft_b, generator.flange);
  annotation (experiment(StopTime=30, Tolerance=1e-6));
end TurbineAtPartLoad;
