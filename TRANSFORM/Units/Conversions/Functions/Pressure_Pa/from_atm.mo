within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function from_atm "Pressure: [atm] -> [Pa]"
  extends BaseClasses.from;
algorithm
  y := u*101325;
  annotation (Documentation(info="<html>
<p>Converts a pressure from standard atmospheres to pascals: <code>y = u*101325</code>. The technical atmosphere (98066.5 Pa) is another unit.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/from_atm.html\">Unit conversions</a> (web page).</p>
</html>"),
    Inline=true,Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,
            -100},{100,100}})));
end from_atm;
