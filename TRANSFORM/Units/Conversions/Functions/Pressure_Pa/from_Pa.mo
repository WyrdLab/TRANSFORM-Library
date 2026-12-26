within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function from_Pa "Pressure: [Pa] -> [Pa]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a pressure in pascals unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/from_Pa.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_Pa;
