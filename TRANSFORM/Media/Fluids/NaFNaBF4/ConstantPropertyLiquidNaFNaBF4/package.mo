within TRANSFORM.Media.Fluids.NaFNaBF4;
package ConstantPropertyLiquidNaFNaBF4 "NaFNaBF4i: Molten fluoroborate salt (incompressible, constant data)"
  /*
  Properties have been calculated at 540C (813K)
*/
  constant Modelica.Media.Interfaces.Types.Basic.FluidConstants[1]
    simpleNaFNaBF4Constants(
    each chemicalFormula="NaFNaBF4",
    each structureFormula="NaFNaBF4",
    each casRegistryNumber="9999-99-9",
    each iupacName="nafnabf4",
    each molarMass=0.104363);

  // The density is constant, so cv = cp: with another cv_const the internal energy, cv_const*(T - T0), does not match the enthalpy
  extends Modelica.Media.Interfaces.PartialSimpleMedium(
    mediumName="SimpleLiquidNaFNaBF4",
    cp_const=1507,
    cv_const=cp_const,
    d_const=1871,
    eta_const=0.00138,
    lambda_const=0.4,
    a_const=1372,
    T_min=658,
    T_max=1600,
    T0=298.15,
    MM_const=0.104363,
    T_default=813,
    fluidConstants=simpleNaFNaBF4Constants);

  annotation (Documentation(info="<html>
<p>Sodium fluoroborate salt NaF-NaBF4 (8-92 mol %) with constant properties, taken at 813 K.</p>
<h4>Assumptions and limits</h4>
<table border=\"1\" cellspacing=\"0\" cellpadding=\"2\">
<tr><th>Quantity</th><th>Taken at</th><th>Source</th></tr>
<tr><td>Viscosity <code>8.77e-5*exp(2240/T)</code></td><td>813 K</td><td>[Williams2006]</td></tr>
<tr><td>Thermal conductivity</td><td>measured at 894 K</td><td>[Williams2006]</td></tr>
</table>
<h4>References</h4>
<p>[Williams2006] Williams, D. F. <i>Assessment of Candidate Molten Salt Coolants for the NGNP/NHI Heat-Transfer Loop</i>. ORNL/TM-2006/69, 2006.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/NaFNaBF4/ConstantPropertyLiquidNaFNaBF4.html\">Molten fluoride salts (FLiBe, FLiNaK and others)</a> (web page).</p>
</html>"));
end ConstantPropertyLiquidNaFNaBF4;
