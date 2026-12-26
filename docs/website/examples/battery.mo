model BatteryShift "A battery stores a surplus for 5 h and gives it back later"
  TRANSFORM.Electrical.Batteries.SimpleBattery battery(
    capacity_max=100e6,             // W.h
    capacityFrac_start=0.2,
    chargePower_max=25e6,
    dischargePower_max=25e6);

  TRANSFORM.Electrical.Sources.FrequencySource grid;

  // Wanted power: 30 MW into the battery, then 40 MW out of it
  Modelica.Blocks.Sources.RealExpression wanted(
    y=if time < 5*3600 then 30e6 else -40e6);

equation
  connect(wanted.y, battery.W_setpoint);
  connect(battery.port, grid.port);
  annotation (experiment(StopTime=43200, Interval=60, Tolerance=1e-6));
end BatteryShift;
