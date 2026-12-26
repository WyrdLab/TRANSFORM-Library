model ShellPressureLoss "Pressure loss of a shell with eight baffles, water at rising flow"
  import TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.HeatExchangers.BellDelawareSTHX_ShellSide;
  import Modelica.Units.SI;
  parameter TRANSFORM.Fluid.ClosureRelations.Geometry.Records.BaffledShell shell(
    D_i=0.6, D_l=0.594, H=0.15, nBaffles=8, S=0.25, S_E_a=0.3,
    d_o=0.025, d_B=0.0258, s1=0.032, s2=0.0277,
    n_T=250, n_W=90,
    DB=0.56, e1=0.028, nes=16, n_MR=10, n_MRE=15, n_RW=5, d_N_a=0.2);

  // Water at 60 degC, tube wall at 40 degC
  parameter SI.Density rho=983;
  parameter SI.DynamicViscosity mu=4.66e-4;
  parameter SI.DynamicViscosity mu_w=6.53e-4;

  SI.MassFlowRate m_flow=5 + 25*time;
  SI.PressureDifference dp=
    BellDelawareSTHX_ShellSide.dp_of_m_flow(shell, rho, mu, mu_w, m_flow);
  SI.MassFlowRate m_flow_back=
    BellDelawareSTHX_ShellSide.m_flow_of_dp(shell, rho, mu, mu_w, dp);
  annotation (experiment(StopTime=1));
end ShellPressureLoss;
