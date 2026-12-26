model BufferTank "A burner that runs at 30 to 100 % or not at all keeps a tank warm"
  import Modelica.Blocks.Types.Init;
  import Modelica.Blocks.Types.SimpleController;
  parameter Modelica.Units.SI.HeatCapacity C=500*4180 "500 kg of water";
  parameter Modelica.Units.SI.Power Q_max=20e3 "Full power of the burner";
  Modelica.Units.SI.Power Q_load=if time < 24000 then 3e3 else 12e3;
  Modelica.Units.SI.Temperature T(start=333.15, fixed=true) "Tank";

  Modelica.Blocks.Sources.Constant setPoint(k=333.15);

  TRANSFORM.Controls.LimPID_Hysteresis burner(
    controllerType=SimpleController.PI,
    k=0.1, Ti=2000,                // 10 % of full power for each K
    yMax=1, yMin=0.3,              // while it runs
    eOn=3, eOff=-3,                // on 3 K below, off 3 K above the set point
    initType=Init.InitialState);

equation
  C*der(T) = Q_max*burner.y - Q_load;
  connect(setPoint.y, burner.u_s);
  burner.u_m = T;
  annotation (experiment(StopTime=43200, Interval=10, Tolerance=1e-6));
end BufferTank;
