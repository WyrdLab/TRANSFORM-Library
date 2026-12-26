within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function to_bar "Pressure: [Pa] -> [bar]"
  extends BaseClasses.to;
algorithm
  y := u*1e-5;
  annotation (Documentation(info="<html>
<p>Converts a pressure from pascals to bar: <code>y = u/1e5</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/to_bar.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_bar;
