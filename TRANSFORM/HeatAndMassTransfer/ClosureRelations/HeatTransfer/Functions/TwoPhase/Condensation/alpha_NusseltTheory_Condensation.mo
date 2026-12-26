within TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.TwoPhase.Condensation;
function alpha_NusseltTheory_Condensation
  "Nusselt theory | Film condensation | Vertical plate"
  //Constants
  input SI.Length L_c "Height of the plate";
  // Variables
  input SI.ThermalConductivity lambda "Liquid thermal conductivity that turns Nu into alpha";
  input SI.Density rho_fsat "Liquid density";
  input SI.DynamicViscosity mu_fsat "Liquid dynamic viscosity";
  input SI.ThermalConductivity lambda_fsat "Liquid thermal conductivity";
  input SI.SpecificHeatCapacity cp_fsat
    "Liquid constant pressure heat capacity";
  input SI.Density rho_gsat "Vapor density";
  input SI.DynamicViscosity mu_gsat=0 "Deprecated: not used, removed in 2.0.0";
  input SI.SpecificEnthalpy h_fg "Latent heat of vaporization";
  input SI.Temperature T_state=T_sat "Deprecated: not used, removed in 2.0.0";
  input SI.Temperature T_sat "Fluid saturation temperature";
  input SI.Temperature T_wall "Wall temperature";
  output SI.CoefficientOfHeatTransfer alpha
    "Average coefficient of heat transfer of the plate";
  output SI.NusseltNumber Nu "Average Nusselt number of the plate";
  output SI.SpecificEnthalpy h_fgp "Modified latent heat of vaporization";
  output SItf.NonDim Ja "Jakob number";
algorithm
  Ja :=Utilities.CharacteristicNumbers.JakobNumber(
    cp_fsat,
    T_wall,
    T_sat,
    h_fg);
  h_fgp :=h_fg*(1 + 0.68*Ja);
  Nu := 0.943*(rho_fsat*Modelica.Constants.g_n*(rho_fsat - rho_gsat)*h_fgp*L_c^3/(
          mu_fsat*lambda_fsat*max(T_sat - T_wall,0.001)))^(0.25);
  alpha :=Nu*lambda/L_c;
  annotation (Documentation(info="<html>
<p>Heat transfer coefficient of a laminar liquid film that condenses on a vertical plate, as the average over the height <code>L_c</code>, from Nusselt theory [Incropera2007]. The coefficient belongs to the temperature difference <code>T_sat - T_wall</code>, also for superheated vapor: the heat flux is <code>alpha*(T_sat - T_wall)</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>For pure vapor. As little as 1 % of air in steam can halve the heat transfer [Lienhard2024, Sec. 8.5].</li>
<li>For a smooth film, up to a film Reynolds number of about 7: flow of condensate for each meter of width over its viscosity, <code>alpha*(T_sat - T_wall)*L_c/(h_fgp*mu_fsat)</code>. Ripples raise the coefficient, by about 20 % just before the film becomes turbulent at about 400 [Lienhard2024, Sec. 8.5]. There is no message.</li>
<li>Not for a horizontal tube, which uses the diameter and a factor of 0.728 in place of 0.943 [Lienhard2024, Eq. 8.67].</li>
<li>The liquid properties belong to the film: take them at the mean of <code>T_sat</code> and <code>T_wall</code> [Lienhard2024, Sec. 8.5]. <code>lambda</code> and <code>lambda_fsat</code> are the same conductivity.</li>
<li>It does not switch off: with a wall at <code>T_sat</code> or warmer, the temperature difference is held at 0.001 K and the coefficient is large, without a meaning. Use another coefficient there.</li>
<li>For one wall temperature over the whole height. Used for each segment of a plate, it would start a new film in each and give too much.</li>
</ul>
<h4>References</h4>
<p>[Incropera2007] Incropera, F. P. and DeWitt, D. P. <i>Fundamentals of Heat and Mass Transfer</i>, 6th edition, 2007.</p>
<p>[Lienhard2024] Lienhard, J. H. V and Lienhard, J. H. IV. <i>A Heat Transfer Textbook</i>, 6th edition. Phlogiston Press, 2024. https://ahtt.mit.edu</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/ClosureRelations/HeatTransfer/Functions/TwoPhase/Condensation/alpha_NusseltTheory_Condensation.html\">Film condensation on a vertical plate</a> (web page).</p>
</html>"));
end alpha_NusseltTheory_Condensation;
