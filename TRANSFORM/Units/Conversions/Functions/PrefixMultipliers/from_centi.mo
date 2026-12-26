within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_centi "centi: [1e-2] -> [1] | c -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e-2;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix centi (c, 1e-2) to the unit without it: <code>y = u*1e-2</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_centi.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_centi;
