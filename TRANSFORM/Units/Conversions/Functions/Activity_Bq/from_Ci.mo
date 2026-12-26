within TRANSFORM.Units.Conversions.Functions.Activity_Bq;
function from_Ci "Activity: [Ci] -> [Bq]"
  extends BaseClasses.from;
algorithm
  y := u*3.7e10;
  annotation (Documentation(info="<html>
<p>Converts an activity from curies to becquerels: <code>y = u*3.7e10</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Activity_Bq/from_Ci.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_Ci;
