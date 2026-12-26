model HeliumTurbine "Helium turbine while the pressure behind it rises"
  package Medium = Modelica.Media.IdealGases.SingleGases.He;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT inlet(
    redeclare package Medium = Medium, p=70e5, T=1123.15, nPorts=1);
  TRANSFORM.Fluid.Machines.Turbine_SinglePhase_Stodola turbine(
    redeclare package Medium = Medium,
    m_flow_nominal=100, p_inlet_nominal=70e5, p_outlet_nominal=28e5, T_nominal=1123.15,
    eta_is=0.9, eta_mech=0.98,
    p_a_start=70e5, p_b_start=28e5, T_a_start=1123.15, m_flow_start=100);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium, use_p_in=true, T=800, nPorts=1);
  Modelica.Mechanics.Rotational.Sources.ConstantSpeed generator(
    w_fixed=2*Modelica.Constants.pi*50);
  Modelica.Blocks.Sources.Ramp pressure(
    offset=28e5, height=21e5, startTime=10, duration=10) "Outlet pressure";

equation
  connect(inlet.ports[1], turbine.port_a);
  connect(turbine.port_b, outlet.ports[1]);
  connect(pressure.y, outlet.p_in);
  connect(turbine.shaft_b, generator.flange);
  annotation (experiment(StopTime=30, Tolerance=1e-6));
end HeliumTurbine;
