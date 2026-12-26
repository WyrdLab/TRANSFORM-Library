within TRANSFORM.Units.Conversions.Functions.Velocity_m_s;
function from_m_s "Velocity: [m/s] -> [m/s]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a velocity in meters per second unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Velocity_m_s/from_m_s.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_m_s;
