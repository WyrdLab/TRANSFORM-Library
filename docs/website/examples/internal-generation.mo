model HeatAndTraceInFluid "Heat and a decaying trace substance form in the fluid of 50 channels"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater(
    extraPropertiesNames={"N16"}, C_nominal={1e10});
  package Closure = TRANSFORM.Fluid.ClosureRelations;
  inner TRANSFORM.Fluid.SystemTF systemTF;
  parameter Real lambda(unit="1/s") = log(2)/7.13 "Decay constant";

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(redeclare package Medium = Medium,
    m_flow=50, T=293.15, nPorts=1);

  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface channels(redeclare package Medium = Medium,
    nParallel=50,
    redeclare model Geometry = Closure.Geometry.Models.DistributedVolume_1D.StraightPipe(
      dimension=0.02, length=2, nV=10),
    redeclare model InternalHeatGen =
      Closure.InternalVolumeHeatGeneration.Models.DistributedVolume_1D.VolumetricHeatGeneration(
        q_ppp=1e8),                      // W/m3 of fluid
    redeclare model InternalTraceGen =
      Closure.InternalTraceGeneration.Models.DistributedVolume_Trace_1D.GenericTraceGeneration(
        mC_gens={{1e12 - lambda*channels.mCs[i, 1]*50} for i in 1:10}),  // atoms/s
    p_a_start=1e5, T_a_start=293.15, m_flow_a_start=50);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(redeclare package Medium = Medium,
    p=1e5, T=293.15, nPorts=1);

equation
  connect(inlet.ports[1], channels.port_a);
  connect(channels.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=100));
end HeatAndTraceInFluid;
