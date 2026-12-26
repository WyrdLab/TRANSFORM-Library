within TRANSFORM.Units.Conversions.Functions.Distance_m;
function to_cm "Distance: [m] -> [cm]"
  extends BaseClasses.to;
algorithm
  y := u*100;
  annotation (Documentation(info="<html>
<p>Converts a length from meters to centimeters: <code>y = u*100</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/to_cm.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_cm;
