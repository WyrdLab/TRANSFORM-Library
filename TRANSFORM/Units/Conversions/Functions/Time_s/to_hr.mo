within TRANSFORM.Units.Conversions.Functions.Time_s;
function to_hr "Time: [s] -> [hr]"
  extends BaseClasses.to;
algorithm
  y := u/(60*60);
  annotation (Documentation(info="<html>
<p>Converts a time from seconds to hours: <code>y = u/3600</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Time_s/to_hr.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_hr;
