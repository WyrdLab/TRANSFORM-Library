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
    if abs(x + k) <= Modelica.Constants.eps then
      sum := Modelica.Constants.inf;
    else
      sum := sum + 1/(x + k);
    end if;
  end for;

  psi := log(z) - 1/(2*z) - 1/(12*z^2) + 1/(120*z^4) - 1/(252*z^6) - sum;

  annotation (Documentation(info="<html>
<p>Implementation of the psi or digamma function. See also scipy.special.psi or scipy.special.digamma</p>
<p>Source:</p>
<p> - http://scipp.ucsc.edu/~haber/ph116A/psifun_11.pdf</p>
<p>- NATIONAL INSTITUTE OF STANDARDS AND TECHNOLOGY, <i>NIST handbook of mathematical functions</i>, F. W. J. Olver et al., Eds., Cambridge University Press, Cambridge New York Melbourne (2010). </p>
</html>"));
end psi;
