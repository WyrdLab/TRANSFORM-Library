within TRANSFORM.Media.Solids;
package Inconel625 "IN625: Inconel 625"

  extends Interfaces.Solids.PartialSimpleAlloy_TableBased(
    mediumName="IN625",
    T_min=Modelica.Units.Conversions.from_degC(0),
    T_max=Modelica.Units.Conversions.from_degC(1500),
    tableDensity=[298.15,8440; 373.15,8440; 473.15,8440; 573.15,8440; 673.15,
        8440; 773.15,8440; 873.15,8440; 973.15,8440; 1073.15,8440; 1173.15,
        8440; 1273.15,8440; 1373.15,8440],
    tableHeatCapacity=[294.15,402; 366.15,427; 477.15,456; 589.15,481; 700.15,
        511; 811.15,536; 922.15,565; 1033.15,590; 1144.15,620; 1255.15,645;
        1366.15,670; 1500.15,670],
    tableConductivity=[294.15,9.8; 366.15,10.8; 477.15,12.5; 589.15,14.1;
        700.15,15.7; 811.15,17.5; 922.15,19.0; 1033.15,20.8; 1144.15,22.8;
        1255.15,25.2; 1366.15,25.2; 1500.15,25.2]);

annotation (Documentation(info="<html>
<p>Inconel 625, a nickel alloy. The density is constant; heat capacity and conductivity are polynomials of degree 2 through a table of the supplier [SpecialMetals]. <code>T</code> in K:</p>
<ul>
<li><code>d = 8440</code> kg/m3</li>
<li><code>cp = 310.00 + 0.32783*T - 5.2996e-5*T^2</code> J/(kg.K)</li>
<li><code>lambda = 3.7796 + 0.020006*T - 3.3137e-6*T^2</code> W/(m.K)</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>Heat capacity: within 2 % of the table from 21 to 1093 &deg;C.</li>
<li>Conductivity: within 3 % of the table from 93 to 871 &deg;C, 4 % low at 21 &deg;C and 6 % low at 982 &deg;C.</li>
<li>Up to 1500 &deg;C, <code>T_max</code>, both are extrapolated. Melting is not included.</li>
<li>Enthalpy: integral of the heat capacity, zero at <code>T_reference</code>, 25 &deg;C.</li>
</ul>
<h4>References</h4>
<p>[SpecialMetals] Special Metals. <i>INCONEL alloy 625</i>. Product bulletin.</p>
</html>"));
end Inconel625;
