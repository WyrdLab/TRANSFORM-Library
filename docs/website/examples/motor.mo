model FanDrive "A DC motor starts a fan with a rising voltage"
  TRANSFORM.Mechanics.SimpleMotor motor(
    Rm=0.5,
    Lm=5e-3,
    kT=2.5,
    Jm=0.1,
    J(phi(start=0, fixed=true), w(start=0, fixed=true)),   // at rest
    L(i(start=0, fixed=true)));                            // no current

  Modelica.Blocks.Sources.Ramp voltage(height=400, duration=5) "V";

  Modelica.Mechanics.Rotational.Components.Inertia fan(J=0.4);
  Modelica.Mechanics.Rotational.Sources.QuadraticSpeedDependentTorque air(
    tau_nominal=-100,               // brakes with 100 N.m ...
    w_nominal=150) "... at 150 rad/s";

equation
  connect(voltage.y, motor.inPort);
  connect(motor.flange_b, fan.flange_a);
  connect(fan.flange_b, air.flange);
  annotation (experiment(StopTime=10, Interval=0.01, Tolerance=1e-6));
end FanDrive;
