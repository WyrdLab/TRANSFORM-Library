model HotPlate "An electric plate loses its heat by radiation and convection"
  import TRANSFORM.HeatAndMassTransfer;
  HeatAndMassTransfer.BoundaryConditions.Heat.HeatFlow heater(Q_flow=1000);
  HeatAndMassTransfer.Resistances.Heat.Radiation radiation(surfaceArea=0.1, epsilon=0.8);
  HeatAndMassTransfer.Resistances.Heat.Convection convection(surfaceArea=0.1, alpha=10);
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature room(T=300);
equation
  connect(heater.port, radiation.port_a);
  connect(heater.port, convection.port_a);
  connect(radiation.port_b, room.port);
  connect(convection.port_b, room.port);
  annotation (experiment(StopTime=1));
end HotPlate;
