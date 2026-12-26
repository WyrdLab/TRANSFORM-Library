within TRANSFORM.HeatExchangers.Utilities.Functions;
function logMean
  "Log mean of the temperature differences at the two ends"
  extends Modelica.Icons.Function;
   input Real dTx "Temperature difference 1";
   input Real dTy "Temperature difference 2";
   input Real small_dT =  1.0 "Scale of the smoothing; below 1 % of it the log mean goes smoothly to zero";
   input Real tol=0.05 "Relative difference of x and y below which a series is used";
   output Real lmTd "Logarithmic mean";
protected
   Real x "Larger absolute value of dTx and dTy";
   Real y "Smaller absolute value of dTx and dTy";
   Real d "Value of y below which a polynomial replaces the log mean";
   Real w "Second-order term of the series";
   Real L_d "Log mean of x and d";
   Real dL_d "Derivative of the log mean to y, at y = d";
   Real s "y/d";
algorithm
   x := max(abs(dTx), abs(dTy));
   y := min(abs(dTx), abs(dTy));
   d := 0.01*min(small_dT, x);
   if sign(dTx) <> sign(dTy) or y <= 0 then // the temperatures cross, or meet at one end
     lmTd := 0;
   elseif x - y <= tol*x then
     w := (x - y)*(x - y)/(12*x*y);
     lmTd := sign(dTx)*(x + y)/2*(1 - w*(1 - 2.2*w));
   elseif y >= d then
     lmTd := sign(dTx)*(x - y)/Modelica.Math.log(x/y);
   else
     // The slope of the log mean is infinite at y = 0. This cubic is zero there and has the value and the slope of the log mean at y = d.
     L_d := (x - d)/Modelica.Math.log(x/d);
     dL_d := (L_d/d - 1)/Modelica.Math.log(x/d);
     s := y/d;
     lmTd := sign(dTx)*(L_d*s*(2 - s) - dL_d*d*s*s*(1 - s));
   end if;
   annotation(derivative(zeroDerivative=small_dT,zeroDerivative=tol)=logMean_der,
    Documentation(info="<html>
<p>Log mean of the temperature differences at the two ends of a heat exchanger, for use in equations: it is defined for any two values, also where the formula has none.</p>
<p>Both differences negative give a negative log mean of the same size as for the positive ones, so the heat flows the other way.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>If one difference is below 1 % of <code>small_dT</code> (or 1 % of the other difference, if that is less), a smooth curve goes from the log mean to zero at a difference of zero. With the default <code>small_dT</code> the change begins at 0.01 K.</li>
<li>If the two differences have opposite signs, so that the temperatures of the fluids would cross, the result is zero: no heat exchanger can do that.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatExchangers/Utilities/Functions/logMean.html\">Heat exchanger with log mean temperature difference</a> (web page).</p>
</html>"));
end logMean;
