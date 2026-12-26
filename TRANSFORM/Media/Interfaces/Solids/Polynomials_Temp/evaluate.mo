within TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp;
function evaluate "Evaluate polynomial at a given abscissa value"
  extends Modelica.Icons.Function;
  input Real p[:]
    "Polynomial coefficients (p[1] is coefficient of highest power)";
  input Real u "Abscissa value";
  output Real y "Value of polynomial at u";
algorithm
  y := p[1];
  for j in 2:size(p, 1) loop
    y := p[j] + u*y;
  end for;
  annotation (derivative(zeroDerivative=p) = evaluate_der,
    Documentation(info="<html>
<p>Value of the polynomial <code>p[1]*u^(n-1) + ... + p[n-1]*u + p[n]</code>, where <code>n</code> is the number of coefficients.</p>
<p>A time derivative of the result holds the coefficients constant.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Interfaces/Solids/Polynomials_Temp/evaluate.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"));
end evaluate;
