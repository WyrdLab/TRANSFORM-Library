model PowerRise "Power that rises smoothly and is split over four volumes"
  TRANSFORM.Blocks.Sources.EasingRamp power(
    height=1, duration=60, offset=1, startTime=10) "Power in units of 100 kW";
  TRANSFORM.Blocks.ShapeFactor shape(
    n=4, SF_start={1,3,3,1}/8) "Shares of the four volumes";
  TRANSFORM.Blocks.IntegratorWithReset energy(
    k=1e5, reset=TRANSFORM.Types.Reset.Parameter) "Energy in J";
  Modelica.Blocks.Sources.BooleanStep restart(startTime=70);

equation
  connect(power.y, shape.u);
  connect(power.y, energy.u);
  connect(restart.y, energy.trigger);
  annotation (experiment(StopTime=100, Tolerance=1e-6));
end PowerRise;
