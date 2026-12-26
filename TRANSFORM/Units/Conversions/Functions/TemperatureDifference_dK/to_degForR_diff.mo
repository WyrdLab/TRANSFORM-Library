within TRANSFORM.Units.Conversions.Functions.TemperatureDifference_dK;
function to_degForR_diff "Temperature Difference: [K] -> [degF or degR]"
  extends BaseClasses.to;
algorithm
  y := u*9/5;
  annotation (Documentation(info="<html>
<p>Converts a temperature difference from kelvins to degrees Fahrenheit or Rankine: <code>y = u*9/5</code>. A difference has no offset; for a temperature use <a href=\"modelica://TRANSFORM.Units.Conversions.Functions.Temperature_K\">Temperature_K</a>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/TemperatureDifference_dK/to_degForR_diff.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_degForR_diff;
