model HeatedChannel "Water channel with a cosine profile of the power"
  package Water = Modelica.Media.Water.ConstantPropertyLiquidWater;
  parameter Integer n=8 "Number of volumes";
  parameter Real x[n]={sin(Modelica.Constants.pi*(i - 0.5)/n) for i in 1:n} "Shape, not scaled";
  inner TRANSFORM.Fluid.SystemTF systemTF;
  TRANSFORM.Nuclear.PowerProfiles.GenericPowerProfile profile(nNodes=n, Q_shape=x/sum(x));
  TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat.HeatFlow_multi heater(nPorts=n,
    use_port=true);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(redeclare package Medium = Water,
    m_flow=0.3, T=300, nPorts=1);
  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface channel(
    redeclare package Medium = Water,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe (
        dimension=0.012, length=3.6, nV=n),
    use_HeatTransfer=true, p_a_start=2e5, T_a_start=300, m_flow_a_start=0.3);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(redeclare package Medium = Water,
    p=2e5, T=300, nPorts=1);
equation
  profile.Q_total = if time < 10 then 30e3 else 60e3;
  connect(profile.Q_totalshaped, heater.Q_flow_ext);
  connect(heater.port, channel.heatPorts[:, 1]);
  connect(inlet.ports[1], channel.port_a);
  connect(channel.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=60));
end HeatedChannel;
