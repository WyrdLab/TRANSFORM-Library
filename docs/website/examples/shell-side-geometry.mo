model BaffledCooler "Hot water flows across the tubes of a shell with eight baffles"
  package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater;
  package PL = TRANSFORM.Fluid.ClosureRelations.PressureLoss.Models.DistributedPipe_1D;
  package HT = TRANSFORM.Fluid.ClosureRelations.HeatTransfer.Models.DistributedPipe_1D_MultiTransferSurface;
  inner TRANSFORM.Fluid.SystemTF systemTF;

  parameter TRANSFORM.Fluid.ClosureRelations.Geometry.Records.BaffledShell shell(
    D_i=0.6, D_l=0.594, H=0.15, nBaffles=8, S=0.25, S_E_a=0.3,
    d_o=0.025, d_B=0.0258, s1=0.032, s2=0.0277,
    n_T=250, n_W=90,
    DB=0.56, e1=0.028, nes=16, n_MR=10, n_MRE=15, n_RW=5,
    d_N_a=0.2);
  parameter Modelica.Units.SI.Length length=shell.S_E_a + (shell.nBaffles - 1)*shell.S + shell.S_E_b;

  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T hot(
    redeclare package Medium = Medium, m_flow=15, T=353.15, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.MassFlowSource_T cold(
    redeclare package Medium = Medium, m_flow=30, T=293.15, nPorts=1);

  TRANSFORM.HeatExchangers.GenericDistributed_HX cooler(
    redeclare package Medium_shell = Medium,
    redeclare package Medium_tube = Medium,
    redeclare package Material_tubeWall = TRANSFORM.Media.Solids.SS316,
    redeclare model Geometry =
        TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.HeatExchanger.ShellAndTubeHX (
        nV=5, nR=2, nTubes=shell.n_T,
        D_o_shell=shell.D_i, length_shell=length, length_tube=length,
        dimension_tube=shell.d_o - 2*0.002, th_wall=0.002),
    redeclare model FlowModel_shell = PL.BaffledShell_BellDelaware (shell=shell),
    redeclare model HeatTransfer_shell = HT.BaffledShell_BellDelaware (shell=shell),
    redeclare model HeatTransfer_tube = HT.Nus_SinglePhase_2Region,
    p_a_start_shell=1.1e5, p_b_start_shell=1e5, T_a_start_shell=353.15, m_flow_a_start_shell=15,
    p_a_start_tube=1e5, T_a_start_tube=293.15, m_flow_a_start_tube=30);

  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT hot_out(
    redeclare package Medium = Medium, p=1e5, T=313.15, nPorts=1);
  TRANSFORM.Fluid.BoundaryConditions.Boundary_pT cold_out(
    redeclare package Medium = Medium, p=1e5, T=313.15, nPorts=1);

equation
  connect(hot.ports[1], cooler.port_a_shell);
  connect(cooler.port_b_shell, hot_out.ports[1]);
  connect(cold.ports[1], cooler.port_a_tube);
  connect(cooler.port_b_tube, cold_out.ports[1]);
  annotation (experiment(StopTime=1000));
end BaffledCooler;
