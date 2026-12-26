within TRANSFORM.Math;
function quadraticCurve
  "Quadratic curve, including linear extrapolation beyond defined curve limits"
  extends Icons.Function;
  input Real x "abscissa value of interest";
  input Real[3] x_curve "Three points that define the abscissa curve";
  input Real[3] y_curve "Three points that define the ordinate curve";
  output Real y "Ordinate output at x";
protected
  Real y_free "Ordinate without the limit at 0";
  Real[3] c=quadraticCoefficients(x_curve, y_curve)
    "Coefficients of quadratic power consumption curve";
  // Written out: OpenModelica 1.27 gives a wrong derivative of max(v) and min(v) of an array
  Real x_min=min({x_curve[1],x_curve[2],x_curve[3]});
  Real x_max=max({x_curve[1],x_curve[2],x_curve[3]});
  Real slope_21=(y_curve[2] - y_curve[1])/(x_curve[2] - x_curve[1]);
  Real slope_32=(y_curve[3] - y_curve[2])/(x_curve[3] - x_curve[2]);
algorithm
  // Outside the data: the line tangent to the quadratic at the end x leaves
  if x < x_min then
    y_free := c[1] + c[2]*x_min + c[3]*x_min*x_min + (x - x_min)*(c[2] + 2*c[3]*x_min);
  elseif x > x_max then
    y_free := c[1] + c[2]*x_max + c[3]*x_max*x_max + (x - x_max)*(c[2] + 2*c[3]*x_max);
  else
    y_free := c[1] + c[2]*x + c[3]*x*x;
  end if;
  // Convex: (slope_32 - slope_21)/(x_curve[3] - x_curve[1]) is c[3], also for falling x_curve
  // Two variables: OpenModelica 1.27 differentiates y := f(y) with the new y
  y := if (slope_32 - slope_21)*(x_curve[3] - x_curve[1]) > 0 then max(0.0, y_free) else y_free;
  annotation (Documentation(info="<html>
<p>Returns the quadratic through the three points (<code>x_curve</code>, <code>y_curve</code>).
Outside the range of <code>x_curve</code> it continues along the tangent of that quadratic at the
end <code>x</code> leaves. Where the slope rises with <code>x</code> (a convex curve) the
result is not less than 0.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/quadraticCurve.html\">Curves and tables through given points</a> (web page).</p>
</html>"));
end quadraticCurve;
