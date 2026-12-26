within TRANSFORM.Math.ComplexMath;
function ccubicRoots
  "Analytical solution for the roots of a cubic equation (a*x^3+b*x^2+c*x+d=0)"
  //http://mathforcollege.com/nm/mws/gen/03nle/mws_gen_nle_bck_exactcubic.pdf
  import TRANSFORM.Math.ComplexMath.csqrt;
  import 'abs' = Modelica.ComplexMath.abs;
  input Real a "Factor of x^3, not zero";
  input Real b "Factor of x^2";
  input Real c "Factor of x";
  input Real d "Constant term";
  output Complex[3] roots "All three roots";
  output Real nRoots "1: one real root; 2: equal roots; 3: three different real roots";
  output Real re[3] "Real parts of roots (roots[:].re)";
  output Real im[3] "Imaginary parts of roots (roots[:].im)";
protected
  Real eps = Modelica.Constants.eps;
  Real f, e, s, theta, r;
  Real w_2 "Other solution for w, if it is the larger one";
  Real D "polynomial discriminant";
  Real R "Size of the largest root";
  Real D_eps "Rounding of D";
  Complex w;
  Complex[3] z;
  Complex[3] y;
algorithm
 assert(abs(a)>0, "Cubic root solver cannot handle a=0 at this time");
  f :=1/a*(d + 2*b^3/(27*a^2) - b*c/(3*a));
  e :=1/a*(c - b^2/(3*a));
  s :=-e/3;
  D := (1/3*e)^3 + 0.25*f^2;
  // e and f are differences of terms of the size R^2 and R^3, which leave a rounding of eps times these
  R :=max({abs(b/a),sqrt(abs(c/a)),abs(d/a)^(1/3)});
  D_eps :=5*eps*abs(f)*R^3 + 10/9*eps*e^2*R^2 + (5*eps*R^3)^2;
  if abs(D) > D_eps then
    if D > 0 then
      nRoots :=1;
    else
      nRoots :=3;
    end if;
  else
    nRoots :=2;
  end if;
  // Positive portion of w solution.
  // Negative and positive return identical solutions so only one is needed.
  w :=(-Complex(f,0) + csqrt(f^2 + 4*e^3/27))/2;
  if f > 0 and w.im == 0 then
    // The sum above nearly cancels. The other solution does not, and the product of both is s^3.
    w_2 :=-(f + sqrt(f^2 + 4*e^3/27))/2;
    w :=Complex(s^3/w_2, 0);
    if w.re == 0 then
      w :=Complex(w_2, 0);
    end if;
  end if;
  theta :=atan2(w.im, w.re);
  r :='abs'(w);
  z[1] :=Complex(r^(1/3)*cos(theta/3),r^(1/3)*sin(theta/3));
  z[2] :=Complex(r^(1/3)*cos((theta + 2*pi)/3),r^(1/3)*sin((theta + 2*pi)/3));
  z[3] :=Complex(r^(1/3)*cos((theta + 4*pi)/3),r^(1/3)*sin((theta + 4*pi)/3));
  for i in 1:3 loop
    if r > 0 then
      y[i] :=z[i] + Complex(s,0)/z[i];
    else
      y[i] :=Complex(0,0);
    end if;
    // Values less than the rounding, which follows the size of the roots, are set to zero
    if abs(y[i].im) < 4*eps*R then
      y[i].im :=0;
    end if;
    roots[i] :=y[i] - Complex(b/(3*a),0);
    if abs(roots[i].re) < eps*R then
      roots[i].re :=0;
    end if;
  end for;
  // re and im repeat roots as Real arrays. OpenModelica 1.27.1 cannot set an array of Complex
  // records in a model from a function call, so a model that must run there skips roots:
  // (, nRoots, re, im) = ccubicRoots(a, b, c, d);
  re := roots.re;
  im := roots.im;
  annotation (Documentation(info="<html>
<p>All three roots of <code>a*x^3 + b*x^2 + c*x + d = 0</code>, real or complex, from the formula of Vieta. <a href=\"modelica://TRANSFORM.Math.cubicRoots_Real\">cubicRoots_Real</a> returns the real ones only.</p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>a</code> must not be zero, or the run stops with a message.</li>
<li><code>nRoots</code> is 1 for one real root and two complex ones, 3 for three different real roots, and 2 if two or all three roots are equal.</li>
<li>The roots are not sorted.</li>
</ul>
<h4>Use</h4>
<ul>
<li><code>re</code> and <code>im</code> hold the same roots as arrays of real numbers. Use them in a model that must also run in OpenModelica, which cannot take an array of complex numbers from a function: <code>(, nRoots, re, im) = ccubicRoots(a, b, c, d);</code></li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/ComplexMath/ccubicRoots.html\">Roots of a cubic equation</a> (web page).</p>
</html>"));
end ccubicRoots;
