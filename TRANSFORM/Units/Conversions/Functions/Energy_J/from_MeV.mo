within TRANSFORM.Units.Conversions.Functions.Energy_J;
function from_MeV "Energy: [MeV] -> [J]"
  extends BaseClasses.from;
algorithm
  y := u*1.60218e-13;
  annotation (Documentation(info="<html>
<p>Converts an energy from megaelectronvolts to joules: <code>y = u*1.60218e-13</code>. One MeV is 1.602176634e-13 J, rounded here to six digits.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Energy_J/from_MeV.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_MeV;
