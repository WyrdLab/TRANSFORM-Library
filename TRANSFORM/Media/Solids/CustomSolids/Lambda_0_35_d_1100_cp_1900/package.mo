within TRANSFORM.Media.Solids.CustomSolids;
package Lambda_0_35_d_1100_cp_1900 "Custom: lambda = 0.35 | d = 1100 | cp = 1900"
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="GenericSolid",
    T_min=0,
    T_max=1e6);

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + 1900*(state.T - T_reference);
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 1100;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    lambda := 0.35;
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := 1900;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Solid with constant properties: conductivity 0.35 W/(m.K), density 1100 kg/m3, heat capacity 1900 J/(kg.K). For tests and estimates; not data of a real material.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/CustomSolids/Lambda_0_35_d_1100_cp_1900.html\">Solids with constant properties and materials of your own</a> (web page).</p>
</html>"));
end Lambda_0_35_d_1100_cp_1900;
