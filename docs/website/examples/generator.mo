model IslandGenerator "A turbine and a generator feed a load without a grid"
  TRANSFORM.Electrical.PowerConverters.Generator generator(
    nPoles=2,                       // 2 pole pairs: 1800 rpm at 60 Hz
    eta=0.98,
    J=2e4,                          // rotor of generator and turbine
    f_start=60,
    omega_m(fixed=true));           // start exactly at f_start

  Modelica.Mechanics.Rotational.Sources.Torque turbine;

  TRANSFORM.Electrical.Sources.PowerSource load(
    use_port=true,
    W_input=if time < 5 then -98e6 else -88.2e6);

equation
  turbine.tau = 100e6/generator.omega_m;   // constant shaft power, 100 MW
  connect(turbine.flange, generator.shaft);
  connect(generator.port, load.port);
  annotation (experiment(StopTime=7, Interval=0.01, Tolerance=1e-6));
end IslandGenerator;
