model LevelControl "A pump holds the level of a tank while the flow out of it doubles"
  parameter Modelica.Units.SI.Area area=2 "Cross section of the tank";
  Modelica.Units.SI.VolumeFlowRate V_out=if time < 100 then 0.02 else 0.04;
  Modelica.Units.SI.Height level(start=3, fixed=true) "Level in the tank";

  Modelica.Blocks.Sources.Constant setPoint(k=3);

  TRANSFORM.Controls.PI_Control pump(
    k=0.04, Ti=200,                // m3/s for each m of level
    initType=Modelica.Blocks.Types.Init.InitialOutput,
    y_start=0.02) "Output: flow into the tank in m3/s";

equation
  area*der(level) = pump.y - V_out;
  connect(setPoint.y, pump.u_s);
  pump.u_m = level;
  annotation (experiment(StopTime=1500, Interval=1, Tolerance=1e-8));
end LevelControl;
