within TRANSFORM.Units.Conversions.Functions.Distance_m;
function from_ft "Distance: [ft] -> [m]"
  extends BaseClasses.from;
algorithm
  y := u*12*0.0254;
  annotation (Documentation(info="<html>
<p>Converts a length from feet to meters: <code>y = u*0.3048</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Distance_m/from_ft.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_ft;
