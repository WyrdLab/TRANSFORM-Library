within TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.TubesAndConduits.SinglePhase.LaminarAndQuadraticTurbulent_MSL.Internal;
function Re_quadratic "Reynolds number from which on friction is quadratic"
  extends Modelica.Icons.Function;
  input SI.ReynoldsNumber Re1 "Boundary between laminar regime and transition";
  input SI.ReynoldsNumber Re_turbulent "Lowest value of the result";
  input Real Delta "Relative roughness";
  output SI.ReynoldsNumber Re2 "Boundary between transition and turbulent regime";
protected
  // The limit of Delta: without roughness the calling functions stop with a message, but only after this declaration
  Real a=Re1/(64*(2*Modelica.Math.log10(3.7/max(Delta, Modelica.Constants.eps)))^2) "Quadratic over laminar loss at Re1";
  Real w=sqrt(2) "Square root of the ratio of the slopes at Re2 and Re1";
algorithm
  // The cubic polynomial between laminar loss 64*Re at Re1 and quadratic loss at Re2 rises everywhere if its mean slope s and
  // the slopes d1, d2 at its ends meet 3*s >= d1 + d2 - sqrt(d1*d2). The limit is a polynomial of fourth order in w = sqrt(d2/d1),
  // convex and positive at the first estimate: Newton's method comes down to the root, to rounding in 6 steps for any roughness.
  Re2 := Re_turbulent;
  if a < 1 then
    for i in 1:6 loop
      w := w - (w^2*(0.5*w^2 + w - 1) - 2*a*(2 + w - w^2))/(2*w^3 + 3*w^2 - 2*w - 2*a*(1 - 2*w));
    end for;
    Re2 := max(Re_turbulent, w^2/(2*a)*Re1);
  end if;
  annotation (Documentation(info="<html>
<p>Start of the quadratic law of friction: <code>Re_turbulent</code>, or in smooth pipes the lowest Reynolds number from which on the pressure loss rises with the flow over the whole transition.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The transition is the cubic polynomial of <code>dp_fric_of_m_flow</code>, which has the loss and the slope of the laminar law at <code>Re1</code> and those of the quadratic law at the result.</li>
<li>With <code>Re_turbulent = 4000</code> the result is larger below a relative roughness of 7.4e-5, for example 6238 at 1e-6; with 2300 below 3e-3.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/PressureLoss/Functions/TubesAndConduits/SinglePhase/LaminarAndQuadraticTurbulent_MSL/Internal/Re_quadratic.html\">Pressure drop and flow of a pipe</a> (web page).</p>
</html>"));
end Re_quadratic;
