within TRANSFORM.Units.Conversions.Functions.Activity_Bq;
function to_Ci "Activity: [Bq] -> [Ci]"
  extends BaseClasses.to;
algorithm
  y := u/(3.7e10);
  annotation (Documentation(info="<html>
<p>Converts an activity from becquerels to curies: <code>y = u/3.7e10</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Activity_Bq/to_Ci.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_Ci;
