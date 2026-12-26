within TRANSFORM.Media.Solids;
package Inconel690 "IN690: Inconel 690"
  extends Interfaces.Solids.PartialSimpleAlloy_TableBased(
    mediumName="IN690",
    T_min=Modelica.Units.Conversions.from_degC(0),
    T_max=Modelica.Units.Conversions.from_degC(1500),
    tableDensity=[298.15,8190; 373.15,8190; 473.15,8190; 573.15,8190; 673.15,
        8190; 773.15,8190; 873.15,8190; 973.15,8190; 1073.15,8190; 1173.15,
        8190; 1273.15,8190; 1373.15,8190],
    tableHeatCapacity=[298.15,450; 373.15,471; 473.15,497; 573.15,525; 673.15,
        551; 773.15,578; 873.15,604; 973.15,631; 1073.15,658; 1173.15,684;
        1273.15,711; 1373.15,738],
    tableConductivity=[298.15,13.5; 373.15,13.5; 473.15,15.4; 573.15,17.3;
        673.15,19.1; 773.15,21; 873.15,22.9; 973.15,24.8; 1073.15,26.6; 1173.15,
        28.5; 1273.15,30.1; 1373.15,30.1]);

  annotation (Documentation(info="<html>
<p>Inconel 690, a nickel alloy. The density is constant; heat capacity and conductivity are polynomials of degree 2 through a table of the supplier [SpecialMetals]. <code>T</code> in K:</p>
<ul>
<li><code>d = 8190</code> kg/m3</li>
<li><code>cp = 370.25 + 0.26940*T - 1.3411e-6*T^2</code> J/(kg.K)</li>
<li><code>lambda = 6.8153 + 0.019669*T - 1.4376e-6*T^2</code> W/(m.K)</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>Heat capacity: within 0.2 % of the table from 25 to 1100 &deg;C.</li>
<li>Conductivity: within 4 % of the table from 100 to 1000 &deg;C.</li>
<li>Up to 1500 &deg;C, <code>T_max</code>, both are extrapolated. Melting is not included.</li>
<li>Enthalpy: integral of the heat capacity, zero at <code>T_reference</code>, 25 &deg;C.</li>
</ul>
<h4>References</h4>
<p>[SpecialMetals] Special Metals. <i>INCONEL alloy 690</i>. Product bulletin.</p>
</html>"));
end Inconel690;
