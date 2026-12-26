within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_tera "tera: [1] -> [1e12] | - -> T"
extends BaseClasses.to;
algorithm
y := u/1e12;
  annotation (Documentation(info="<html>
<p>Converts a value to the unit with the prefix tera (T, 1e12): <code>y = u*1e-12</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_tera.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_tera;
