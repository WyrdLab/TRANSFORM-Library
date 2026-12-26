within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function to_none "none: [1] -> [1] | - -> -"
  extends BaseClasses.to;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns the value unchanged, <code>y = u</code>, for places where a prefix has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/to_none.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_none;
