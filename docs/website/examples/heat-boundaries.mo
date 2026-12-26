model HeatedPlates "Three equal plates share one heater; one plate is modeled"
  import TRANSFORM.HeatAndMassTransfer;
  import Modelica.Units.SI;
  parameter SI.HeatFlowRate Q=1500 "Heat for all three plates";
  HeatAndMassTransfer.BoundaryConditions.Heat.HeatFlow heater(
    use_port=true,
    Q_flow_ext=Q*min(1, time/60));
  HeatAndMassTransfer.BoundaryConditions.Heat.ParallelFlow split(nParallel=3);
  HeatAndMassTransfer.Sensors.HeatFlowRate onePlate;
  HeatAndMassTransfer.Volumes.UnitVolume plate(
    V=2e-4,
    d=8000,
    cp=500,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    T_start=300);
  HeatAndMassTransfer.Resistances.Heat.Convection film(surfaceArea=0.1, alpha=100);
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature air(T=300);
equation
  connect(heater.port, split.port_1);
  connect(split.port_n, onePlate.port_a);
  connect(onePlate.port_b, plate.port);
  connect(plate.port, film.port_a);
  connect(film.port_b, air.port);
  annotation (experiment(StopTime=120));
end HeatedPlates;
