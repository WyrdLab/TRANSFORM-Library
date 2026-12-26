within TRANSFORM.Media.Fluids.FLiBe;
package ConstantPropertyLiquidFLiBe "FLiBe: Simple LiF-BeF2 medium (incompressible, constant data)"
  /*
Properties have been calculated based on a weighted average basis between T_min and T_max
*/
  constant Modelica.Media.Interfaces.Types.Basic.FluidConstants[1]
    simpleFLiBeConstants(
    each chemicalFormula="LiFBeF2",
    each structureFormula="LiFBeF2",
    each casRegistryNumber="9999-99-9",
    each iupacName="flibe",
    each molarMass=0.033);

  // The density is constant, so cv = cp: with another cv_const the internal energy, cv_const*(T - T0), does not match the enthalpy
  extends Modelica.Media.Interfaces.PartialSimpleMedium(
    mediumName="SimpleLiquidFLiBe",
    cp_const=2380,
    cv_const=cp_const,
    d_const=1948,
    eta_const=0.006,
    lambda_const=1.1059,
    a_const=3300,
    T_min=850,
    T_max=1050,
    T0=298.15,
    MM_const=0.033,
    T_default=950,
    fluidConstants=simpleFLiBeConstants);

  annotation (Documentation(info="<html>
<p>Liquid mixture of LiF and BeF2 with constant properties. The molar mass is that of a mixture of two moles of LiF and one mole of BeF2, per mole of the mixture.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>Density 1948 kg/m3, heat capacity 2380 J/(kg.K), viscosity 0.006 Pa.s and conductivity 1.11 W/(m.K). Density, viscosity and conductivity fit a temperature of about 950 K.</li>
<li>Below 850 K and above 1050 K the run stops with a message.</li>
<li>The density does not change with temperature, so there is no natural circulation. <a href=\"modelica://TRANSFORM.Media.Fluids.FLiBe.LinearFLiBe_pT\">LinearFLiBe_pT</a> has it.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/FLiBe/ConstantPropertyLiquidFLiBe.html\">Molten fluoride salts (FLiBe, FLiNaK and others)</a> (web page).</p>
</html>"));
end ConstantPropertyLiquidFLiBe;
