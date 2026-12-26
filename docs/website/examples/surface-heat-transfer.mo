model LaminarInlet "Heat from the wall of a tube to air near the inlet, laminar flow"
  package Medium = Modelica.Media.Air.DryAirNasa;
  parameter Integer n=4;
  TRANSFORM.HeatAndMassTransfer.Resistances.Heat.ConvectionMedia convection(
    redeclare package Medium = Medium, n=n,
    states=Medium.setState_pTX(fill(1e5, n), convection.port_b.T),
    m_flows=fill(4e-4, n), dimensions=fill(0.02, n), dlengths=fill(0.1, n),
    redeclare model HeatTransferCoeff =
      TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Models.Nus_SinglePhase_2Region);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature wall[n](each T=350);
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.Temperature air[n](each T=300);
equation
  connect(wall.port, convection.port_a);
  connect(convection.port_b, air.port);
  annotation(experiment(StopTime=1));
end LaminarInlet;
