within TRANSFORM.HeatExchangers.ClosureRelations.Models.EffectivenessNTU_Relations;
model ConcentricTube "Concentric tube | Counter or parallel flow"
  extends PartialMethod;
  parameter Boolean counterflow=false "= true for counter flow, false for parallel flow";
protected
  Boolean counter=not (counterflow == reversed) "= true if the two streams now flow against each other";
equation
  assert(counter or epsilon*(1 + C_r) <= 1 + 1e-6, "Parallel flow cannot reach the effectiveness " + String(epsilon) + ": its limit for a very large area is 1/(1 + C_r) = "
     + String(1/(1 + C_r)) + ". The given temperatures ask for a cold outlet hotter than the hot outlet, which needs counter flow (counterflow = true) or cross flow.");
  if epsilonMethod then
    if not counter then
      method = (1 - exp(-NTU*(1 + C_r)))/(1 + C_r);
    else
      method = noEvent(if C_r < 1 - 1e-6 then (1 - exp(-NTU*(1 - C_r)))/(1 - C_r*exp(-
        NTU*(1 - C_r))) else NTU/(1 + NTU));
    end if;
  else
    if not counter then
      method = -log(1 - epsilon*(1 + C_r))/(1 + C_r);
    else
      method = noEvent(if C_r < 1 - 1e-6 then 1/(C_r - 1)*log((epsilon - 1)/(epsilon*
        C_r - 1)) else epsilon/(1 - epsilon));
    end if;
  end if;
  annotation (defaultComponentName="effectivenessNTU",
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Effectiveness-NTU relations of a concentric tube exchanger [Incropera2007, Tables 11.3 and 11.4, pp. 689-690].</p>
<h4>Use</h4>
<ul>
<li>Set <code>counterflow = true</code> for counter flow. The default is parallel flow.</li>
</ul>
<h4>References</h4>
<p>[Incropera2007] Incropera, F. P. and DeWitt, D. P. <i>Fundamentals of Heat and Mass Transfer</i>, 6th edition, 2007.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatExchangers/ClosureRelations/Models/EffectivenessNTU_Relations/ConcentricTube.html\">Heat exchanger with given conductance, effectiveness method</a> (web page).</p>
</html>"));
end ConcentricTube;
