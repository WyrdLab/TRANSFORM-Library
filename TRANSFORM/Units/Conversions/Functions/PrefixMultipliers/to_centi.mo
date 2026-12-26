within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_centi "centi: [1] -> [1e-2] | - -> c"
  extends BaseClasses.to;
algorithm
  y := u/1e-2;
  annotation (Documentation(info="<html>
<p>Converts a value to the unit with the prefix centi (c, 1e-2): <code>y = u*1e2</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_centi.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_centi;
