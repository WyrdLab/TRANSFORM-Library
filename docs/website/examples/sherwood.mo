model DissolvingTube "A substance dissolves from the wall of a tube into water"
  package Medium = Modelica.Media.Water.StandardWater;
  parameter Integer n=2 "Segments";
  parameter Modelica.Units.SI.Length D=0.02 "Diameter";
  TRANSFORM.HeatAndMassTransfer.Resistances.Mass.ConvectionMedia film(
    redeclare package Medium = Medium, n=n, nC=1,
    states=Medium.setState_pT(fill(2e5, n), fill(300, n)), Ts_wall=fill(300, n),
    m_flows=fill(0.3, n), dimensions=fill(D, n), dlengths=fill(0.5, n),
    redeclare model MassTransferCoeff =
      TRANSFORM.HeatAndMassTransfer.ClosureRelations.MassTransfer.Models.Shs_SinglePhase_Overall(
        Ds_ab=fill(1.5e-9, n, 1)));
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Mass.Concentration wall[n](each nC=1, each C={1});
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Mass.Concentration water[n](each nC=1, each C={0});
equation
  connect(wall.port, film.port_a);
  connect(film.port_b, water.port);
end DissolvingTube;
