within TRANSFORM.Media.Solids;
package Rhenium "Pure natural Rhenium"
//cp from http://www.dtic.mil/docs/citations/AD0806940 via lambda ref below
//lambda from Ho, Powell and Liley, J. Phys. Chem. Ref. Data 1 (1972) 279
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="Rhenium",
    T_min=Modelica.Units.Conversions.from_degC(0),
    T_max=3453,
    MM_const=0.186207);
    constant Real A = 3.023e-2;
    constant Real B = 5.81e-6;

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + (A*(state.T - T_reference) + B/2*(state.T^2 - T_reference^2))*4186.8;
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 20800;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    // max(state.T, 0): the value at 0 K is held below it, away from the pole at -150 K (see SS316).
    lambda := 31.424 + 6.266e-3*max(state.T, 0) + 1.2609e-6*max(state.T, 0)^2 + 6542/(max(state.T, 0) + 150);
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := (A + B*state.T)*4186.8;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Rhenium, a metal for high temperature. <code>T</code> in K:</p>
<ul>
<li><code>d = 20800</code> kg/m3</li>
<li><code>cp = 4186.8*(0.03023 + 5.81e-6*T)</code> J/(kg.K)</li>
<li><code>lambda = 31.424 + 6.266e-3*T + 1.2609e-6*T^2 + 6542/(T + 150)</code> W/(m.K)</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>Heat capacity: 3 % below the 138 J/(kg.K) of [IAEA2008] at 20 &deg;C; density 1 % below its 21020 kg/m3.</li>
<li>Conductivity: within 1 % of the recommended values of [Ho1972] from 273 to 2600 K, with a minimum near 750 K. Above 2600 K it is extrapolated.</li>
<li>Enthalpy: integral of the heat capacity, zero at <code>T_reference</code>, 25 &deg;C.</li>
</ul>
<h4>References</h4>
<p>[IAEA2008] <i>Thermophysical Properties of Materials for Nuclear Engineering: A Tutorial and Collection of Data</i>. IAEA-THPH, 2008.</p>
<p>[Ho1972] Ho, C. Y., Powell, R. W. and Liley, P. E. <i>Thermal Conductivity of the Elements</i>. J. Phys. Chem. Ref. Data 1, 279, 1972.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/Rhenium.html\">Pure metals, graphite, ceramics, insulation and gap materials</a> (web page).</p>
</html>"));
end Rhenium;
