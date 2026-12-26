model HeatedSalt "FLiBe is heated from 600 degC in a tube and pushed out against 1 bar"
  package Medium = TRANSFORM.Media.Fluids.FLiBe.LinearFLiBe_pT;
  inner TRANSFORM.Fluid.SystemTF systemTF;
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T pump(
    redeclare package Medium = Medium, m_flow=50, T=873.15, nPorts=1);
  TRANSFORM.Fluid.Pipes.GenericPipe_MultiTransferSurface pipe(
    redeclare package Medium = Medium,
    p_a_start=1.05e5, T_a_start=873.15,
    energyDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.StraightPipe
        (dimension=0.15, length=10, nV=5),
    redeclare model InternalHeatGen =
        TRANSFORM.Fluid.ClosureRelations.InternalVolumeHeatGeneration.Models.DistributedVolume_1D.GenericHeatGeneration
        (Q_gen=1e6)) "1 MW in each of 5 volumes";
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT tank(
    redeclare package Medium = Medium, p=1e5, T=873.15, nPorts=1);
  Modelica.Units.SI.Temperature T_out=pipe.mediums[5].T;
  Modelica.Units.SI.Density d_out=pipe.mediums[5].d;
  Modelica.Units.SI.PressureDifference dp=pipe.port_a.p - pipe.port_b.p;
equation
  connect(pump.ports[1], pipe.port_a);
  connect(pipe.port_b, tank.ports[1]);
  annotation (experiment(StopTime=100));
end HeatedSalt;
