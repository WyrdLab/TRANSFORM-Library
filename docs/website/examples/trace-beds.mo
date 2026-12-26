model DelayBed "Iodine and xenon in helium pass a bed of charcoal and decay in it"
  package Helium = Modelica.Media.IdealGases.SingleGases.He(
    extraPropertiesNames={"I135", "Xe135"});
  inner TRANSFORM.Fluid.System system;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Helium,
    m_flow=0.001, T=300, C={1e16, 0}, nPorts=1);  // atoms per kg of helium

  TRANSFORM.Fluid.TraceComponents.TraceDecayAdsorberBed bed(
    redeclare package Medium = Helium,
    nV=20,
    lambdas=log(2) ./ {23760, 32760},    // half-lives of 6.6 h and 9.1 h
    parents=[0, 0; 1, 0],                // xenon forms from iodine
    Qs_decay={3.07e-13, 9.1e-14},        // J per decay
    K={2, 1},                            // m3/kg; iodine stays twice as long
    iC=2, tau_res=24*3600,               // xenon stays 24 h
    R=1e6,
    energyDynamics=Modelica.Fluid.Types.Dynamics.SteadyState,
    T_a_start=300);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Helium,
    p=1e5, T=300, nPorts=1);

equation
  connect(inlet.ports[1], bed.port_a);
  connect(bed.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=1));
end DelayBed;
