within TRANSFORM.Units.Conversions.Functions.Distance_m;
function to_in "Distance: [m] -> [in]"
  extends BaseClasses.to;
algorithm
  y := u/0.0254;
  annotation (Documentation(info="<html>
<p>Converts a length from meters to inches: <code>y = u/0.0254</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/to_in.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_in;
