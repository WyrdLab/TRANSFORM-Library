within TRANSFORM.Media.Solids;
package Hastelloy_N_Haynes "Hastelloy-N from Haynes International"

  // http://www.haynesintl.com/alloys/alloy-portfolio_/Corrosion-resistant-Alloys/hastelloy-n-alloy/physical-properties

  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="Alloy_N",
    T_min=Modelica.Units.Conversions.from_degC(0),
    T_max=Modelica.Units.Conversions.from_degC(1500));

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + 409.9*(state.T - T_reference) + 0.142/2*(state.T^2 - T_reference^2) +
      39.25*(sqrt((state.T - 845)^2 + 100) - sqrt((T_reference - 845)^2 + 100));
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 8860;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    lambda := 1.928571e-5*state.T^2 - 7.407214e-3*state.T + 1.235864e1;
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    // Straight line with a smooth step of 78.5 J/(kg.K) at 845 K (572 degC)
    cp := 409.9 + 0.142*state.T + 39.25*(state.T - 845)/sqrt((state.T - 845)^2 + 100);
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Hastelloy N (alloy N) with the properties given by the supplier. <code>T</code> in K:</p>
<ul>
<li><code>d = 8860</code> kg/m3 [Haynes]</li>
<li><code>cp = 409.9 + 0.142*T + 39.25*(T - 845)/sqrt((T - 845)^2 + 100)</code> J/(kg.K)</li>
<li><code>lambda = 1.928571e-5*T^2 - 7.407214e-3*T + 12.35864</code> W/(m.K)</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>Conductivity: within 3 % of the table of the supplier, 200 to 700 &deg;C [Haynes]. Above, it is extrapolated.</li>
<li>Heat capacity: within 2 % of the table of the supplier from 100 to 700 &deg;C [INL2011, Table 2-20], with its step near 570 &deg;C. Below and above, it is extrapolated.</li>
<li>Enthalpy: integral of the heat capacity, zero at <code>T_reference</code>, 25 &deg;C.</li>
<li>The alloy melts from 1300 to 1400 &deg;C, below <code>T_max</code>.</li>
</ul>
<h4>References</h4>
<p>[Haynes] Haynes International. <i>HASTELLOY N alloy</i>. Brochure H-2052.</p>
<p>[INL2011] Sabharwall, P. et al. <i>Feasibility Study of Secondary Heat Exchanger Concepts for the Advanced High Temperature Reactor</i>. INL/EXT-11-23076, Idaho National Laboratory, 2011. Reprints the table of the supplier.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/Hastelloy_N_Haynes.html\">Steels and nickel alloys</a> (web page).</p>
</html>"));
end Hastelloy_N_Haynes;
