model LinearLoss "Own component: the flow grows in proportion to the pressure drop"
  replaceable package Medium = Modelica.Media.Interfaces.PartialMedium;
  parameter Real k(unit="kg/(s.Pa)") "Mass flow rate for each Pa";
  TRANSFORM.Fluid.Interfaces.FluidPort_Flow port_a(redeclare package Medium = Medium);
  TRANSFORM.Fluid.Interfaces.FluidPort_Flow port_b(redeclare package Medium = Medium);
equation
  port_a.m_flow = k*(port_a.p - port_b.p);
  port_a.m_flow + port_b.m_flow = 0;
  // the fluid that leaves on one side is the fluid that arrives on the other
  port_a.h_outflow = inStream(port_b.h_outflow);
  port_b.h_outflow = inStream(port_a.h_outflow);
  port_a.Xi_outflow = inStream(port_b.Xi_outflow);
  port_b.Xi_outflow = inStream(port_a.Xi_outflow);
  port_a.C_outflow = inStream(port_b.C_outflow);
  port_b.C_outflow = inStream(port_a.C_outflow);
end LinearLoss;

model OwnComponent "Hot water passes the component"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot(
    redeclare package Medium = Medium, p=3e5, T=353.15, nPorts=1);
  LinearLoss loss(redeclare package Medium = Medium, k=1e-4);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold(
    redeclare package Medium = Medium, p=2e5, T=293.15, nPorts=1);
  Medium.Temperature T_enters=Medium.temperature_phX(
    loss.port_a.p, actualStream(loss.port_a.h_outflow), Medium.X_default)
    "Fluid that passes port_a";
  Medium.Temperature T_outflow=Medium.temperature_phX(
    loss.port_a.p, loss.port_a.h_outflow, Medium.X_default)
    "Fluid that would leave at port_a if the flow turned";
equation
  connect(hot.ports[1], loss.port_a);
  connect(loss.port_b, cold.ports[1]);
  annotation (experiment(StopTime=1));
end OwnComponent;
