within TRANSFORM.Units.Conversions.Functions.Time_s;
function to_day "Time: [s] -> [day]"
  extends BaseClasses.to;
algorithm
  y := u/(60*60*24);
  annotation (Documentation(info="<html>
<p>Converts a time from seconds to days: <code>y = u/86400</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Time_s/to_day.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_day;
