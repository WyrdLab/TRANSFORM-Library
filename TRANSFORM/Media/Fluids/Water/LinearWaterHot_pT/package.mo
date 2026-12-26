within TRANSFORM.Media.Fluids.Water;
package LinearWaterHot_pT "Water | Ref. p=15.5 MPa, T=550 K | Linear compressibility"
// beta_const adjusted till density matched. kappa_const is that of water at the reference state
// assumed specific enthalpy at 273.15 is zero
  extends TRANSFORM.Media.Interfaces.Fluids.PartialLinearFluid(
    mediumName="Linear hot water",
    constantJacobian=false,
    reference_p=15.5e6,
    reference_T=550,
    reference_d=Utilities_WaterHot.d_T(reference_T),
    reference_h=Utilities_WaterHot.cp_T(reference_T)*(reference_T - 273.15),
    reference_s=0,
    beta_const=1.393044e-3,
    kappa_const=1.79e-9,
    cp_const=Utilities_WaterHot.cp_T(reference_T),
    MM_const=0.01802,
    T_default=550);

redeclare function extends dynamicViscosity "Dynamic viscosity"
algorithm
  eta :=Utilities_WaterHot.eta_T(state.T);
  annotation(Inline=true);
end dynamicViscosity;

redeclare function extends thermalConductivity
    "Thermal conductivity"
algorithm
  lambda :=Utilities_WaterHot.lambda_T(state.T);
  annotation(Inline=true);
end thermalConductivity;
  annotation (Documentation(info="<html>
<p>Hot liquid water near the state of a pressurized water reactor, 15.5 MPa and 550 K. A fast replacement for a full water medium.</p>
<p>The density is linear in temperature and pressure and the heat capacity is constant (<a href=\"modelica://TRANSFORM.Media.Interfaces.Fluids.PartialLinearFluid\">PartialLinearFluid</a>). Both are taken at 550 K and 15.5 MPa from the functions of <a href=\"modelica://TRANSFORM.Media.Fluids.Water.Utilities_WaterHot\">Utilities_WaterHot</a>. Viscosity and conductivity follow the temperature. The pages of those functions give the equations and the sources.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>Only for liquid water near 550 K. The functions are fitted from 300 to 600 K at 15.5 MPa.</li>
<li>Heat capacity: 5071 J/(kg.K). Water has 4334 at 450 K and 6525 at 600 K [IAPWS-IF97].</li>
<li>Density: a straight line through the value at 550 K, within 2.6 % of [IAPWS-IF97] from 350 to 570 K, 4 % too high at 580 K and 8 % at 600 K. <code>beta_const</code> is 1.39e-3 1/K for this whole range; water at 550 K has 2.21e-3. For natural circulation enter a <code>beta_const</code> that fits the working range, together with <code>kappa_const</code>.</li>
<li>Compressibility: 1.79e-9 1/Pa, that of water at 550 K and 15.5 MPa. Water has 0.52e-9 at 400 K and 5.2e-9 at 600 K.</li>
<li>Boiling is not detected.</li>
<li>Specific enthalpy: zero at 273.15 K.</li>
</ul>
<h4>References</h4>
<p>[IAPWS-IF97] <i>Revised Release on the IAPWS Industrial Formulation 1997 for the Thermodynamic Properties of Water and Steam</i>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/Water/LinearWaterHot_pT.html\">Hot water with a linear density</a> (web page).</p>
</html>"));
end LinearWaterHot_pT;
