model InsulatedPipe "Heat loss of 10 m of insulated steel pipe"
  import TRANSFORM.HeatAndMassTransfer;
  import Modelica.Constants.pi;
  parameter Modelica.Units.SI.Length L=10;
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature steam(T=450);
  HeatAndMassTransfer.Resistances.Heat.Cylinder steel(L=L, r_in=0.025, r_out=0.030, lambda=16);
  HeatAndMassTransfer.Resistances.Heat.Contact gap(surfaceArea=2*pi*0.030*L, Rc_pp=0.002);
  HeatAndMassTransfer.Resistances.Heat.Cylinder insulation(L=L, r_in=0.030, r_out=0.080, lambda=0.05);
  HeatAndMassTransfer.Resistances.Heat.Convection air(surfaceArea=2*pi*0.080*L, alpha=8);
  HeatAndMassTransfer.BoundaryConditions.Heat.Temperature room(T=293.15);
equation
  connect(steam.port, steel.port_a);
  connect(steel.port_b, gap.port_a);
  connect(gap.port_b, insulation.port_a);
  connect(insulation.port_b, air.port_a);
  connect(air.port_b, room.port);
  annotation (experiment(StopTime=1));
end InsulatedPipe;
