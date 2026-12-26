within TRANSFORM.Media.Fluids.PbLi;
package ConstantPropertyLiquidPbLi "PbLi: Simple liquid lead-lithium eutectic, 15.7 % lithium in atoms (incompressible, constant data)"
  /*
Properties have been calculated at 470C (743K)
*/
  constant Modelica.Media.Interfaces.Types.Basic.FluidConstants[1]
    simplePbLiConstants(
    each chemicalFormula="PbLi",
    each structureFormula="PbLi",
    each casRegistryNumber="9999-99-9",
    each iupacName="pbli",
    each molarMass=0.17576);

  // The density is constant, so cv = cp: with another cv_const the internal energy, cv_const*(T - T0), does not match the enthalpy
  extends Modelica.Media.Interfaces.PartialSimpleMedium(
    mediumName="SimpleLiquidPbLi",
    cp_const=188,
    cv_const=cp_const,
    d_const=9637,
    eta_const=0.001231,
    lambda_const=16.4,
    a_const=1785,
    T_min=508,
    T_max=1000,
    T0=298.15,
    MM_const=0.17576,
    T_default=743,
    fluidConstants=simplePbLiConstants);

  annotation (Documentation(info="<html>
<p>Liquid eutectic of lead and lithium, 15.7 % lithium in atoms [Favuzza2024], with constant properties taken at 743 K. The molar mass is that of this alloy.</p>
<h4>Assumptions and limits</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Quantity</th><th>Range of the source</th><th>Source</th></tr>
<tr><td>Thermal conductivity <code>1.95 + 0.0195*T</code></td><td>508 to 625 K for Pb-17Li, extrapolated here to 743 K</td><td>[Zinkle1998]</td></tr>
</table>
<h4>References</h4>
<p>[Favuzza2024] Favuzza, P. <i>Chemistry and relevant thermophysical properties of Pb84.3Li15.7 liquid solutions: Updated view and identification of new and coherent values</i>. Results in Materials 23, 100622, 2024.</p>
<p>[Zinkle1998] Zinkle, S. J. <i>Summary of Physical Properties for Lithium, Pb-17Li, and (LiF)n-BeF2 Coolants</i>. APEX Study Meeting, 1998.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/PbLi/ConstantPropertyLiquidPbLi.html\">Liquid sodium, sodium-potassium and lead-lithium</a> (web page).</p>
</html>"));
end ConstantPropertyLiquidPbLi;
