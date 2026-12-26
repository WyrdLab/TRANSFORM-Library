model HeaterTrip "Heater that is switched off for good at 100 degC"
  import Modelica.Units.SI;
  SI.Power P_demand=60e3 + 30*time "Rises slowly";
  SI.Power P "Heat into the body";
  Real T(start=60, fixed=true) "Temperature in degC";

  TRANSFORM.Blocks.Logical.Latch trip(u=T > 100);
  TRANSFORM.Blocks.Logical.LatchHold P_trip(
    u=P_demand, trigger=trip.y) "Power at the trip";
  TRANSFORM.Blocks.OffTimer sinceTrip(
    u=not trip.y) "Its input is false from the trip on";
  TRANSFORM.Blocks.TimerTotal hot(u=T > 90) "Time above 90 degC";

equation
  P = if trip.y then P_trip.y*exp(-sinceTrip.y/60) else P_demand;
  1e6*der(T) = P - 1000*(T - 20);
  annotation (experiment(StopTime=3000, Tolerance=1e-6));
end HeaterTrip;
