within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_nano "nano: [1e-9] -> [1] | n -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e-9;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix nano (n, 1e-9) to the unit without it: <code>y = u*1e-9</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_nano.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_nano;
