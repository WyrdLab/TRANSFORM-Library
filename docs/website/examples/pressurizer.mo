model Insurge "Water is pushed into an insulated pressurizer"
  package Medium = Modelica.Media.Water.StandardWater;
  package Drum = TRANSFORM.Fluid.Volumes.BaseClasses.BaseDrum;
  inner TRANSFORM.Fluid.System system;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.Volumes.Pressurizer pressurizer(
    redeclare package Medium = Medium,
    redeclare model DrumType = Drum.DrumTypes.SimpleCylinder (r_1=1, h_1=12),
    redeclare model BulkEvaporation = Drum.Evaporation.ConstantTimeDelay (tau=5),
    redeclare model BulkCondensation = Drum.Condensation.ConstantTimeDelay (tau=5),
    redeclare model MassTransfer_VL =
        Drum.PhaseInterface.ConstantMassTransportCoefficient,
    redeclare model HeatTransfer_VL =
        Drum.PhaseInterface.ConstantHeatTransferCoefficient,
    redeclare model HeatTransfer_WL =
        Drum.HeatTransfer.ConstantHeatTransferCoefficient (alpha0=100),
    redeclare model HeatTransfer_WV =
        Drum.HeatTransfer.ConstantHeatTransferCoefficient (alpha0=100),
    p_start=155e5,
    Vfrac_liquid_start=0.6,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    massDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T surge(
    redeclare package Medium = Medium,
    m_flow=20, T=593.15, nPorts=1);

equation
  connect(surge.ports[1], pressurizer.surgePort);
  annotation (experiment(StopTime=60, Tolerance=1e-6));
end Insurge;
