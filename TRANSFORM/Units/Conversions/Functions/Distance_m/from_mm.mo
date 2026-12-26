within TRANSFORM.Units.Conversions.Functions.Distance_m;
function from_mm "Distance: [mm] -> [m]"
  extends BaseClasses.from;
algorithm
  y := u/1000;
  annotation (Documentation(info="<html>
<p>Converts a length from millimeters to meters: <code>y = u/1000</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/from_mm.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_mm;
