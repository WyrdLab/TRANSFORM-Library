within TRANSFORM.Units.Conversions.Functions.Velocity_m_s;
function from_ft_s "Velocity: [ft/s] -> [m/s]"
  extends BaseClasses.from;
algorithm
  y := u*12*0.0254;
  annotation (Documentation(info="<html>
<p>Converts a velocity from feet per second to meters per second: <code>y = u*0.3048</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Velocity_m_s/from_ft_s.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_ft_s;
