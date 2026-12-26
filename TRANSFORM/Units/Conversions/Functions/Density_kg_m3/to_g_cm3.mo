within TRANSFORM.Units.Conversions.Functions.Density_kg_m3;
function to_g_cm3 "Density: [kg/m^3] -> [g/cm^3]"
  extends BaseClasses.to;
algorithm
  y := u/1000;
  annotation (Documentation(info="<html>
<p>Converts a density from kilograms per cubic meter to grams per cubic centimeter: <code>y = u/1000</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Density_kg_m3/to_g_cm3.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_g_cm3;
