within TRANSFORM.Units.Conversions.Functions.Area_m2;
function to_barn "Area: [m2] -> [b]"
  extends BaseClasses.to;
algorithm
  y := u/(1e-28);
  annotation (Documentation(info="<html>
<p>Converts an area from square meters to barns: <code>y = u*1e28</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Area_m2/to_barn.html\">Unit conversions</a> (web page).</p>
</html>"));
end to_barn;
