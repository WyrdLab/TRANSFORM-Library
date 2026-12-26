within TRANSFORM.Media.Solids.CustomSolids;
package Lambda_230_d_2700_cp_1000 "Custom: lambda = 230 | d = 2700 | cp = 1000"
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="GenericSolid",
    T_min=0,
    T_max=1e6);

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + 1000*(state.T - T_reference);
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 2700;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    lambda := 230;
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := 1000;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Solid with constant properties: conductivity 230 W/(m.K), density 2700 kg/m3, heat capacity 1000 J/(kg.K). For tests and estimates; not data of a real material.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/CustomSolids/Lambda_230_d_2700_cp_1000.html\">Solids with constant properties and materials of your own</a> (web page).</p>
</html>"));
end Lambda_230_d_2700_cp_1000;
