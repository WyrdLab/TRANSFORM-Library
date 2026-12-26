model GasStripper "Helium strips tritium from water; iodine stays in the water"
  package Water = Modelica.Media.Water.StandardWater(
    extraPropertiesNames={"tritium", "iodine"});
  package Helium = Modelica.Media.IdealGases.SingleGases.He(
    extraPropertiesNames={"tritium"});
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T water_in(
    redeclare package Medium = Water,
    m_flow=2, T=300, C={5e-8, 2e-8}, nPorts=1);   // mol/kg

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T helium_in(
    redeclare package Medium = Helium,
    m_flow=0.01, T=300, nPorts=1);

  TRANSFORM.Fluid.TraceComponents.TraceSeparator stripper(
    redeclare package Medium = Water,
    redeclare package Medium_carrier = Helium,
    iSep={1},                            // tritium in the water ...
    iCar={1},                            // ... becomes tritium in the helium
    eta={0.9});

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT water_out(
    redeclare package Medium = Water,
    p=1e5, T=300, nPorts=2);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT helium_out(
    redeclare package Medium = Helium,
    p=1e5, T=300, nPorts=1);

equation
  connect(water_in.ports[1], stripper.port_a);
  connect(stripper.port_b, water_out.ports[1]);
  connect(stripper.port_sepFluid, water_out.ports[2]);  // no flow by default
  connect(helium_in.ports[1], stripper.port_a_carrier);
  connect(stripper.port_b_carrier, helium_out.ports[1]);
  annotation (experiment(StopTime=1));
end GasStripper;
