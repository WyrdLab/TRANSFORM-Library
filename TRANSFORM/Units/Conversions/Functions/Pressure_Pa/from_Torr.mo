within TRANSFORM.Units.Conversions.Functions.Pressure_Pa;
function from_Torr "Pressure: [Torr] -> [Pa]"
  extends BaseClasses.from;
algorithm
  y := u * 133.322368;
  annotation (Documentation(info="<html>
<p>Converts a pressure from torr to pascals: <code>y = u*133.322368</code>. A torr is 1/760 of a standard atmosphere, for practical use the same as a millimeter of mercury.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Pressure_Pa/from_Torr.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_Torr;
