within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function from_psi "Pressure: [psi] -> [Pa]"
  extends BaseClasses.from;
algorithm
  y := u*6894.75728;
  annotation (Documentation(info="<html>
<p>Converts a pressure from pounds-force per square inch to pascals: <code>y = u*6894.75728</code>. No atmospheric pressure is added or taken off: a gauge pressure stays a gauge pressure.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/from_psi.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_psi;
