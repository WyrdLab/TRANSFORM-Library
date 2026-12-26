model FlowAndPressureDrop "Water at 20 degC in a steel pipe of 25 mm and 10 m that rises by 2 m"
  import F =
    TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.TubesAndConduits.SinglePhase.LaminarTurbulent_MSLDetailed;
  parameter F.dp_IN_con pipe(
    diameter_a=0.025, diameter_b=0.025, length=10,
    roughness_a=2.5e-5, roughness_b=2.5e-5) "Geometry at both ends";
  parameter F.dp_IN_var water(
    rho_a=998.2, rho_b=998.2, mu_a=1.002e-3, mu_b=1.002e-3) "Fluid at both ends";

  Modelica.Units.SI.MassFlowRate m_flow=time - 0.5 "From -0.5 to 0.5 kg/s";
  Modelica.Units.SI.PressureDifference dp=F.dp_DP(pipe, water, m_flow) "Friction";
  Modelica.Units.SI.MassFlowRate m_back=F.dp_MFLOW(pipe, water, dp) "Flow from this friction";
  Modelica.Units.SI.PressureDifference dp_total=F.dp_DP_staticHead(
    pipe, water, m_flow, m_flow_small=0.001, g_times_height_ab=9.80665*2) "With static head";
  annotation (experiment(StopTime=1));
end FlowAndPressureDrop;
