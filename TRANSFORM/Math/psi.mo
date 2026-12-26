within TRANSFORM.Math;
function psi "Psi or digamma function: d(gamma)/dx/gamma"
  extends TRANSFORM.Icons.Function;
  input Real x "Input value";
  input Integer nk=10 "Least number of summations";
  output Real psi "psi function value";

protected
  Integer N=max(nk, integer(ceil(10 - x))) "Last term of the sum, so that z is above 10";
  Real z=x + N + 1 "Argument of the asymptotic series";
  Real sum=0.0;

algorithm

  // psi(x) = psi(x + N + 1) - sum(1/(x + k) for k in 0:N), with the asymptotic series for the first term
  for k in 0:N loop
    if x + k == 0 then
      sum := Modelica.Constants.inf;
    else
      sum := sum + 1/(x + k);
    end if;
  end for;

  psi := log(z) - 1/(2*z) - 1/(12*z^2) + 1/(120*z^4) - 1/(252*z^6) - sum;

  annotation (Documentation(info="<html>
<p>Digamma function, the derivative of the logarithm of the magnitude of the gamma function: <code>psi(x) = d(ln(abs(gamma(x))))/dx</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>At 0 and at negative whole numbers the function has no value; do not call it there.</li>
</ul>
<h4>References</h4>
<p>[Olver2010] Olver, F. W. J. et al. (eds.) <i>NIST Handbook of Mathematical Functions</i>. Cambridge University Press, 2010.</p>
<p>Lecture notes of H. Haber, http://scipp.ucsc.edu/~haber/ph116A/psifun_11.pdf</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/psi.html\">Bessel, gamma and other special functions</a> (web page).</p>
</html>"));
end psi;
