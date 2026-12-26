within TRANSFORM.Math;
function cubicRoots_Real
  "Analytical solution for the real roots of a cubic equation (a*x^3+b*x^2+c*x+d=0)"
  //http://mathworld.wolfram.com/CubicFormula.html
  input Real a "Factor of x^3, not zero";
  input Real b "Factor of x^2";
  input Real c "Factor of x";
  input Real d "Constant term";
  output Real[3] roots "Real roots, 999 in place of a complex one";
  output Real nRoots "1: one real root; 2: equal roots; 3: three different real roots";
protected
  Complex[3] cRoots;
algorithm
  (cRoots,nRoots) :=TRANSFORM.Math.ComplexMath.ccubicRoots(
    a=a,
    b=b,
    c=c,
    d=d);
  if nRoots == 1 then
    // A real root has an imaginary part of 0: ccubicRoots removes its rounding. Other roots get an arbitrary
    // value for differentiation.
    for i in 1:3 loop
      if abs(cRoots[i].im) <= 0 then
        roots[i] :=cRoots[i].re;
      else
        roots[i] :=999;
      end if;
    end for;
  else
    // When nRoots = 2, two of the roots will be the same and all are real.
    for i in 1:3 loop
      roots[i] :=cRoots[i].re;
    end for;
  end if;
  annotation (Documentation(info="<html>
<p>Real roots of <code>a*x^3 + b*x^2 + c*x + d = 0</code>. <a href=\"modelica://TRANSFORM.Math.ComplexMath.ccubicRoots\">ccubicRoots</a> gives the complex ones too, and <a href=\"modelica://TRANSFORM.Math.cubicRoots_SingleReal\">cubicRoots_SingleReal</a> the only root in an interval.</p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>a</code> must not be zero, or the run stops with a message.</li>
<li>If <code>nRoots</code> is 1, only one element of <code>roots</code> is a root, not always the first. The other two are 999.</li>
<li>If <code>nRoots</code> is 2, two or all three of the roots are equal, and all three elements are given.</li>
<li>The roots are not sorted.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/cubicRoots_Real.html\">Roots of a cubic equation</a> (web page).</p>
</html>"));
end cubicRoots_Real;
