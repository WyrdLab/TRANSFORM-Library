model PumpTrip "Coolant pump that loses its motor in a closed loop"
  package Medium = Modelica.Media.Water.StandardWater;
  package Sets = TRANSFORM.Fluid.Machines.BaseClasses.PumpCharacteristics.HomologousSets;
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT suction(
    redeclare package Medium = Medium, p=150e5, T=563.15, nPorts=1);
  TRANSFORM.Fluid.Machines.TurboPump_homologouscurves pump(
    redeclare package Medium = Medium,
    redeclare model HomoSet = Sets.LOFT,
    m_flow_nominal=250, dp_nominal=6e5, d_nominal=745.4, eta_nominal=0.8,
    omega_nominal=Modelica.Units.Conversions.from_rpm(3530),
    p_a_start=150e5, p_b_start=156e5, T_a_start=563.15, m_flow_start=250);
  TRANSFORM.Fluid.FittingsAndResistances.NominalLoss circuit(
    redeclare package Medium = Medium,
    m_flow_nominal=250, dp_nominal=6e5, d_nominal=746.7);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT discharge(
    redeclare package Medium = Medium, p=150e5, T=563.15, nPorts=1);
  Modelica.Mechanics.Rotational.Components.Inertia rotor(
    J=20, w(start=pump.omega_nominal, fixed=true), phi(start=0, fixed=true));
  Modelica.Mechanics.Rotational.Sources.Torque motor;
  Modelica.Blocks.Sources.Step torque(
    offset=pump.tau_nominal, height=-pump.tau_nominal, startTime=5);

equation
  connect(suction.ports[1], pump.port_a);
  connect(pump.port_b, circuit.port_a);
  connect(circuit.port_b, discharge.ports[1]);
  connect(torque.y, motor.tau);
  connect(motor.flange, rotor.flange_a);
  connect(rotor.flange_b, pump.shaft);
  annotation (experiment(StopTime=30, Tolerance=1e-6));
end PumpTrip;
