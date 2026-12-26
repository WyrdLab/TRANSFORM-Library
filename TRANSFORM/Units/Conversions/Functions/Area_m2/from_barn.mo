within TRANSFORM.Units.Conversions.Functions.Area_m2;
function from_barn "Area: [b] -> [m2]"
  extends BaseClasses.from;
algorithm
  y := u*1e-28;
  annotation (Documentation(info="<html>
<p>Converts an area from barns to square meters: <code>y = u*1e-28</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Area_m2/from_barn.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_barn;
