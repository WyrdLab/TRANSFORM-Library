within TRANSFORM.Media.Interfaces.Solids;
partial package PartialSimpleAlloy_TableBased "Material properties based on tables"
  import Poly =
  TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp;

  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy;
  constant Integer npol=2 "Degree of polynomial used for fitting";
  constant Integer npolDensity=npol
    "Degree of polynomial used for fitting d(T)";
  constant Integer npolHeatCapacity=npol
    "Degree of polynomial used for fitting cp(T)";
  constant Integer npolConductivity=npol
    "Degree of polynomial used for fitting lambda(T)";
  constant Real[:,2] tableDensity "Table for d(T)";
  constant Real[:,2] tableHeatCapacity "Table for cp(T)";
  constant Real[:,2] tableConductivity "Table for lambda(T)";
  final constant Real poly_d[:]=if size(tableDensity, 1) > 0 then
      Poly.fitting(
      tableDensity[:, 1],
      tableDensity[:, 2],
      npolDensity) else zeros(npolDensity + 1);
  final constant Real poly_cp[:]=if size(tableHeatCapacity, 1) > 0 then
      Poly.fitting(
      tableHeatCapacity[:, 1],
      tableHeatCapacity[:, 2],
      npolHeatCapacity) else zeros(npolHeatCapacity + 1);
  final constant Real poly_lambda[:]=if size(tableConductivity, 1) > 0 then
      Poly.fitting(
      tableConductivity[:, 1],
      tableConductivity[:, 2],
      npolConductivity) else zeros(npolConductivity + 1);

  redeclare replaceable function extends density
    "Return density as a function of the thermodynamic state record"
  protected
    Temperature T = if use_constantDensity then T_density else state.T;
  algorithm
    d := Poly.evaluate(poly_d, T);
    annotation (Inline=true, smoothOrder=2);
  end density;

  redeclare replaceable function extends specificEnthalpy
    "Return specific enthalpy as a function of the thermodynamic state record"
  algorithm
    h := h_reference + Poly.integralValue(
      poly_cp,
      state.T,
      T_reference);
    annotation (Inline=true, smoothOrder=2);
  end specificEnthalpy;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity at constant volume (or pressure) of medium"
  algorithm
    cp := Poly.evaluate(poly_cp, state.T);
    annotation (Inline=true, smoothOrder=2);
  end specificHeatCapacityCp;

  redeclare replaceable function extends thermalConductivity
    "Return thermal conductivity as a function of the thermodynamic state record"
  algorithm
    // max(state.T, 0): below 0 K this fit can reach zero (Inconel690 at -312 K, Inconel625 at
    // -666 K), where a solver searching for a start can find a false steady state with no
    // conduction (see Solids.SS316). No value at a real temperature changes.
    lambda := Poly.evaluate(poly_lambda, max(state.T, 0));
    annotation (Inline=true, smoothOrder=2);
  end thermalConductivity;
  annotation (Documentation(info="<html>
<p>Base of a solid material from tables, each fitted by a polynomial in temperature. To make a material, extend it and give <code>mediumName</code>, <code>T_min</code>, <code>T_max</code> and three tables with one row for each temperature in K:</p>
<ul>
<li><code>tableDensity = [T, d]</code></li>
<li><code>tableHeatCapacity = [T, cp]</code></li>
<li><code>tableConductivity = [T, lambda]</code></li>
</ul>
<p>The polynomials have degree <code>npol</code>, 2 by default; <code>npolDensity</code>, <code>npolHeatCapacity</code> and <code>npolConductivity</code> set them one by one. A table needs more rows than the degree: for a constant, one row and degree 0. The enthalpy is the integral of the polynomial of the heat capacity from <code>T_reference</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>A polynomial does not pass through the rows: compare it with the table. For a curve through every row use <a href=\"modelica://TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy_SplineBased\">PartialSimpleAlloy_SplineBased</a>.</li>
<li>Outside the rows the polynomials are extrapolated, down to 0 K for the conductivity.</li>
</ul>
</html>"));
end PartialSimpleAlloy_TableBased;
