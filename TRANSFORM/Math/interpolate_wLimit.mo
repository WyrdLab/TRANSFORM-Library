within TRANSFORM.Math;
function interpolate_wLimit "Linear interpolation in a table, with a choice of what happens outside"
  input Real x[:]
    "Abscissa table vector (strict monotonically increasing values required)";
  input Real y[size(x, 1)] "Ordinate table vector";
  input Real xi "Desired abscissa value";
  input Integer iLast=1 "Index used in last search";
  input Boolean useBound = false "= true then value outside bounds are constant";
  output Real yi "Ordinate value corresponding to xi";
  output Integer iNew=1 "xi is in the interval x[iNew] <= xi < x[iNew+1]";
algorithm
   (yi,iNew) :=Modelica.Math.Vectors.interpolate(
    x,
    y,
    xi,
    iLast);
   if useBound then
    yi :=if xi < x[1] then y[1] elseif xi > x[end] then y[end] else yi;
  end if;
  annotation (Documentation(info="<html>
<p>Linear interpolation in a table <code>y(x)</code>. It is <code>Modelica.Math.Vectors.interpolate</code> with a choice of what happens outside the table.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>Outside the table the result goes on along the straight line of the first or last interval. With <code>useBound = true</code> it keeps the first or last value.</li>
<li><code>x</code> must be strictly increasing. The run stops with a message where it reads an interval that is not.</li>
<li>The slope jumps at every point of the table. <a href=\"modelica://TRANSFORM.Math.cspline\">cspline</a> gives a curve with a continuous slope.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/interpolate_wLimit.html\">Curves and tables through given points</a> (web page).</p>
</html>"));
end interpolate_wLimit;
