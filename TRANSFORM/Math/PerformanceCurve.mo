within TRANSFORM.Math;
function PerformanceCurve "Smooth curve through points, read at x divided by a relative speed"
  input Real x "Value of interest, at the relative speed r_N";
  input Real x_curve[:] "Abcissa";
  input Real y_curve[size(x_curve, 1)] "Ordinate";
  input Real d[size(x_curve, 1)]=TRANSFORM.Math.splineDerivatives(
      x=x_curve,
      y=y_curve,
      ensureMonotonicity=TRANSFORM.Math.isMonotonic(x=y_curve, strict=false))
    "Derivatives at the support points (precomputed; default keeps backward compatibility)";
  input Real r_N(unit="1") "Relative revolution, r_N=N/N_nominal";
  input Real delta=0.05
    "Small value for switching implementation around zero rpm";
  output Real y "Output at x";

protected
  Integer n=size(x_curve, 1) "Dimension of data vector";
  Real r_R(unit="1") "Relative revolution, bounded below by delta";
  Real ratio "Ratio of x/r_N";
  Integer i "Integer to select data interval";

algorithm
  // For r_N < delta, we restrict r_N in the term V_flow/r_N.
  // This is done using a cubic spline in a region 0.75*delta < r_N < 1.25*r_N
  // We call this restricted value r_R
  if r_N > delta then
    r_R :=r_N;
  elseif r_N < 0 then
    r_R := 0.5*delta;
  else
    // Restrict r_N using a spline
    r_R :=TRANSFORM.Math.cubicHermiteSpline(
      x=r_N,
      x1=0,
      x2=delta,
      y1=0.5*delta,
      y2=delta,
      y1d=0,
      y2d=1);
  end if;
  if n == 1 then
    y := y_curve[1];
  else
    i := 1;
    // The use of the max function to avoids problems for low speeds
    // and turned off pumps
//     ratio := x/TRANSFORM.Math.smoothMax_splice(
//       x1=r_N,
//       x2=0.1,
//       deltaX=delta);
    ratio := x/r_R;
    for j in 1:n - 1 loop
      if ratio > x_curve[j] then
        i := j;
      end if;
    end for;
    // Extrapolate or interpolate the data
    y := TRANSFORM.Math.cubicHermiteSplineLinearExtrapolation(
      x=ratio,
      x1=x_curve[i],
      x2=x_curve[i + 1],
      y1=y_curve[i],
      y2=y_curve[i + 1],
      y1d=d[i],
      y2d=d[i + 1]);
  end if;
annotation(
  smoothOrder=1,
  derivative(
    zeroDerivative=x_curve,
    zeroDerivative=y_curve,
    zeroDerivative=d,
    zeroDerivative=delta) = PerformanceCurve_der,
  Documentation(info="<html>
<p>Curve through points <code>(x_curve, y_curve)</code>, read at the abscissa <code>x/r_N</code>. The pump models use it for curves of head and power that are given at the nominal speed: <code>x</code> is the flow and <code>r_N</code> the speed over the nominal one. The curve is that of <a href=\"modelica://TRANSFORM.Math.cspline\">cspline</a>, with straight lines outside the points.</p>
<h4>Equations</h4>
<pre>y = f(x/r_R)
r_R = r_N                               for r_N &gt; delta
    = delta/2*(1 + (r_N/delta)^2)       for 0 &lt;= r_N &lt;= delta
    = delta/2                           for r_N &lt; 0</pre>
<h4>Assumptions and limits</h4>
<ul>
<li>Only the abscissa is scaled. Multiply the result by <code>r_N^2</code> for a head and by <code>r_N^3</code> for a power.</li>
<li><code>r_R</code> keeps the division finite when the pump stops. Below <code>delta</code> the similarity law therefore does not hold.</li>
<li><code>x_curve</code> must be strictly increasing.</li>
<li><code>x_curve</code>, <code>y_curve</code>, <code>d</code> and <code>delta</code> must be constant in time.</li>
</ul>
<h4>Use</h4>
<ul>
<li>Calculate the slopes <code>d</code> once, as a <code>final parameter</code> with <a href=\"modelica://TRANSFORM.Math.splineDerivatives\">splineDerivatives</a>. The default calculates them in every call.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/PerformanceCurve.html\">Curves and tables through given points</a> (web page).</p>
</html>"));
end PerformanceCurve;
