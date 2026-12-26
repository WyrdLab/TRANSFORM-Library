within TRANSFORM.Math;
function smoothMax_quadratic
  extends TRANSFORM.Icons.Function;
  import Modelica.Math;
  input Real x1 "First argument of smooth operator";
  input Real x2 "Second argument of smooth operator";
  input Real dx
  "Approximate difference between x1 and x2, below which regularization starts";
  output Real y "Result of smooth operator";
protected
  Real k = dx;
  Real h;
algorithm
  // One branch for max() and abs(), so that the derivative is right at x1 = x2 too
  if x1 >= x2 then
    h :=max(k - (x1 - x2), 0);
    y :=x1 + h^2/(4*k);
  else
    h :=max(k - (x2 - x1), 0);
    y :=x2 + h^2/(4*k);
  end if;
   annotation (smoothOrder=1, Documentation(info="<html>
<p>An implementation of the smooth maximum using a quadratic term approach.</p>
<p><img src=\"modelica://TRANSFORM/Resources/Images/Information/smoothMax.jpg\"/></p>
<p><br><br>Source:</p>
<ul>
<li><a href=\"http://iquilezles.org/www/articles/smin/smin.htm\">http://iquilezles.org/www/articles/smin/smin.htm</a> </li>
</ul>
</html>"));
end smoothMax_quadratic;
