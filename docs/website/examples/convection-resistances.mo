model HeatedTube "Water flows through 0.1 m of a hot tube"
  import TRANSFORM.HeatAndMassTransfer;
  package Water = Modelica.Media.Water.StandardWater;
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature tube(T=400);
  HeatAndMassTransfer.Resistances.Heat.ConvectionMedia_singleNode film(
    redeclare package Medium = Water,
    p=10e5,
    v=1,
    dimension=0.020,
    dlength=0.1,
    redeclare model HeatTransferCoeff =
      HeatAndMassTransfer.ClosureRelations.HeatTransfer.Models.Nus_SinglePhase_2Region);
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature water(T=350);
equation
  connect(tube.port, film.port_a);
  connect(film.port_b, water.port);
  annotation (experiment(StopTime=1));
end HeatedTube;
