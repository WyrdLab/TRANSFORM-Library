within TRANSFORM.Units.Conversions.Functions.Area_m2;
function from_m2 "Area: [m2] -> [m2]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns an area in square meters unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Area_m2/from_m2.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_m2;
