within TRANSFORM.Units.Conversions.Functions.Distance_m;
function to_ft "Distance: [m] -> [ft]"
  extends BaseClasses.to;
algorithm
  y := u/(12*0.0254);
  annotation (Documentation(info="<html>
<p>Converts a length from meters to feet: <code>y = u/0.3048</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/to_ft.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_ft;
