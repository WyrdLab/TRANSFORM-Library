within TRANSFORM.Units.Conversions.Functions.PrefixMultipliers;
function from_yocto "yocto: [1e-24] -> [1] | y -> -"
  extends BaseClasses.from;
algorithm
  y := u*1e-24;
  annotation (Documentation(info="<html>
<p>Converts a value in a unit with the prefix yocto (y, 1e-24) to the unit without it: <code>y = u*1e-24</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/PrefixMultipliers/from_yocto.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_yocto;
