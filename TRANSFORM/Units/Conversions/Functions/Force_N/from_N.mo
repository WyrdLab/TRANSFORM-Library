within TRANSFORM.Units.Conversions.Functions.Force_N;
function from_N "Force: [N] -> [N]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a force in newtons unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Force_N/from_N.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_N;
