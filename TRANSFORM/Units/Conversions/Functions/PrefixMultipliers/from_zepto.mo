within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_zepto "zepto: [1e-21] -> [1] | z -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e-21;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix zepto (z, 1e-21) to the unit without it: <code>y = u*1e-21</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_zepto.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_zepto;
