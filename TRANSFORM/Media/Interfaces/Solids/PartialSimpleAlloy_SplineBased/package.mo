within TRANSFORM.Media.Interfaces.Solids;
partial package PartialSimpleAlloy_SplineBased "Material properties based on tables"

  extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy;

  constant Real[:,2] tableDensity "Table for d(T)";
  constant Real[:,2] tableHeatCapacity "Table for cp(T)";
  constant Real[:,2] tableConductivity "Table for lambda(T)";

  final constant Real[:] x_d=tableDensity[:, 1] "Support points";
  final constant Real[size(x_d, 1)] y_d=tableDensity[:, 2] "Support points";
  // Get the derivative values at the support points
  final constant Real[size(x_d, 1)] d_d=TRANSFORM.Math.splineDerivatives(
      x=x_d,
      y=y_d,
      ensureMonotonicity=false);

  final constant Real[:] x_cp=tableHeatCapacity[:, 1] "Support points";
  final constant Real[size(x_cp, 1)] y_cp=tableHeatCapacity[:, 2]
    "Support points";
  // Get the derivative values at the support points
  final constant Real[size(x_cp, 1)] d_cp=TRANSFORM.Math.splineDerivatives(
      x=x_cp,
      y=y_cp,
      ensureMonotonicity=false);

  final constant Real[:] x_lambda=tableConductivity[:, 1] "Support points";
  final constant Real[size(x_lambda, 1)] y_lambda=tableConductivity[:, 2]
    "Support points";
  // Get the derivative values at the support points
  final constant Real[size(x_lambda, 1)] d_lambda=
      TRANSFORM.Math.splineDerivatives(
      x=x_lambda,
      y=y_lambda,
      ensureMonotonicity=false);

  redeclare replaceable function extends density
    "Return density as a function of the thermodynamic state record"
  algorithm
    // The choice stands in the call: with a protected variable for it Dymola 2026x returned d = 0 without a
    // warning for a constant state (test: TRANSFORMTest.Media.Solids.SplineAlloys_Enthalpy in TRANSFORM-UnitTests).
    d := TRANSFORM.Math.cspline(
        if use_constantDensity then T_density else state.T,
        x_d,
        y_d,
        d_d);
    annotation (Inline=true, smoothOrder=1);
  end density;

  redeclare replaceable function extends specificEnthalpy
    "Return specific enthalpy as a function of the thermodynamic state record"
  algorithm
    // Written with functions that take the whole tables, never slices such as y_cp[1:i]: for a fixed T
    // Dymola 2026x returned h = 0 without a warning for the slices, and OpenModelica 1.27.1 generated C
    // that did not compile (test: TRANSFORMTest.Media.Solids.AlloyEnthalpy_FixedT in TRANSFORM-UnitTests).
    h := h_reference + TRANSFORM.Math.csplineIntegral(
        state.T,
        x_cp,
        y_cp,
        d_cp) - TRANSFORM.Math.csplineIntegral(
        T_reference,
        x_cp,
        y_cp,
        d_cp);
    // One order more than the curves of density, heat capacity and conductivity: it is the integral of cp
    annotation (Inline=true, smoothOrder=2);
  end specificEnthalpy;

  redeclare replaceable function extends specificHeatCapacityCp
    "Specific heat capacity at constant volume (or pressure) of medium"
  algorithm
    cp := TRANSFORM.Math.cspline(
        state.T,
        x_cp,
        y_cp,
        d_cp);
    annotation (Inline=true, smoothOrder=1);
  end specificHeatCapacityCp;

  redeclare replaceable function extends thermalConductivity
    "Return thermal conductivity as a function of the thermodynamic state record"
  algorithm
    // max(state.T, 0): below 0 K this fit is extrapolated (Molybdenum and Tungsten tables start at 0 W/(m.K) at 0 K and go negative), where a solver searching for a start
    // can find a false steady state with no conduction (see Solids.SS316). No value at a real
    // temperature changes.
    lambda := TRANSFORM.Math.cspline(
        max(state.T, 0),
        x_lambda,
        y_lambda,
        d_lambda);
    annotation (Inline=true, smoothOrder=1);
  end thermalConductivity;
  annotation (Documentation(info="<html>
<p>Base of a solid material from tables, with a smooth curve through every row. To make a material, extend it and give <code>mediumName</code>, <code>T_min</code>, <code>T_max</code> and three tables with one row for each temperature in K, at least two, with increasing temperatures:</p>
<ul>
<li><code>tableDensity = [T, d]</code></li>
<li><code>tableHeatCapacity = [T, cp]</code></li>
<li><code>tableConductivity = [T, lambda]</code></li>
</ul>
<p>The curves are cubic splines (<a href=\"modelica://TRANSFORM.Math.cspline\">cspline</a>). The enthalpy is the integral of the curve of the heat capacity from <code>T_reference</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>Outside the rows the curves go on as straight lines, down to 0 K for the conductivity.</li>
<li>Rows with scatter give a curve with waves; <a href=\"modelica://TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy_TableBased\">PartialSimpleAlloy_TableBased</a> smooths them with a polynomial.</li>
</ul>
</html>"));
end PartialSimpleAlloy_SplineBased;
