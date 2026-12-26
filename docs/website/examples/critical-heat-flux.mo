model RodChannelMargin "Critical heat flux along an evenly heated channel between fuel rods"
  import Modelica.Units.SI;
  import CHF = TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.CHF;
  package Medium = Modelica.Media.Water.StandardWater;
  parameter SI.Pressure p=155e5 "Pressure";
  parameter Real G(unit="kg/(m2.s)")=3500 "Mass flux";
  parameter SI.Temperature T_in=563.15 "Inlet temperature";
  parameter SI.HeatFlux q=1e6 "Heat flux of the rods, the same everywhere";
  parameter SI.Length D_htd=0.0118 "Four times the flow area over the heated perimeter";
  parameter SI.Length L=3.6 "Heated length";
  parameter Medium.SaturationProperties sat=Medium.setSat_p(p);
  parameter SI.SpecificEnthalpy h_l=Medium.bubbleEnthalpy(sat);
  parameter SI.SpecificEnthalpy h_lv=Medium.dewEnthalpy(sat) - h_l;
  parameter Real x_in=(Medium.specificEnthalpy_pT(p, T_in) - h_l)/h_lv "Inlet quality";
  SI.Length z=L*time "Distance from the inlet";
  Real x=x_in + 4*q*z/(G*D_htd*h_lv) "Quality at z, from the heat balance";
  SI.HeatFlux q_crit=CHF.EPRI_flux(q_flux=q, q_avg=q, x_th=x, G=G, x_th_in=x_in,
    P_red=p/22.064e6) "Critical heat flux";
  Real ratio=q_crit/q "Critical over actual heat flux";
  annotation(experiment(StopTime=1));
end RodChannelMargin;
