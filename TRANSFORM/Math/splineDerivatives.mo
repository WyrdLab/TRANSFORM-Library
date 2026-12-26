within TRANSFORM.Math;
function splineDerivatives  "Function to compute the derivatives for cubic hermite spline interpolation"
  extends TRANSFORM.Icons.Function;
  input Real x[:] "Support point, strict monotone increasing";
  input Real y[size(x, 1)] "Function values at x";
  input Boolean ensureMonotonicity=isMonotonic(y, strict=false)
    "Set to true to ensure monotonicity of the cubic hermite";
  output Real d[size(x, 1)] "Derivative at the support points";
protected
  Integer n=size(x, 1) "Number of data points";
  Real delta[n - 1] "Slope of secant line between data points";
  Real alpha "Coefficient to ensure monotonicity";
  Real beta "Coefficient to ensure monotonicity";
  Real tau "Coefficient to ensure monotonicity";
algorithm
  if (n>1) then
    assert(x[1] < x[n], "x must be strictly increasing.
  Received x[1] = " + String(x[1]) + "
           x[" + String(n) + "] = " + String(x[n]));
  // Check data
    assert(isMonotonic(x, strict=true),
      "x-values must be strictly monontone increasing or decreasing.");
    if ensureMonotonicity then
      assert(isMonotonic(y, strict=false),
        "If ensureMonotonicity=true, y-values must be monontone increasing or decreasing.");
    end if;
  end if;
  // Compute derivatives at the support points
  if n == 1 then
    // only one data point
    d[1] :=0;
  elseif n == 2 then
    // linear function
    d[1] := (y[2] - y[1])/(x[2] - x[1]);
    d[2] := d[1];
  else
    // Slopes of the secant lines between i and i+1
    for i in 1:n - 1 loop
      delta[i] := (y[i + 1] - y[i])/(x[i + 1] - x[i]);
    end for;
    // Initial values for tangents at the support points.
    // End points use one-sided derivatives
    d[1] := delta[1];
    d[n] := delta[n - 1];
    for i in 2:n - 1 loop
      d[i] := (delta[i - 1] + delta[i])/2;
    end for;
  end if;
  // Ensure monotonicity
  if n > 2 and ensureMonotonicity then
    for i in 1:n - 1 loop
      if (abs(delta[i]) < Modelica.Constants.small) then
        d[i] := 0;
        d[i + 1] := 0;
      else
        alpha := d[i]/delta[i];
        beta := d[i + 1]/delta[i];
        // Constrain derivative to ensure monotonicity in this interval
        if (alpha^2 + beta^2) > 9 then
          tau := 3/(alpha^2 + beta^2)^(1/2);
          d[i] := delta[i]*alpha*tau;
          d[i + 1] := delta[i]*beta*tau;
        end if;
      end if;
    end for;
  end if;
  annotation (Documentation(info="<html>
<p>Slopes at the points of a table, for a smooth curve through them with <a href=\"modelica://TRANSFORM.Math.cspline\">cspline</a>. The slope at a point is the mean of the slopes of the two neighboring intervals, and at the two ends that of the only interval.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>With <code>ensureMonotonicity = true</code> the slopes are reduced where needed, so that the curve only rises or only falls [Fritsch1980]. The values <code>y</code> must then only rise or only fall, or the run stops with a message. The default is true for such values and false for others.</li>
<li><code>x</code> must be strictly increasing, or the run stops with a message.</li>
<li>Calculate the slopes once, as a parameter, and not at every step of the run.</li>
</ul>
<h4>References</h4>
<p>[Fritsch1980] Fritsch, F. N. and Carlson, R. E. <i>Monotone piecewise cubic interpolation</i>. SIAM Journal on Numerical Analysis 17 (1980) 238-246, https://doi.org/10.1137/0717021.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/splineDerivatives.html\">Curves and tables through given points</a> (web page).</p>
</html>"));
end splineDerivatives;
