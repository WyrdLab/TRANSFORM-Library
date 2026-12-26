within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_femto "femto: [1e-15] -> [1] | f -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e-15;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix femto (f, 1e-15) to the unit without it: <code>y = u*1e-15</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_femto.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_femto;
