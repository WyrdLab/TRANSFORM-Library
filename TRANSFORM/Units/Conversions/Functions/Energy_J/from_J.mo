within TRANSFORM.Units.Conversions.Functions.Energy_J;
function from_J "Energy: [J] -> [J]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns an energy in joules unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Energy_J/from_J.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_J;
