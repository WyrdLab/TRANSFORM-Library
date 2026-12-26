model SteamOnPlate "Saturated steam at 1 atm condenses on a vertical plate of 0.3 m"
  package Medium = Modelica.Media.Water.StandardWater;
  parameter Modelica.Units.SI.Length L=0.3 "Height of the plate";
  parameter Modelica.Units.SI.Pressure p=101325;
  parameter Modelica.Units.SI.Temperature T_wall=363.15;
  parameter Modelica.Units.SI.Temperature T_sat=Medium.saturationTemperature(p);
  Medium.SaturationProperties sat=Medium.setSat_p(p);
  Medium.ThermodynamicState film=Medium.setState_pT(p, (T_sat + T_wall)/2) "Mean temperature of the film";
  Medium.ThermodynamicState steam=Medium.setDewState(sat);
  Modelica.Units.SI.CoefficientOfHeatTransfer alpha "Average over the plate";
  Modelica.Units.SI.NusseltNumber Nu;
  Modelica.Units.SI.SpecificEnthalpy h_fgp;
  Modelica.Units.SI.HeatFlux q=alpha*(T_sat - T_wall);
  Real Re_film=q*L/(h_fgp*Medium.dynamicViscosity(film)) "Reynolds number of the film at the lower edge";
equation
  (alpha,Nu,h_fgp) = TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.Condensation.alpha_NusseltTheory_Condensation(
    L_c=L,
    lambda=Medium.thermalConductivity(film), lambda_fsat=Medium.thermalConductivity(film),
    rho_fsat=Medium.density(film), mu_fsat=Medium.dynamicViscosity(film),
    cp_fsat=Medium.specificHeatCapacityCp(film),
    rho_gsat=Medium.density(steam), mu_gsat=Medium.dynamicViscosity(steam),
    h_fg=Medium.dewEnthalpy(sat) - Medium.bubbleEnthalpy(sat),
    T_state=T_sat, T_sat=T_sat, T_wall=T_wall);
end SteamOnPlate;
