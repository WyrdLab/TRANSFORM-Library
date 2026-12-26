model DriedOutWall "Wall temperature of a tube after dryout"
  import Modelica.Units.SI;
  import TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.PostCHF.alpha_Groeneveld;
  package Medium = Modelica.Media.Water.StandardWater;
  parameter SI.Pressure p=70e5 "Pressure";
  parameter Real G(unit="kg/(m2.s)")=1000 "Mass flux";
  parameter SI.Length D=0.01 "Diameter";
  parameter SI.Area A=Modelica.Constants.pi/4*D^2 "Cross section";
  parameter SI.HeatFlux q=5e5 "Heat flux of the wall";
  parameter Real x=0.7 "Steam quality";
  TRANSFORM.Media.BaseProperties2Phase water(redeclare package Medium = Medium,
    state=Medium.setState_ph(p, (1 - x)*Medium.bubbleEnthalpy(Medium.setSat_p(p))
      + x*Medium.dewEnthalpy(Medium.setSat_p(p)))) "Properties at saturation";
  SI.Temperature T_wall(start=800) "Wall temperature";
  SI.CoefficientOfHeatTransfer alpha "Coefficient after dryout";
  Real status "0 inside the limits";
equation
  (alpha, status) = alpha_Groeneveld(
    D_hyd=D, crossArea=A, m_flow=G*A, x_abs=x,
    mu_vsat=water.mu_vsat, rho_lsat=water.rho_lsat, rho_vsat=water.rho_vsat,
    lambda_vsat=water.lambda_vsat,
    Pr_vw=Medium.prandtlNumber(Medium.setState_pT(p, T_wall)));
  q = alpha*(T_wall - water.sat.Tsat);
  annotation(experiment(StopTime=1));
end DriedOutWall;
