within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_peta "peta: [1] -> [1e15] | - -> P"
extends BaseClasses.to;
algorithm
y := u/1e15;
  annotation (Documentation(info="<html>
<p>Converts a value to the unit with the prefix peta (P, 1e15): <code>y = u*1e-15</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_peta.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_peta;
