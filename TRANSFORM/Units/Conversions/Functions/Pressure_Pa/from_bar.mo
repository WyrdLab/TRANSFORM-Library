within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function from_bar "Pressure: [bar] -> [Pa]"
  extends BaseClasses.from;
algorithm
  y := u*1e5;
  annotation (Documentation(info="<html>
<p>Converts a pressure from bar to pascals: <code>y = u*1e5</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/from_bar.html\">Unit conversions</a> (web page).</p>
</html>"),
    Inline=true,Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}})));
end from_bar;
