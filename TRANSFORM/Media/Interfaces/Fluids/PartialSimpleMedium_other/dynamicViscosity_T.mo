within TRANSFORM.Media.Interfaces.Fluids.PartialSimpleMedium_other;
function dynamicViscosity_T "Dynamic viscosity as a straight line in temperature"
  input Temperature T "Temperature";
  output DynamicViscosity eta "Dynamic viscosity";
algorithm
  eta := eta_T_coef[1]*T + eta_T_coef[2];
  annotation (Inline=true, derivative=dynamicViscosity_T_der,
    Documentation(info="<html>
<p>Dynamic viscosity in Pa.s as a straight line in temperature: <code>eta_T_coef[1]*T + eta_T_coef[2]</code>. The medium supplies the two coefficients <code>eta_T_coef</code>. Without them the value is the constant <code>eta_const</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Interfaces/Fluids/PartialSimpleMedium_other/dynamicViscosity_T.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"));
end dynamicViscosity_T;
