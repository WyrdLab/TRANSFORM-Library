within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function to_inHg "Pressure: [Pa] -> [inHg]"
  extends BaseClasses.to;
algorithm
  y := u/3386.389;
  annotation (Documentation(info="<html>
<p>Converts a pressure from pascals to inches of mercury: <code>y = u/3386.389</code>. This is the conventional inch of mercury: mercury of 13595.1 kg/m3 (0 degC) at standard gravity.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/to_inHg.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_inHg;
