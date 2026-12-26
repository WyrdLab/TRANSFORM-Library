model CoolingCheck "Cooling body compared with its exact solution"
  import Modelica.Units.SI;
  parameter SI.Time tau = 50 "Time constant of the body";
  SI.Temperature T(start=400, fixed=true) "Temperature of the body";
  SI.Temperature T_exact = 300 + 100*exp(-time/tau) "Exact solution";
  TRANSFORM.Utilities.Diagnostics.AssertEquality check(
    threshold=0.1, message="Temperature is off by more than 0.1 K");
  TRANSFORM.Utilities.ErrorAnalysis.UnitTests unitTests(
    x={T}, x_reference={T_exact}, errorCalcs=true, errorExpected=0.1);
  TRANSFORM.Utilities.printToFile print(
    x=T, dtime=20, fileName="temperature.txt");

equation
  der(T) = (300 - T)/tau;
  check.u1 = T;
  check.u2 = T_exact;
  annotation (experiment(StopTime=100, Tolerance=1e-6));
end CoolingCheck;
