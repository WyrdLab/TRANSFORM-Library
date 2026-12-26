within TRANSFORM.HeatExchangers.Utilities.Functions;
function LMTD
  "Log mean temperature difference from the four end temperatures"
  extends Modelica.Icons.Function;
  input SI.Temperature T_hi "Hot stream inlet temperature";
  input SI.Temperature T_ho "Hot stream outlet temperature";
  input SI.Temperature T_ci "Cold stream inlet temperature";
  input SI.Temperature T_co "Cold stream outlet temperature";
  input Boolean counterCurrent "= true for counter flow, false for parallel flow";
  output SI.TemperatureDifference dT_lm "Log mean temperature difference";
  output SI.TemperatureDifference dT_1 "Temperature difference at the hot inlet end";
  output SI.TemperatureDifference dT_2 "Temperature difference at the hot outlet end";
algorithm
  if counterCurrent then
    dT_1 :=T_hi - T_co;
    dT_2 :=T_ho - T_ci;
  else
    dT_1 :=T_hi - T_ci;
    dT_2 :=T_ho - T_co;
  end if;
  assert(dT_1*dT_2 >= 0 or abs(dT_1 - dT_2) <= 1e-9, "The temperatures of the two streams cross, so there is no log mean temperature difference and 0 is returned: the difference is "
     + String(dT_1) + " K at the hot inlet end and " + String(dT_2) + " K at the hot outlet end. Check T_hi, T_ho, T_ci, T_co and counterCurrent.",
    AssertionLevel.warning);
  // Equal end differences give 0/0 in the log mean; its limit is their mean.
  dT_lm := if dT_1*dT_2 <= 0 then 0
    elseif abs(dT_1 - dT_2) <= 1e-6*abs(dT_1) then 0.5*(dT_1 + dT_2)
    else (dT_1 - dT_2)/log(dT_1/dT_2);
  annotation (Documentation(info="<html>
<p>Log mean temperature difference from the inlet and outlet temperatures of the two fluids. <a href=\"modelica://TRANSFORM.HeatExchangers.Utilities.Functions.logMean\">logMean</a> takes the two end differences instead and is meant for equations, where these may become equal or change sign while the tool solves.</p>
<p>If the temperatures of the two fluids cross, so that the two end differences have opposite signs, there is no log mean: the function returns 0 with a warning.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatExchangers/Utilities/Functions/LMTD.html\">Heat exchanger with log mean temperature difference</a> (web page).</p>
</html>"));
end LMTD;
