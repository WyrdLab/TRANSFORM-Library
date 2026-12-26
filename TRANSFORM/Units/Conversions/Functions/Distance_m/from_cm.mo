within TRANSFORM.Units.Conversions.Functions.Distance_m;
function from_cm "Distance: [cm] -> [m]"
  extends BaseClasses.from;
algorithm
  y := u/100;
  annotation (Documentation(info="<html>
<p>Converts a length from centimeters to meters: <code>y = u/100</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/from_cm.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_cm;
