within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_hecto "hecto: [1e2] -> [1] | h -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e2;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix hecto (h, 1e2) to the unit without it: <code>y = u*1e2</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_hecto.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_hecto;
