model ReactorCore "Core of 50 000 fuel pins: the reactivity rises by 0.001 at 100 s"
  package Water = Modelica.Media.Water.StandardWater;
  parameter Real rho_0(fixed=false, start=0) "Reactivity that holds the nominal power";
  inner TRANSFORM.Fluid.SystemTF systemTF;
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(redeclare package Medium = Water,
    m_flow=15000, T=565, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(redeclare package Medium = Water,
    p=155e5, T=600, nPorts=1);
  TRANSFORM.Nuclear.CoreSubchannels.Regions_3 core(
    redeclare package Medium = Water,
    redeclare package Material_1 = TRANSFORM.Media.Solids.UO2,
    redeclare package Material_2 = TRANSFORM.Media.Solids.Helium,
    redeclare package Material_3 = TRANSFORM.Media.Solids.ZrNb_E125,
    nParallel=50000,
    redeclare model Geometry =
        TRANSFORM.Nuclear.ClosureRelations.Geometry.Models.CoreSubchannels.SquareSubChannel (
        rs_outer={0.0041,0.00418,0.00475}, nRs={6,3,3}, pitch=0.0126,
        length=3.7, angle=Modelica.Constants.pi/2, nV=6),
    redeclare model HeatTransfer =
        TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface.Nus_SinglePhase_2Region,
    Q_nominal=3e9, SF_start_power={0.08,0.18,0.24,0.24,0.18,0.08},
    alpha_fuel=-3e-5, alpha_coolant=-3e-4, Teffref_fuel=900, Teffref_coolant=580,
    rho_input=rho_0 + (if time < 100 then 0 else 1e-3),
    p_a_start=155.5e5, p_b_start=155e5, m_flow_a_start=15000,
    T_a_start=565, T_b_start=600, T_start_1=900, T_start_2=700, T_start_3=620,
    energyDynamics=Modelica.Fluid.Types.Dynamics.SteadyStateInitial,
    energyDynamics_fuel=Modelica.Fluid.Types.Dynamics.SteadyStateInitial);
initial equation
  core.kinetics.Q_total = core.Q_nominal;
equation
  connect(inlet.ports[1], core.port_a);
  connect(core.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=300, Interval=0.5, Tolerance=1e-6));
end ReactorCore;
