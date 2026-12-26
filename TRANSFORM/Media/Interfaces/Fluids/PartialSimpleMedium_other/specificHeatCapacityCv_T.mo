within TRANSFORM.Media.Interfaces.Fluids.PartialSimpleMedium_other;
function specificHeatCapacityCv_T "Specific heat capacity at constant volume as a straight line in temperature"
  input Temperature T "Temperature";
  output SpecificHeatCapacity cv "Specific heat capacity";
algorithm
  cv := cv_T_coef[1]*T + cv_T_coef[2];
  annotation (Inline=true, derivative=specificHeatCapacityCv_T_der,
    Documentation(info="<html>
<p>Specific heat capacity at constant volume in J/(kg.K) as a straight line in temperature: <code>cv_T_coef[1]*T + cv_T_coef[2]</code>. The medium supplies the two coefficients <code>cv_T_coef</code>. By default they are those of the heat capacity at constant pressure, <code>cp_T_coef</code>, because the internal energy is equal to the enthalpy.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Interfaces/Fluids/PartialSimpleMedium_other/specificHeatCapacityCv_T.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"));
end specificHeatCapacityCv_T;
