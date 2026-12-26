within TRANSFORM.Units.Conversions.Functions.Distance_m;
function to_m "Distance: [m] -> [m]"
  extends BaseClasses.to;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a length in meters unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/to_m.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_m;
