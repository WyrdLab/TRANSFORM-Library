within TRANSFORM.Units.Conversions.Functions.MassFlowRate_kg_s;
function from_kg_s "Mass Flow Rate: [kg/s] -> [kg/s]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a mass flow rate in kilograms per second unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/MassFlowRate_kg_s/from_kg_s.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_kg_s;
