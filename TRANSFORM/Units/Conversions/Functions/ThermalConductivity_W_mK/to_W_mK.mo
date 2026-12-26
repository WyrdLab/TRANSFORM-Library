within TRANSFORM.Units.Conversions.Functions.ThermalConductivity_W_mK;
function to_W_mK
  "Thermal Conductivity: [W/(m*K)] -> [W/(m*K)]"
  extends BaseClasses.to;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a thermal conductivity in W/(m.K) unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/ThermalConductivity_W_mK/to_W_mK.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_W_mK;
