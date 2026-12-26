within TRANSFORM.Fluid.ClosureRelations.VoidFraction;
model Homogeneous_wSlipVelocity
  "Volume void fraction with velocity slip ratio (i.e., S = 1 is homogeneous model)"
  extends PartialVoidFraction;
equation
  alphaV = rho_p*x_abs/(S*rho_s*(1 - x_abs) + rho_p*x_abs);
  annotation (Documentation(info="<html>
<p>Void fraction from the quality and the slip ratio <code>S</code>, the velocity of the secondary phase (e.g., vapor) over that of the primary phase (e.g., liquid). With <code>S = 1</code> it is the homogeneous model. The function <code>alphaV_Homogeneous_wSlipRatio</code> has the same relation.</p>
<p>In a pipe the slip ratio acts on friction and static head. The volumes hold the mass that goes with it only with <code>use_slipMass = true</code> in the pipe.</p>
<h4>Equations</h4>
<pre>alphaV = rho_p*x_abs/(S*rho_s*(1 - x_abs) + rho_p*x_abs)</pre>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/VoidFraction/Homogeneous_wSlipVelocity.html\">Void fraction</a> (web page).</p>
</html>"));
end Homogeneous_wSlipVelocity;
