model SteamOverWater "Steam at 1.02 bar condenses on a surface of water at 95 degC"
  package Medium = Modelica.Media.Water.StandardWater;
  inner TRANSFORM.Fluid.System system;
  parameter Modelica.Units.SI.Temperature T_water=368.15;
  final parameter Modelica.Units.SI.Pressure p_sat=
    Medium.saturationPressure(T_water);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT steam(
    redeclare package Medium = Medium,
    p=1.02e5, T=385.15, nPorts=1);

  TRANSFORM.Fluid.FittingsAndResistances.GasKineticTheory surface(
    redeclare package Medium = Medium,
    f=0.04, surfaceArea=0.5);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_ph water(
    redeclare package Medium = Medium,
    p=p_sat, h=Medium.bubbleEnthalpy(Medium.setSat_p(p_sat)), nPorts=1)
    "At the saturation pressure of the water";

equation
  connect(steam.ports[1], surface.port_a);
  connect(surface.port_b, water.ports[1]);
  annotation (experiment(StopTime=1));
end SteamOverWater;
