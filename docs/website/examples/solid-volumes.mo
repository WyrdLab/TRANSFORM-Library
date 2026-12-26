model PlateCooling "Steel plate cooled by air and water spray on both sides"
  import TRANSFORM.HeatAndMassTransfer;
  parameter Modelica.Units.SI.Area area=0.5;
  HeatAndMassTransfer.Volumes.SimpleWall plate(
    redeclare package Material = TRANSFORM.Media.Solids.CustomSolids.Lambda_20_d_8000_cp_500,
    th=0.010,
    surfaceArea=area,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    T_start=400);
  HeatAndMassTransfer.Resistances.Heat.Convection film[2](each surfaceArea=area, each alpha=500);
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature spray[2](each T=300);
equation
  connect(plate.port_a, film[1].port_a);
  connect(plate.port_b, film[2].port_a);
  connect(film.port_b, spray.port);
  annotation (experiment(StopTime=45));
end PlateCooling;
