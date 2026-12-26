within TRANSFORM.Math;
function spliceTanh_der "Derivative of spliceTanh"
  extends TRANSFORM.Icons.Function;
  input Real pos "Value after the change";
  input Real neg "Value before the change";
  input Real x "Function argument";
  input Real deltax=1 "Half the width of the change";
  input Real dpos "Derivative of pos";
  input Real dneg "Derivative of neg";
  input Real dx "Derivative of x";
  input Real ddeltax=0 "Derivative of deltax";
  output Real y "Derivative of the result";
protected
  Real scaledX;
  Real scaledX1;
  Real dscaledX1;
  Real y_int;
algorithm
  scaledX1 := if abs(deltax) > 0 then x/deltax elseif x >= 0 then 1 else -1;
  scaledX := scaledX1*Modelica.Math.asin(1);
  dscaledX1 := if abs(deltax) > 0 then (dx - scaledX1*ddeltax)/deltax else 0;
  if scaledX1 <= -0.99999999999 then
    y_int := 0;
  elseif scaledX1 >= 0.9999999999 then
    y_int := 1;
  else
    y_int := (Modelica.Math.tanh(Modelica.Math.tan(scaledX)) + 1)/2;
  end if;
  y := dpos*y_int + (1 - y_int)*dneg;
  if (abs(scaledX1) < 1) then
    y := y + (pos - neg)*dscaledX1*Modelica.Math.asin(1)/2/(
      Modelica.Math.cosh(Modelica.Math.tan(scaledX))*Modelica.Math.cos(
      scaledX))^2;
  end if;
  annotation (Documentation(info="<html>
<p>Derivative of spliceTanh. See spliceTanh.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Math/spliceTanh_der.html\">Smooth transitions, limits and powers</a> (web page).</p>
</html>"));
end spliceTanh_der;
