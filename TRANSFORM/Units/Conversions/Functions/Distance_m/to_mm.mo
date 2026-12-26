within TRANSFORM.Units.Conversions.Functions.Distance_m;
function to_mm "Distance: [m] -> [mm]"
  extends BaseClasses.to;
algorithm
  y := u*1000;
  annotation (Documentation(info="<html>
<p>Converts a length from meters to millimeters: <code>y = u*1000</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/to_mm.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_mm;
