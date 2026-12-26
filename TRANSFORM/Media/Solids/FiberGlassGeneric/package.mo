within TRANSFORM.Media.Solids;
package FiberGlassGeneric "Fiber Glass: Generic"
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="FiberGlassGeneric",
    T_min=Modelica.Units.Conversions.from_degC(0),
    T_max=Modelica.Units.Conversions.from_degC(1500));

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + 960*(state.T - T_reference);
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 72.083;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    // max(state.T, 0): below 0 K this fit reaches zero at -28 K, where a solver searching for a start
    // can find a false steady state with no conduction (see SS316). No value at a real
    // temperature changes.
    lambda := 1.03001e-4*max(state.T, 0)+2.86571e-3;
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := 960;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Glass fiber insulation. <code>T</code> in K:</p>
<ul>
<li><code>d = 72.083</code> kg/m3</li>
<li><code>cp = 960</code> J/(kg.K) [NCEL1983, Table 3-14]</li>
<li><code>lambda = 1.03001e-4*T + 2.86571e-3</code> W/(m.K), which is 0.034 at 300 K and 0.065 at 600 K</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>The source of the density and the conductivity is not known.</li>
<li>Heat capacity: for organically bonded glass fiber of 80 kg/m3, 0.23 Btu/(lb.&deg;F). Other products differ: 837 J/(kg.K) for batts and loose fill of 16 kg/m3 and 1256 for a bonded product of 78 kg/m3 [NCEL1983, Table 3-4], 660 for glass wool of 200 kg/m3 [IAEA2008, Table 1.4]. It affects only how fast the insulation warms up, not the heat loss in steady state.</li>
<li><code>T_max</code> is 1500 &deg;C, above the limit of use of glass fiber.</li>
</ul>
<h4>References</h4>
<p>[NCEL1983] Croy, D. E. et al. <i>Handbook of Thermal Insulation Applications</i>. CR 83.005, Naval Civil Engineering Laboratory, 1983.</p>
<p>[IAEA2008] <i>Thermophysical Properties of Materials for Nuclear Engineering: A Tutorial and Collection of Data</i>. IAEA-THPH, 2008.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/FiberGlassGeneric.html\">Pure metals, graphite, ceramics, insulation and gap materials</a> (web page).</p>
</html>"));
end FiberGlassGeneric;
