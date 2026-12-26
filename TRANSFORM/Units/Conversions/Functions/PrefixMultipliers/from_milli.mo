within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_milli "milli: [1e-3] -> [1] | m -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e-3;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix milli (m, 1e-3) to the unit without it: <code>y = u*1e-3</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_milli.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_milli;
