model BoilingWall "Wall temperature of a tube in which water boils"
  import Modelica.Units.SI;
  import TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.NucleateBoiling.alpha_Chen_TubeFlow;
  package Medium = Modelica.Media.Water.StandardWater;
  parameter SI.Pressure p=70e5 "Pressure";
  parameter SI.HeatFlux q=5e5 "Heat flux of the wall";
  parameter Real x=0.3 "Steam quality";
  TRANSFORM.Media.BaseProperties2Phase water(redeclare package Medium = Medium,
    state=Medium.setState_ph(p, (1 - x)*Medium.bubbleEnthalpy(Medium.setSat_p(p))
      + x*Medium.dewEnthalpy(Medium.setSat_p(p)))) "Properties at saturation";
  SI.TemperatureDifference dT(start=5) "Wall above saturation";
  SI.CoefficientOfHeatTransfer alpha "Boiling coefficient";
equation
  alpha = alpha_Chen_TubeFlow(
    D=0.012, G=1000, x=x,
    rho_fsat=water.rho_lsat, mu_fsat=water.mu_lsat, lambda_fsat=water.lambda_lsat,
    cp_fsat=water.cp_lsat, sigma=water.sigma,
    rho_gsat=water.rho_vsat, mu_gsat=water.mu_vsat, h_fg=water.h_lv,
    Delta_Tsat=dT,
    Delta_psat=Medium.saturationPressure(water.sat.Tsat + dT) - p);
  q = alpha*dT;
  annotation(experiment(StopTime=1));
end BoilingWall;
