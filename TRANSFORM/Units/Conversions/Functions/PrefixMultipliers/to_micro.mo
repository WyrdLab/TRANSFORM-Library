within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_micro "micro: [1] -> [1e-6] | - -> mu"
  extends BaseClasses.to;
algorithm
  y := u/1e-6;
  annotation (Documentation(info="<html>
<p>Converts a value to the unit with the prefix micro (&mu;, 1e-6): <code>y = u*1e6</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_micro.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_micro;
