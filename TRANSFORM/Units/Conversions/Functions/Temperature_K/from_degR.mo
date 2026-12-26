within TRANSFORM.Units.Conversions.Functions.Temperature_K;
function from_degR "Temperature: [degR] -> [K]"
  extends BaseClasses.from;
algorithm
  y := u*5/9;
  annotation (Documentation(info="<html>
<p>Converts a temperature from degrees Rankine to kelvins: <code>y = u*5/9</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Temperature_K/from_degR.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_degR;
