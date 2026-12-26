within TRANSFORM.Media.Solids.CustomSolids;
package Lambda_0_33_d_1200_cp_500 "Custom: lambda = 0.33 | d = 1200 | cp = 500"
  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy(
    mediumName="GenericSolid",
    T_min=0,
    T_max=1e6);

  redeclare replaceable function extends specificEnthalpy
    "Specific enthalpy"
  algorithm
    h := h_reference + 500*(state.T - T_reference);
  end specificEnthalpy;

  redeclare replaceable function extends density
    "Density"
  algorithm
    d := 1200;
  end density;

  redeclare replaceable function extends thermalConductivity
    "Thermal conductivity"
  algorithm
    lambda := 0.33;
  end thermalConductivity;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity"
  algorithm
    cp := 500;
  end specificHeatCapacityCp;
  annotation (Documentation(info="<html>
<p>Solid with constant properties: conductivity 0.33 W/(m.K), density 1200 kg/m3, heat capacity 500 J/(kg.K). For tests and estimates; not data of a real material.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/CustomSolids/Lambda_0_33_d_1200_cp_500.html\">Solids with constant properties and materials of your own</a> (web page).</p>
</html>"));
end Lambda_0_33_d_1200_cp_500;
