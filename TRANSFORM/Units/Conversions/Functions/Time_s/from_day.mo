within TRANSFORM.Units.Conversions.Functions.Time_s;
function from_day "Time: [day] -> [s]"
  extends BaseClasses.from;
algorithm
  y := u*60*60*24;
  annotation (Documentation(info="<html>
<p>Converts a time from days to seconds: <code>y = u*86400</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Time_s/from_day.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_day;
