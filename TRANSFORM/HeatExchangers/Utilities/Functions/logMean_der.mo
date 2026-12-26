within TRANSFORM.HeatExchangers.Utilities.Functions;
function logMean_der "Derivative of logMean"
  input Real dTx "Temperature difference 1";
  input Real dTy "Temperature difference 2";
  input Real small_dT =  1.0 "Scale of the smoothing; below 1 % of it the log mean goes smoothly to zero";
  input Real tol=0.05 "Relative difference of x and y below which a series is used";
  input Real dx "Derivative of temperature difference 1";
  input Real dy "Derivative of temperature difference 2";
  output Real dlmTd "Derivative of the logarithmic mean";
protected
  Real x "Larger absolute value of dTx and dTy";
  Real y "Smaller absolute value of dTx and dTy";
  Real d "Value of y below which a polynomial replaces the log mean";
  Real w "Second-order term of the series";
  Real L "Log mean of x and y, in the polynomial of x and d";
  Real dL_d "Derivative of the log mean to y, at y = d";
  Real s "y/d";
  Real lxy "Logarithm in L";
  Real der_x "Derivative of x, with the sign of dTx";
  Real der_y "Derivative of y, with the sign of dTx";
  Real der_d "Derivative of d";
  Real der_w "Derivative of w";
  Real der_L "Derivative of L";
  Real der_dL_d "Derivative of dL_d";
  Real der_s "Derivative of s";
algorithm
  // Every branch is the derivative of the branch of logMean with the same condition
  x := max(abs(dTx), abs(dTy));
  y := min(abs(dTx), abs(dTy));
  d := 0.01*min(small_dT, x);
  if abs(dTx) >= abs(dTy) then
    der_x := dx;
    der_y := dy;
  else
    der_x := dy;
    der_y := dx;
  end if;
  // The log mean is odd: for two negative differences the signs of value and argument cancel, so der_x and der_y need none
  if sign(dTx) <> sign(dTy) or y <= 0 then
    dlmTd := 0;
  elseif x - y <= tol*x then
    w := (x - y)*(x - y)/(12*x*y);
    der_w := (x - y)*(der_x - der_y)/(6*x*y) - w*(der_x/x + der_y/y);
    dlmTd := (der_x + der_y)/2*(1 - w*(1 - 2.2*w)) - (x + y)/2*(1 - 4.4*w)*der_w;
  elseif y >= d then
    lxy := Modelica.Math.log(x/y);
    L := (x - y)/lxy;
    dlmTd := ((1 - L/x)*der_x + (L/y - 1)*der_y)/lxy;
  else
    lxy := Modelica.Math.log(x/d);
    L := (x - d)/lxy;
    dL_d := (L/d - 1)/lxy;
    s := y/d;
    der_d := if x < small_dT then 0.01*der_x else 0;
    der_L := (1 - L/x)/lxy*der_x + dL_d*der_d;
    der_dL_d := (der_L/d - L*der_d/(d*d) - dL_d*(der_x/x - der_d/d))/lxy;
    der_s := (der_y - s*der_d)/d;
    dlmTd := der_L*s*(2 - s) + 2*L*(1 - s)*der_s
      - (der_dL_d*d + dL_d*der_d)*s*s*(1 - s) - dL_d*d*s*(2 - 3*s)*der_s;
  end if;
  annotation (Documentation(info="<html>
<p>Time derivative of <a href=\"modelica://TRANSFORM.HeatExchangers.Utilities.Functions.logMean\">logMean</a> for a constant <code>small_dT</code> and <code>tol</code>. A tool uses it by itself where it needs the derivative.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatExchangers/Utilities/Functions/logMean_der.html\">Heat exchanger with log mean temperature difference</a> (web page).</p>
</html>"));
end logMean_der;
