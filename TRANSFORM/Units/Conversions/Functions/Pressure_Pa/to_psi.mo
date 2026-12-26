within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function to_psi "Pressure: [Pa] -> [psi]"
  extends BaseClasses.to;
algorithm
  y := u/6894.75728;
  annotation (Documentation(info="<html>
<p>Converts a pressure from pascals to pounds-force per square inch: <code>y = u/6894.75728</code>. No atmospheric pressure is added or taken off: a gauge pressure stays a gauge pressure.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/to_psi.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_psi;
