model HeatedTank "An electric heater holds the temperature of the water that leaves a tank"
  import Modelica.Blocks.Types.Init;
  parameter Modelica.Units.SI.Mass m=200 "Water in the tank";
  parameter Modelica.Units.SI.MassFlowRate m_flow=0.5 "Flow through the tank";
  parameter Modelica.Units.SI.SpecificHeatCapacity cp=4180;
  parameter Modelica.Units.SI.Time tau=10 "Time constant of the sensor";

  Modelica.Units.SI.Temperature T_in=if time < 1500 then 293.15 else 288.15;
  Modelica.Units.SI.Temperature T(start=333.15, fixed=true) "Tank";
  Modelica.Units.SI.Temperature T_sensor(start=333.15, fixed=true) "Measurement";

  Modelica.Blocks.Sources.Step setPoint(offset=333.15, height=10, startTime=100);

  TRANSFORM.Controls.LimPID heater(
    k=2e4,                         // W for each K of control error
    Ti=100,
    Td=5,
    yMax=150e3, yMin=0,            // the heater cannot cool
    initType=Init.InitialOutput,
    y_start=83.6e3) "Output in W";

equation
  m*cp*der(T) = heater.y + m_flow*cp*(T_in - T);
  tau*der(T_sensor) = T - T_sensor;
  connect(setPoint.y, heater.u_s);
  heater.u_m = T_sensor;
  annotation (experiment(StopTime=3000, Interval=1, Tolerance=1e-6));
end HeatedTank;
