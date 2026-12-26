within TRANSFORM.Units.Conversions.Functions.Distance_m;
function to_micron "Distance: [m] -> [micron]"
  extends BaseClasses.to;
algorithm
  y := u*1e6;
  annotation (Documentation(info="<html>
<p>Converts a length from meters to microns (micrometers): <code>y = u*1e6</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/to_micron.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_micron;
