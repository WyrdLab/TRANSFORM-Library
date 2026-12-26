within TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp;
function derivativeValue_der "Time derivative of derivative of polynomial"
  extends Modelica.Icons.Function;
  input Real p[:]
    "Polynomial coefficients (p[1] is coefficient of highest power)";
  input Real u "Abscissa value";
  input Real du "Delta of abscissa value";
  output Real dy
    "Time-derivative of derivative of polynomial w.r.t. input variable at u";
protected
  Integer n=size(p, 1);
algorithm
  dy := secondDerivativeValue(p, u)*du;
  annotation (smoothOrder=2, Documentation(info="<html>
<p>Time derivative of <a href=\"modelica://TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp.derivativeValue\">derivativeValue</a> when <code>u</code> changes at the rate <code>du</code>: the second derivative of the polynomial times <code>du</code>. The coefficients are constant.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Interfaces/Solids/Polynomials_Temp/derivativeValue_der.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"));
end derivativeValue_der;
