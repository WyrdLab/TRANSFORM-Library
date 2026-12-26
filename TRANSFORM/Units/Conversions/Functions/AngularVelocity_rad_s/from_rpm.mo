within TRANSFORM.Units.Conversions.Functions.AngularVelocity_rad_s;
function from_rpm "Angular Velocity: [rpm] -> [rad/s]"
  extends BaseClasses.from;
algorithm
  y := u*2*Modelica.Constants.pi/60;
  annotation (Documentation(info="<html>
<p>Converts an angular velocity from revolutions per minute to radians per second: <code>y = u*2*pi/60</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/AngularVelocity_rad_s/from_rpm.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_rpm;
