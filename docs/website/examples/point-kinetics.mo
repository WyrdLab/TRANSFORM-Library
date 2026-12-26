model RodWithdrawal "Reactor power after a control rod is moved out, with the fuel temperature as feedback"
  parameter Modelica.Units.SI.Power Q0=100e6 "Power at the start";
  parameter Modelica.Units.SI.Temperature T0=900 "Fuel temperature at the start";
  parameter Modelica.Units.SI.Temperature Tc=580 "Coolant temperature, constant";
  parameter Modelica.Units.SI.ThermalConductance UA=Q0/(T0 - Tc) "From fuel to coolant";
  parameter Modelica.Units.SI.HeatCapacity C=5*UA "Heat capacity of the fuel, time constant 5 s";
  Modelica.Units.SI.Temperature T(start=T0, fixed=true) "Fuel temperature";
  TRANSFORM.Nuclear.ReactorKinetics.PointKinetics_L1_powerBased kinetics(
    Q_nominal=Q0,
    Lambda_start=2e-5,
    energyDynamics=TRANSFORM.Types.Dynamics.FixedInitial,
    rho_input=if time < 10 then 0 else 1e-3,
    nFeedback=1,
    alphas_feedback={-2.5e-5},
    vals_feedback={T},
    vals_feedback_reference={T0});
equation
  C*der(T) = kinetics.Q_total - UA*(T - Tc);
  annotation(experiment(StopTime=600, Tolerance=1e-6));
end RodWithdrawal;
