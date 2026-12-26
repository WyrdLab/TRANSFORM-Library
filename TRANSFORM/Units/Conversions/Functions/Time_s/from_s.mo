within TRANSFORM.Units.Conversions.Functions.Time_s;
function from_s "Time: [s] -> [s]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a time in seconds unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Time_s/from_s.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_s;
