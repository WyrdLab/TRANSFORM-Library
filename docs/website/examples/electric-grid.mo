model PlantOnGrid "Four equal units and a load on a grid"
  TRANSFORM.Electrical.Sources.PowerSource unit(W=50e6) "One of four units";
  TRANSFORM.Electrical.parallelElecPower units(nParallel=4);

  TRANSFORM.Electrical.Sources.PowerSource load(
    use_port=true,
    W_input=if time < 10 then -140e6 else -260e6) "A negative power is a load";

  TRANSFORM.Electrical.Sensors.PowerSensor toGrid;
  TRANSFORM.Electrical.Sensors.FrequencySensor frequency;

  TRANSFORM.Electrical.Grid grid(
    f_nominal=60,
    Q_nominal=2000e6,
    droop=0.04) "4 % higher frequency when it receives 2000 MW";

equation
  connect(unit.port, units.parallelFlow);
  connect(units.singleFlow, toGrid.port_a);
  connect(load.port, toGrid.port_a);
  connect(toGrid.port_b, grid.port);
  connect(frequency.port, grid.port);
  annotation (experiment(StopTime=20, Interval=0.1));
end PlantOnGrid;
