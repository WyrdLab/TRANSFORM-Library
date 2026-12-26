within TRANSFORM.Media.Solids.CustomSolids;
package Lambda_fT_d_7763_cp_fT "Custom: lambda = f(T) | d = 7763 | cp = f(T)"
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="GenericSolid",
    T_min=0,
    T_max=1e6);

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + 0.3986*(state.T^2 - T_reference^2)/2 + 341.74*(state.T - T_reference);
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 7763;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    // Source of the line unknown. It falls like that of plain carbon steel, whose conductivity is
    // constant above 800 degC (EN 1993-1-2, 3.4.1.3); without the limit it is negative above 1638 K.
    lambda := -0.0469*min(state.T, 1073.15) + 76.813;
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := 0.3986*state.T + 341.74;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Solid with constant density and with conductivity and heat capacity that change linearly with temperature, the conductivity up to 1073.15 K. <code>T</code> in K:</p>
<ul>
<li><code>d = 7763</code> kg/m3</li>
<li><code>cp = 341.74 + 0.3986*T</code> J/(kg.K)</li>
<li><code>lambda = 76.813 - 0.0469*min(T, 1073.15)</code> W/(m.K)</li>
</ul>
<h4>Assumptions and limits</h4>
<p>The material, the source of the three lines and their range are not known. The conductivity resembles that of plain carbon steel, which falls linearly up to 800 &deg;C and is constant at 27.3 W/(m.K) from there to 1200 &deg;C [EN1993]. The line is held from 800 &deg;C on in the same way, at 26.5 W/(m.K).</p>
<h4>References</h4>
<p>[EN1993] EN 1993-1-2:2005, <i>Eurocode 3: Design of steel structures, Part 1-2: General rules, Structural fire design</i>, clause 3.4.1.3.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/CustomSolids/Lambda_fT_d_7763_cp_fT.html\">Solids with constant properties and materials of your own</a> (web page).</p>
</html>"));
end Lambda_fT_d_7763_cp_fT;
