model AirCompressor "Compressor at constant speed, the outlet pressure rises"
  package Air = Modelica.Media.Air.DryAirNasa;
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT inlet(
    redeclare package Medium = Air, p=101325, T=288.15, nPorts=1);
  TRANSFORM.Fluid.Machines.Compressor compressor(
    redeclare package Medium = Air,
    p_a_start=101325, T_a_start=288.15,
    p_outlet_nominal=4*101325, m_flow_nominal=20, N_nominal=9000,
    eta_is_nominal=0.84);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Air, use_p_in=true, T=450, nPorts=1);
  Modelica.Mechanics.Rotational.Sources.ConstantSpeed motor(
    w_fixed=Modelica.Units.Conversions.from_rpm(9000));
  Modelica.Blocks.Sources.Ramp pressure(
    offset=4*101325, height=0.4*101325, duration=10);
equation
  connect(inlet.ports[1], compressor.port_a);
  connect(compressor.port_b, outlet.ports[1]);
  connect(motor.flange, compressor.shaft_a);
  connect(pressure.y, outlet.p_in);
  annotation (experiment(StopTime=10));
end AirCompressor;
