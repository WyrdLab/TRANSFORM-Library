within TRANSFORM.Math;
function cubicHermiteSplineLinearExtrapolation   "Interpolate using a cubic Hermite spline with linear extrapolation"
  extends TRANSFORM.Icons.Function;
  input Real x "Abscissa value";
  input Real x1 "Lower abscissa value";
  input Real x2 "Upper abscissa value";
  input Real y1 "Lower ordinate value";
  input Real y2 "Upper ordinate value";
  input Real y1d "Lower gradient";
  input Real y2d "Upper gradient";
  output Real y "Interpolated ordinate value";
algorithm
  if (x > x1 and x < x2) then
    y := cubicHermiteSpline(
      x=x,
      x1=x1,
      x2=x2,
      y1=y1,
      y2=y2,
      y1d=y1d,
      y2d=y2d);
  elseif x <= x1 then
    // linear extrapolation
    y := y1 + (x - x1)*y1d;
  else
    y := y2 + (x - x2)*y2d;
  end if;
  annotation (smoothOrder=1, Documentation(info="<html>
<p>Cubic through two points with given values and slopes, as <a href=\"modelica://TRANSFORM.Math.cubicHermiteSpline\">cubicHermiteSpline</a>, that goes on as a straight line outside the points. Value and slope are continuous everywhere.</p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>x1</code> must be smaller than <code>x2</code>. This is not checked.</li>
<li>The curve can go beyond the two values between the points, if the slopes are steep against the line that joins them.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/cubicHermiteSplineLinearExtrapolation.html\">Curves and tables through given points</a> (web page).</p>
</html>"));
end cubicHermiteSplineLinearExtrapolation;
