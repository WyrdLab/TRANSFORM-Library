within TRANSFORM.HeatExchangers.ClosureRelations.Models.EffectivenessNTU_Relations;
partial model PartialMethod "Base model of the relations with one formula for all C_r"
  extends PartialEffectivenessNTU;
  SItf.NonDim method "Effectiveness or NTU from the formula of the arrangement";
  parameter Boolean epsilonMethod=true
    "= true to use the formula epsilon = f(NTU), false NTU = f(epsilon)"
    annotation (Dialog(tab="Advanced"));
equation
  if epsilonMethod then
    epsilon = method;
  else
    NTU = method;
  end if;
  annotation (
    defaultComponentName="effectivenessNTU",
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Base of the relations that have one formula for all ratios <code>C_r</code> from zero to one. The model of a flow arrangement gives this formula as <code>method</code>.</p>
<h4>Use</h4>
<ul>
<li>Set <code>epsilonMethod = inputNTU</code>, if the arrangement has both formulas. Otherwise the tool solves the given formula for the other quantity.</li>
<li>At a ratio of zero, for a fluid that boils or condenses, <code>method</code> must give <code>epsilon = 1 - exp(-NTU)</code>, the limit of every arrangement.</li>
</ul>
</html>"));
end PartialMethod;
