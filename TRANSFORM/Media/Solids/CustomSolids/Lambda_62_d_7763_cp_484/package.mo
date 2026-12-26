within TRANSFORM.Media.Solids.CustomSolids;
package Lambda_62_d_7763_cp_484 "Custom: lambda = 62 | d = 7763 | cp = 484"
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="GenericSolid",
    T_min=0,
    T_max=1e6);

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + 484*(state.T - T_reference);
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 7763;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    lambda := 62;
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := 484;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Solid with constant properties: conductivity 62 W/(m.K), density 7763 kg/m3, heat capacity 484 J/(kg.K). For tests and estimates; not data of a real material.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/CustomSolids/Lambda_62_d_7763_cp_484.html\">Solids with constant properties and materials of your own</a> (web page).</p>
</html>"));
end Lambda_62_d_7763_cp_484;
