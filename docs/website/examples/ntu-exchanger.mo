model WaterCooler "Shell-and-tube cooler with a known conductance"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T hot(
    redeclare package Medium = Medium, m_flow=1, T=360, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium, m_flow=2, T=290, nPorts=1);

  TRANSFORM.HeatExchangers.EffectivenessNTU_HX cooler(
    redeclare package Medium_1 = Medium,
    redeclare package Medium_2 = Medium,
    redeclare model EffectivenessNTU =
        TRANSFORM.HeatExchangers.ClosureRelations.Models.EffectivenessNTU_Relations.ShellAndTube (n=1),
    UA=5000,
    R_1=5000,
    R_2=2500);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot_out(
    redeclare package Medium = Medium, p=1e5, T=330, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold_out(
    redeclare package Medium = Medium, p=1e5, T=305, nPorts=1);

equation
  connect(hot.ports[1], cooler.port_a1);
  connect(cooler.port_b1, hot_out.ports[1]);
  connect(cold.ports[1], cooler.port_a2);
  connect(cooler.port_b2, cold_out.ports[1]);
  annotation (experiment(StopTime=1));
end WaterCooler;
