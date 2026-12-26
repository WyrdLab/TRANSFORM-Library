within TRANSFORM.Math;
function psi "Psi or digamma function: d(gamma)/dx/gamma"
  extends TRANSFORM.Icons.Function;
  input Real x "Input value";
  input Integer nk=10 "Number of summations";
  output Real psi "psi function value";

protected
  Real gamma=0.57721566490153286060;
  Real sum=0.0;
  Integer k;

algorithm

  for i in 1:nk + 1 loop
    k := i - 1;
    if abs(x + k) <= Modelica.Constants.eps then
      sum := Modelica.Constants.inf;
    else
      sum := sum + (1/(x + k) - 1/(k + 1));
    end if;
  end for;

  psi := -gamma - sum;

  annotation (Documentation(info="<html>
<p>Digamma function, the derivative of the logarithm of the gamma function: <code>psi(x) = d(ln(gamma(x)))/dx</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>At 0 and at negative whole numbers the function has no value; do not call it there.</li>
</ul>
<h4>References</h4>
<p>[Olver2010] Olver, F. W. J. et al. (eds.) <i>NIST Handbook of Mathematical Functions</i>. Cambridge University Press, 2010.</p>
<p>Lecture notes of H. Haber, http://scipp.ucsc.edu/~haber/ph116A/psifun_11.pdf</p>
</html>"));
end psi;
