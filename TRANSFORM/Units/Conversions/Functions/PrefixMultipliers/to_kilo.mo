within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_kilo "kilo: [1] -> [1e3] | - -> k"
extends BaseClasses.to;
algorithm
y := u/1e3;
  annotation (Documentation(info="<html>
<p>Converts a value to the unit with the prefix kilo (k, 1e3): <code>y = u*1e-3</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_kilo.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_kilo;
