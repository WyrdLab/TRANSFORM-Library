model HotterInlet "Water in tubes is warmed by water in a shell whose inlet becomes 20 K hotter"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  package HT = TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface;
  import Modelica.Fluid.Types.Dynamics;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  Modelica.Blocks.Sources.Step T_hot(offset=333.15, height=20, startTime=500);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T hot(
    redeclare package Medium = Medium, m_flow=3, use_T_in=true, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium, m_flow=4, T=293.15, nPorts=1);

  TRANSFORM.HeatExchangers.GenericDistributed_HX exchanger(
    redeclare package Medium_shell = Medium,
    redeclare package Medium_tube = Medium,
    redeclare package Material_tubeWall = TRANSFORM.Media.Solids.CustomSolids.Lambda_20_d_8000_cp_500,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.HeatExchanger.ShellAndTubeHX (
        nV=10, nR=2, nTubes=30, dimension_tube=0.016, th_wall=0.002,
        length_tube=4, length_shell=4, D_o_shell=0.2),
    redeclare model HeatTransfer_shell = HT.Alphas (alpha0=2000),
    redeclare model HeatTransfer_tube = HT.Nus_SinglePhase_2Region,
    p_a_start_shell=1e5, T_a_start_shell=333.15, m_flow_a_start_shell=3,
    p_a_start_tube=1e5, T_a_start_tube=293.15, m_flow_a_start_tube=4,
    energyDynamics=fill(Dynamics.FixedInitial, 3));

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot_out(
    redeclare package Medium = Medium, p=1e5, T=313.15, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold_out(
    redeclare package Medium = Medium, p=1e5, T=303.15, nPorts=1);

equation
  connect(T_hot.y, hot.T_in);
  connect(hot.ports[1], exchanger.port_a_shell);
  connect(exchanger.port_b_shell, hot_out.ports[1]);
  connect(cold.ports[1], exchanger.port_a_tube);
  connect(exchanger.port_b_tube, cold_out.ports[1]);
  annotation (experiment(StopTime=1000, Interval=1, Tolerance=1e-6));
end HotterInlet;
