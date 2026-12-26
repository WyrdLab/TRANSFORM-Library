within TRANSFORM.Media.Solids;
package ZircHydride "ZrH1.89"
  //ZrHx is complicated. Use with caution
//cp from LA-UR-24-23049 (2024), Fig. 7, epsilon phase
//lambda = diffusivity*d*cp, diffusivity from INL/RPT-22-68555 Rev. 2, Eq. 9
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="ZrH1.89",
    T_min=10,
    T_max=1200,
    MM_const=0.093129);
    constant Real X = 1.89;
    constant Real A = -0.48 "Molar heat capacity A + B*T + C*T^2 [J/(mol.K)]";
    constant Real B = 0.1166;
    constant Real C = -4.54e-5;

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + (A*(state.T - T_reference) + B/2*(state.T^2 - T_reference^2) + C/3*(state.T^3 - T_reference^3))/MM_const;
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
    //Uses function for X>1.6
    //For X<1.6, use d:=1/(0.1541+0.0145*X)
  algorithm
    d := 1/(0.1706 + 0.0042*X)*1000;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    // max(state.T, 0): the value at 0 K is held below it (see SS316).
    lambda := 1000/(31.147 - 7.678e-3*max(state.T, 0) + 2.1452e-5*max(state.T, 0)^2);
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := (A + B*state.T + C*state.T^2)/MM_const;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Zirconium hydride with 1.89 hydrogen atoms per zirconium atom, a solid moderator. <code>T</code> in K:</p>
<ul>
<li><code>d = 5601</code> kg/m3</li>
<li><code>cp = (-0.48 + 0.1166*T - 4.54e-5*T^2)/0.093129</code> J/(kg.K) [LANL2024, Fig. 7]</li>
<li><code>lambda = 1000/(31.147 - 7.678e-3*T + 2.1452e-5*T^2)</code> W/(m.K)</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>Heat capacity: measured from 300 to 873 K on hydrided Zircaloy-4 with 1.7 to 1.8 hydrogen atoms per metal atom. The formula of [INL2024, Eq. 14] for this hydrogen content is up to 7 % higher in this range.</li>
<li>Conductivity: diffusivity of [INL2024, Eq. 9] times density and heat capacity: 32 W/(m.K) at 300 K, 29 at 600 K. Above 600 to 700 K the hydride loses hydrogen in such a measurement [LANL2025], so the values there are extrapolated.</li>
<li>Published conductivities differ widely. ZrH1.85 has 32 to 36 W/(m.K) under normal conditions [IAEA2008], and ZrH1.9 has 45 at 300 K and 35 at 600 K [LANL2025]. Hydrided Zircaloy-4 has only 19 to 23 from 320 to 770 K, mostly rising with temperature [LANL2024, Fig. 8].</li>
<li>Below 300 K both are extrapolated.</li>
<li>Enthalpy: integral of the heat capacity, zero at <code>T_reference</code>, 25 &deg;C.</li>
<li>[IAEA2008] gives 650 &deg;C as the melting point of the hydride; <code>T_max</code> is 1200 K.</li>
</ul>
<h4>References</h4>
<p>[IAEA2008] <i>Thermophysical Properties of Materials for Nuclear Engineering: A Tutorial and Collection of Data</i>. IAEA-THPH, 2008.</p>
<p>[LANL2024] Smith, T. et al. <i>Structure and Thermophysical Properties of Delta and Epsilon Zry4Hx</i>. LA-UR-24-23049, Los Alamos National Laboratory, 2024.</p>
<p>[INL2024] <i>MARVEL Reactor Fuel Performance Report</i>. INL/RPT-22-68555 Rev. 2, Idaho National Laboratory, 2024. Heat capacity after Yamanaka (2001), diffusivity after Tsuchiya (2001).</p>
<p>[LANL2025] <i>Advanced Moderator Material Handbook (FY25)</i>. LA-UR-25-30471, Los Alamos National Laboratory, 2025.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/ZircHydride.html\">Nuclear fuels, cladding and zirconium hydride</a> (web page).</p>
</html>"));
end ZircHydride;
