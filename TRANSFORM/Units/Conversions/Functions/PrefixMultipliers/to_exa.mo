within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_exa "exa: [1] -> [1e18] | - -> E"
extends BaseClasses.to;
algorithm
y := u/1e18;
  annotation (Documentation(info="<html>
<p>Converts a value to the unit with the prefix exa (E, 1e18): <code>y = u*1e-18</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_exa.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_exa;
