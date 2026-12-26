within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_deka "deka: [1e1] -> [1] | da -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e1;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix deka (da, 1e1) to the unit without it: <code>y = u*1e1</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_deka.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_deka;
