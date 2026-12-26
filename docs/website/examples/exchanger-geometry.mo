model BundleInShell "Hot water in 40 tubes warms cold water that flows along them in a shell"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  package HT = TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T hot(
    redeclare package Medium = Medium, m_flow=4, T=353.15, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium, m_flow=4, T=293.15, nPorts=1);

  TRANSFORM.HeatExchangers.GenericDistributed_HX exchanger(
    redeclare package Medium_tube = Medium,
    redeclare package Medium_shell = Medium,
    redeclare package Material_tubeWall = TRANSFORM.Media.Solids.SS316,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.HeatExchanger.ShellAndTubeHX (
        nV=20,
        nTubes=40,
        dimension_tube=0.016,
        th_wall=0.002,
        nR=3,
        length_tube=3,
        D_o_shell=0.2,
        length_shell=3),
    redeclare model HeatTransfer_tube = HT.Alphas (alpha0=3000),
    redeclare model HeatTransfer_shell = HT.Alphas (alpha0=2000),
    p_a_start_tube=1e5, T_a_start_tube=353.15, m_flow_a_start_tube=4,
    p_a_start_shell=1e5, T_a_start_shell=293.15, m_flow_a_start_shell=4);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot_out(
    redeclare package Medium = Medium, p=1e5, T=313.15, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold_out(
    redeclare package Medium = Medium, p=1e5, T=333.15, nPorts=1);

equation
  connect(hot.ports[1], exchanger.port_a_tube);
  connect(exchanger.port_b_tube, hot_out.ports[1]);
  connect(cold.ports[1], exchanger.port_a_shell);
  connect(exchanger.port_b_shell, cold_out.ports[1]);
  annotation (experiment(StopTime=1000));
end BundleInShell;
