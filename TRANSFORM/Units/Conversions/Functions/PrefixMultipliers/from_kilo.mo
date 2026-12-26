within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_kilo "kilo: [1e3] -> [1] | k -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e3;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix kilo (k, 1e3) to the unit without it: <code>y = u*1e3</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_kilo.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_kilo;
