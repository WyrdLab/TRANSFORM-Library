within TRANSFORM.Units.Conversions.Functions.Time_s;
function from_hr "Time: [hr] -> [s]"
  extends BaseClasses.from;
algorithm
  y := u*60*60;
  annotation (Documentation(info="<html>
<p>Converts a time from hours to seconds: <code>y = u*3600</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Time_s/from_hr.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_hr;
