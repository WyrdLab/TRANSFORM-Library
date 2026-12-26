model TritiumRelease "Tritium and hydrogen enter a layer and leave it to a purge gas"
  import TRANSFORM.HeatAndMassTransfer;
  HeatAndMassTransfer.BoundaryConditions.Mass.MassFlow source(nC=2, n_flow={2e-9,5e-6});
  HeatAndMassTransfer.Volumes.UnitVolume_wTraceMass layer(
    nC=2,
    V=1e-3,
    d=2000,
    cp=1000,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    traceDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    C_start={0,0});
  HeatAndMassTransfer.Resistances.Mass.Convection film(nC=2, surfaceArea=0.1, alphaM={1e-4,2e-4});
  HeatAndMassTransfer.BoundaryConditions.Mass.Concentration purge(nC=2, C={0,0.05});
equation
  connect(source.port, layer.portM);
  connect(layer.portM, film.port_a);
  connect(film.port_b, purge.port);
  annotation (experiment(StopTime=100));
end TritiumRelease;
