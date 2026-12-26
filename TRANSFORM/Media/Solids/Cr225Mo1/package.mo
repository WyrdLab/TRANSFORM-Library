within TRANSFORM.Media.Solids;
package Cr225Mo1 "Chrome-Moly Steel: 2-1/4 Cr - 1 Mo steel"
  extends Interfaces.Solids.PartialSimpleAlloy_TableBased(
    mediumName="Cr225Mo1",
    T_min=Modelica.Units.Conversions.from_degC(0),
    T_max=Modelica.Units.Conversions.from_degC(1500),
    npolDensity=0,
    tableDensity=[298.15,7800],
    tableHeatCapacity=[293.15,458; 373.15,474; 473.15,507; 573.15,555; 673.15,617; 773.15,694;
        873.15,786; 973.15,893; 1073.15,1015; 1173.15,1152; 1273.15,1303; 1373.15,1469],
    tableConductivity=[294.26,36.17; 310.93,36.35; 338.71,36.69; 366.48,36.86;
        394.26,37.04; 422.04,37.21; 449.82,37.21; 477.59,37.21; 505.37,37.21;
        533.15,37.04; 560.93,36.86; 588.71,36.52; 616.48,36.17; 644.26,35.83;
        672.04,35.48; 699.82,34.96; 727.59,34.61; 755.37,34.1; 783.15,33.58;
        810.93,33.06; 838.71,32.54; 866.48,32.02; 894.26,31.67; 922.04,31.15;
        949.82,30.63; 977.59,29.77; 1005.37,28.38; 1033.15,27; 1060.93,26.65;
        1088.71,26.48]);

  redeclare replaceable function thermalConductivity
    "Thermal conductivity: the table's fit, held at its last data point (816 C) above it"
    extends Modelica.Icons.Function;
    input ThermodynamicState state "Thermodynamic state record";
    output ThermalConductivity lambda "Thermal conductivity";
  algorithm
    // The table ends at 1088.71 K (816 C); T_max is 1773.15 K. Above the data the quadratic
    // fit is extrapolation: 21.8 W/(m.K) at 1200 K, zero at 1627 K, -9.6 at T_max. It is held
    // at its 1088.71 K value instead. Below 0 K it is held at its 0 K value (see Solids.SS316).
    lambda := TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp.evaluate(poly_lambda,
      min(max(state.T, 0), tableConductivity[end, 1]));
    annotation (Inline=true);
  end thermalConductivity;

annotation (Documentation(info="<html>
<p>Steel with 2.25 % chromium and 1 % molybdenum. <code>T</code> in K:</p>
<ul>
<li><code>d = 7800</code> kg/m3 [IAEA2008, Table 6.10]</li>
<li><code>cp = 482.2 - 0.298*T + 7.41e-4*T^2</code> J/(kg.K), a fit to a table for steels with 2 % chromium [IAEA2008, Table 6.13]</li>
<li><code>lambda = 32.058 + 0.022743*T - 2.6083e-5*T^2</code> W/(m.K), a fit to a table [Betts]. Above 1088.71 K it stays at 25.90</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>Conductivity: within 3 % of the table from 21 to 816 &deg;C.</li>
<li>Density: the value for a steel with 1 % chromium; other low-alloy steels have 7810 to 7830 kg/m3.</li>
<li>Heat capacity: from 20 to 1100 &deg;C, extrapolated up to <code>T_max</code>, 1500 &deg;C. The peak near 750 &deg;C, where the structure of the steel changes, is not included.</li>
<li>Enthalpy: integral of the heat capacity, zero at <code>T_reference</code>, 25 &deg;C.</li>
</ul>
<h4>References</h4>
<p>[Betts] Betts, W. S. <i>Metals Design Handbook</i>. DOE/HTGR-88106, General Atomics. https://www.osti.gov/biblio/455553</p>
<p>[IAEA2008] <i>Thermophysical Properties of Materials for Nuclear Engineering: A Tutorial and Collection of Data</i>. IAEA-THPH, 2008.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/Cr225Mo1.html\">Steels and nickel alloys</a> (web page).</p>
</html>"));
end Cr225Mo1;
