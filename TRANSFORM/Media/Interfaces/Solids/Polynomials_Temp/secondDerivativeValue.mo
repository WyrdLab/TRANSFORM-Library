within TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp;
function secondDerivativeValue
  "Value of 2nd derivative of polynomial at abscissa value u"
  extends Modelica.Icons.Function;
  input Real p[:]
    "Polynomial coefficients (p[1] is coefficient of highest power)";
  input Real u "Abscissa value";
  output Real y "Value of 2nd derivative of polynomial at u";
protected
  Integer n=size(p, 1);
  Real y_last;
algorithm
  // OpenModelica 1.27 differentiates y := f(y) with the new y, and size() as if it changed with p:
  // two variables, and n only in an index
  y := 0;
  for k in n - 1:-1:2 loop
    y_last := y;
    y := p[n - k]*k*(k - 1) + u*y_last;
  end for;
  annotation (smoothOrder=2, Documentation(info="<html>
<p>Second derivative, with respect to <code>u</code>, of the polynomial <code>p[1]*u^(n-1) + ... + p[n-1]*u + p[n]</code>, where <code>n</code> is the number of coefficients. The polynomial needs at least three coefficients.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Interfaces/Solids/Polynomials_Temp/secondDerivativeValue.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"));
end secondDerivativeValue;
