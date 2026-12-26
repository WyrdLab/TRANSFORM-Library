within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_atto "atto: [1] -> [1e-18] | - -> a"
  extends BaseClasses.to;
algorithm
  y := u/1e-18;
  annotation (Documentation(info="<html>
<p>Converts a value to the unit with the prefix atto (a, 1e-18): <code>y = u*1e18</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_atto.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_atto;
