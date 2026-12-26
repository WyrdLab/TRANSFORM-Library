within TRANSFORM.Units.Conversions.Functions.Angle_rad;
function from_rad "Angle: [rad] -> [rad]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns an angle in radians unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Angle_rad/from_rad.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_rad;
