model FuelRod "One rod of a water reactor, heated with 70 kW and then with 3.5 kW"
  parameter Real share[4]={0.17,0.33,0.33,0.17} "Shares of the power along the rod";
  TRANSFORM.Nuclear.FuelModels.Regions_3_FD2DCyl rod(
    redeclare package Material_1 = TRANSFORM.Media.Solids.UO2,
    redeclare package Material_2 = TRANSFORM.Media.Solids.Helium,
    redeclare package Material_3 = TRANSFORM.Media.Solids.ZrNb_E125,
    length=3.7, nZ=4,
    r_1_outer=0.0041, r_2_outer=0.00418, r_3_outer=0.00475,
    nR_1=8,
    T_start_1=900, T_start_2=700, T_start_3=620,
    energyDynamics=Modelica.Fluid.Types.Dynamics.SteadyStateInitial) "Pellet, helium gap, cladding";
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature surface[4](each T=610)
    "Outside of the cladding";
equation
  rod.Power_in = share*(if time < 10 then 70e3 else 3.5e3);
  connect(rod.heatPorts_b, surface.port);
  annotation (experiment(StopTime=60, Interval=0.1, Tolerance=1e-6));
end FuelRod;
