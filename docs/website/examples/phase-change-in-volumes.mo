model Release "Steam bubbles leave a heated pool of boiling water at 70 bar"
  package Medium = Modelica.Media.Water.StandardWater;
  parameter Modelica.Units.SI.Pressure p=70e5;
  parameter Modelica.Units.SI.Power Q=5e5;
  Modelica.Units.SI.Mass m(start=2000, fixed=true);
  Modelica.Units.SI.SpecificEnthalpy h(
    start=Medium.bubbleEnthalpy(Medium.setSat_p(p)), fixed=true);

  TRANSFORM.Fluid.Volumes.ClosureModels.MassTransfer.Evaporation.PhaseSeparationHypothesis
    bubbles(
    redeclare package Medium = Medium,
    state=Medium.setState_ph(p, h),
    Ac=5, d_e=3e-5);

equation
  der(m) = -bubbles.m_flow;
  m*der(h) = Q - bubbles.m_flow*
    (Medium.dewEnthalpy(Medium.setSat_p(p)) - h);
  annotation (experiment(StopTime=1000, Tolerance=1e-6));
end Release;
