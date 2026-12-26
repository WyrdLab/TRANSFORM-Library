model LaminarChannels "Developed value in a flat channel, inlet effect in a round tube"
  import F = TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow;
  // Water in a channel of a cold plate, 2 mm by 10 mm, far from the inlet
  parameter Modelica.Units.SI.Length a=0.002 "Shorter side";
  parameter Modelica.Units.SI.Length b=0.010 "Longer side";
  parameter Modelica.Units.SI.Length D_h=2*a*b/(a + b) "Hydraulic diameter";
  parameter Modelica.Units.SI.ThermalConductivity lambda=0.6 "Conductivity of the water";
  Modelica.Units.SI.NusseltNumber Nu_channel=F.Nu_Laminar_Local_Developed_Rectangular(
    AR=a/b, constantTwall=false);
  Modelica.Units.SI.CoefficientOfHeatTransfer alpha=Nu_channel*lambda/D_h;

  // Oil in a round tube of 20 mm, from 0.1 to 10 m behind the start of heating
  Modelica.Units.SI.Length x=0.1 + 9.9*time;
  Modelica.Units.SI.NusseltNumber Nu_tube=F.Nu_Laminar_Local_Developed_Circular(
    Re=500, Pr=200, x=x, dimension=0.02, constantTwall=false);
  annotation (experiment(StopTime=1));
end LaminarChannels;
