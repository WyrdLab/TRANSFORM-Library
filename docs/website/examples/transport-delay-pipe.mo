model DelayedStep "Warm water travels through a pipe"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  Modelica.Blocks.Sources.Step T_in(offset=293.15, height=20, startTime=10);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T inlet(
    redeclare package Medium = Medium,
    m_flow=0.1, use_T_in=true, nPorts=1);

  TRANSFORM.Fluid.Pipes.TransportDelayPipe pipe(
    redeclare package Medium = Medium,
    length=10, crossArea=Modelica.Constants.pi*0.01^2);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT outlet(
    redeclare package Medium = Medium,
    p=2e5, T=293.15, nPorts=1);

  Modelica.Units.SI.Temperature T_out=Medium.temperature_ph(
    pipe.port_b.p, pipe.port_b.h_outflow) "Temperature of the water that leaves";

equation
  connect(T_in.y, inlet.T_in);
  connect(inlet.ports[1], pipe.port_a);
  connect(pipe.port_b, outlet.ports[1]);
  annotation (experiment(StopTime=100));
end DelayedStep;
