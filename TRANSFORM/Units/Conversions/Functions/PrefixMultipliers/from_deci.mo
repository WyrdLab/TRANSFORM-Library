within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_deci "deci: [1e-1] -> [1] | d -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e-1;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix deci (d, 1e-1) to the unit without it: <code>y = u*1e-1</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_deci.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_deci;
