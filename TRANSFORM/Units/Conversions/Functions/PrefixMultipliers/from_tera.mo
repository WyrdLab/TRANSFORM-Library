within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_tera "tera: [1e12] -> [1] | T -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e12;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix tera (T, 1e12) to the unit without it: <code>y = u*1e12</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_tera.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_tera;
