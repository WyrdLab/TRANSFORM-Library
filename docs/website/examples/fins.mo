model HeatSink "Aluminum plate of 0.1 m by 0.1 m with 20 flat fins in air"
  import TRANSFORM.HeatAndMassTransfer;
  parameter Integer n=20 "Number of fins";
  parameter Modelica.Units.SI.CoefficientOfHeatTransfer alpha=30;
  HeatAndMassTransfer.FinEfficiency.StraightRectangular oneFin(
    alpha=alpha,
    lambda=200,
    th=0.001,
    L=0.030 + 0.001/2,
    W=0.1);
  HeatAndMassTransfer.Resistances.Heat.Fin fins(
    eta=oneFin.eta,
    surfaceArea=n*oneFin.surfaceArea,
    alpha=alpha);
  HeatAndMassTransfer.Resistances.Heat.Convection between(
    surfaceArea=0.1*0.1 - n*0.001*0.1,
    alpha=alpha);
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature plate(T=340);
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature air(T=300);
equation
  connect(plate.port, fins.port_a);
  connect(plate.port, between.port_a);
  connect(fins.port_b, air.port);
  connect(between.port_b, air.port);
  annotation (experiment(StopTime=1));
end HeatSink;
