model ShellCoefficient "Heat transfer coefficient on the shell side, water at rising flow"
  import TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.ExternalFlow.Nu_BellDelaware_BaffledShell;
  import Modelica.Units.SI;
  parameter TRANSFORM.Fluid.ClosureRelations.Geometry.Records.BaffledShell shell(
    D_i=0.6, D_l=0.594, H=0.15, nBaffles=8, S=0.25, S_E_a=0.3,
    d_o=0.025, d_B=0.0258, s1=0.032, s2=0.0277,
    n_T=250, n_W=90,
    DB=0.56, e1=0.028, nes=16, n_MR=10, n_MRE=15, n_RW=5, d_N_a=0.2);

  // Water at 60 degC, tube wall at 40 degC
  parameter SI.DynamicViscosity mu=4.66e-4;
  parameter SI.ThermalConductivity lambda=0.651;
  parameter SI.PrandtlNumber Pr=3.0;
  parameter SI.PrandtlNumber Pr_w=4.3;

  SI.MassFlowRate m_flow=5 + 25*time;
  SI.Length l=Modelica.Constants.pi/2*shell.d_o "Half the circumference of a tube";
  SI.ReynoldsNumber Re=m_flow*l/(shell.D_i*shell.S*mu);
  SI.NusseltNumber Nu=Nu_BellDelaware_BaffledShell(shell, Re, Pr, Pr_w);
  SI.CoefficientOfHeatTransfer alpha=Nu*lambda/l;
  annotation (experiment(StopTime=1));
end ShellCoefficient;
