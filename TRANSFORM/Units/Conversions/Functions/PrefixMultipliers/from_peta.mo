within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_peta "peta: [1e15] -> [1] | P -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e15;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix peta (P, 1e15) to the unit without it: <code>y = u*1e15</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_peta.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_peta;
