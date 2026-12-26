model TableCriticalHeatFlux "Critical heat flux in a heated tube of 10 mm, from the look-up table"
  TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Models.Utilities.Groeneveld2006LUT chf(
    use_Ks={true,false,false,true,false,false,false,false},
    D_hyd=0.01,
    L_htd=3,
    rho_lsat=739.7,
    rho_vsat=36.5) "Corrected for the diameter and the heated length";
equation
  chf.P = 70e5;
  chf.G = 2000;
  chf.x_th = 0.3*time "Quality from 0 to 0.3";
  annotation(experiment(StopTime=1));
end TableCriticalHeatFlux;
