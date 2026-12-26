within TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp;
function evaluate_der
  "Evaluate derivative of polynomial at a given abscissa value"
  extends Modelica.Icons.Function;
  input Real p[:]
    "Polynomial coefficients (p[1] is coefficient of highest power)";
  input Real u "Abscissa value";
  input Real du "Delta of abscissa value";
  output Real dy "Value of derivative of polynomial at u";
protected
  Integer n=size(p, 1);
  Real d "Derivative with respect to u";
  Real d_last;
algorithm
  // OpenModelica 1.27 differentiates y := f(y) with the new y, and size() as if it changed with p:
  // two variables, and n only in an index
  d := 0;
  for k in n - 1:-1:1 loop
    d_last := d;
    d := p[n - k]*k + u*d_last;
  end for;
  dy := d*du;
  annotation (smoothOrder=2, Documentation(info="<html>
<p>Time derivative of <a href=\"modelica://TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp.evaluate\">evaluate</a> when <code>u</code> changes at the rate <code>du</code>. The coefficients are constant.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Interfaces/Solids/Polynomials_Temp/evaluate_der.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"));
end evaluate_der;
