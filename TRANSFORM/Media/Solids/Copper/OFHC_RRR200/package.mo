within TRANSFORM.Media.Solids.Copper;
package OFHC_RRR200 "Oxygen-free, high conductivity copper (OFHC) of Residual Resistivity Ratio = 200"
  import Poly =
  TRANSFORM.Media.Interfaces.Solids.Polynomials_Temp;

   extends TRANSFORM.Media.Interfaces.Solids.PartialSimpleAlloy_TableBased(
     mediumName="OFHC_RRR200",
     T_min=0,
     T_max=750,
     npolDensity=0,
     npolHeatCapacity=0,
     tableDensity=[298.15,8917],
     tableHeatCapacity=[298.15,386.9],
     tableConductivity=[50,1100; 55,911; 60,783; 70,625; 80,543; 90,498; 100,
         471; 125,434; 150,424; 200,411; 250,404; 300,399; 400,393; 500,386; 600,
         379; 700,373; 800,366]);

  // Conductivity: a cubic spline through tableConductivity, held at the end points outside it.
  // The inherited degree-2 polynomial fit could not follow the steep rise below 100 K: it was
  // off by up to 318 W/(m.K) inside the table (296 instead of 399 at 300 K, 617 instead of 471
  // at 100 K).
  final constant Real x_lambda[:]=tableConductivity[:, 1] "Spline support points";
  final constant Real y_lambda[size(x_lambda, 1)]=tableConductivity[:, 2]
    "Spline support values";
  final constant Real d_lambda[size(x_lambda, 1)]=TRANSFORM.Math.splineDerivatives(
      x=x_lambda,
      y=y_lambda,
      ensureMonotonicity=false) "Spline derivatives at the support points";

  // Heat capacity: two Einstein terms and a linear term. No polynomial follows the fall below
  // 200 K and stays positive. tableHeatCapacity only holds the value at 298.15 K.
  constant Real a_cp[2]={324.7,65.91} "Heat capacity of the Einstein terms [J/(kg.K)]";
  constant Real theta_cp[2]={257.4,118.4} "Temperatures of the Einstein terms [K]";
  constant Real b_cp=0.05575 "Slope of the linear term [J/(kg.K2)]";

  final constant Real tableResistivity[:,2]=[50,0.057; 55,0.076; 60,0.098; 70,0.15; 80,0.22; 90,
         0.29; 100,0.36; 125,0.54; 150,0.72; 200,1.06; 250,1.39; 300,1.73; 400,2.49;
         500,3.19]*[1,0;0,1e-8]
    "Electrical resistivity table [K, Ohm.m]";
  final constant Real x_rho[:]=tableResistivity[:, 1] "Spline support points";
  final constant Real y_rho[size(x_rho, 1)]=tableResistivity[:, 2] "Spline support values";
  final constant Real d_rho[size(x_rho, 1)]=TRANSFORM.Math.splineDerivatives(
      x=x_rho,
      y=y_rho,
      ensureMonotonicity=true) "Spline derivatives at the support points (data is monotone)";

  redeclare replaceable function thermalConductivity
    "Thermal conductivity: cubic spline through the table, held at its end points outside it"
    extends Modelica.Icons.Function;
    input ThermodynamicState state "Thermodynamic state record";
    output ThermalConductivity lambda "Thermal conductivity";
  algorithm
    lambda := TRANSFORM.Math.cspline(
        min(max(state.T, x_lambda[1]), x_lambda[end]),
        x_lambda,
        y_lambda,
        d_lambda);
    annotation (Inline=true);
  end thermalConductivity;

  redeclare replaceable function specificHeatCapacityCp
    "Specific heat capacity: two Einstein terms and a linear term"
    extends Modelica.Icons.Function;
    input ThermodynamicState state "Thermodynamic state record";
    output SpecificHeatCapacity cp "Specific heat capacity";
  algorithm
    // max(state.T, 1): held below 1 K, away from the division by zero
    cp := sum(a_cp[i]*(theta_cp[i]/max(state.T, 1))^2*exp(theta_cp[i]/max(state.T, 1))/(exp(
      theta_cp[i]/max(state.T, 1)) - 1)^2 for i in 1:2) + b_cp*max(state.T, 1);
    annotation (Inline=true, smoothOrder=2);
  end specificHeatCapacityCp;

  redeclare replaceable function specificEnthalpy
    "Specific enthalpy: integral of the heat capacity from T_reference"
    extends Modelica.Icons.Function;
    input ThermodynamicState state "Thermodynamic state record";
    output SpecificEnthalpy h "Specific enthalpy";
  algorithm
    // Below 1 K the straight line that belongs to the held heat capacity
    h := h_reference + sum(a_cp[i]*theta_cp[i]*(1/(exp(theta_cp[i]/max(state.T, 1)) - 1) - 1/(
      exp(theta_cp[i]/T_reference) - 1)) for i in 1:2) + b_cp/2*(max(state.T, 1)^2 - T_reference^2) + b_cp*min(state.T - 1, 0);
    annotation (Inline=true, smoothOrder=2);
  end specificEnthalpy;

    redeclare replaceable function extends linearExpansionCoefficient
      "Linear expansion coefficient"
    algorithm
      alpha := 17.7e-6;
    end linearExpansionCoefficient;

    redeclare replaceable function extends electricalResistivity
      "Electrical resistivity: cubic spline through the table, held at its end points outside it"
    algorithm
      // The former degree-2 polynomial fit of this table was 41 % low at 50 K (0.033e-8 instead
      // of 0.057e-8 Ohm.m) and negative below 45 K.
      rho_e := TRANSFORM.Math.cspline(
          min(max(state.T, x_rho[1]), x_rho[end]),
          x_rho,
          y_rho,
          d_rho);
      annotation (Inline=true);
    end electricalResistivity;
  annotation (Documentation(info="<html>
<p>Oxygen-free copper of high conductivity with a residual resistivity ratio of 200, for conduction at low temperature.</p>
<ul>
<li><code>d = 8917</code> kg/m3, constant</li>
<li><code>cp = 324.7*E(257.4/T) + 65.91*E(118.4/T) + 0.05575*T</code> J/(kg.K), with <code>E(y) = y^2*exp(y)/(exp(y) - 1)^2</code> and <code>T</code> in K</li>
<li>Conductivity: spline through a table from 50 to 800 K, held at the last value outside it.</li>
<li>Electrical resistivity: spline through a table from 50 to 500 K, held at the last value outside it.</li>
<li><code>alpha = 17.7e-6</code> 1/K, linear expansion</li>
</ul>
<h4>Assumptions and limits</h4>
<ul>
<li>Heat capacity: within 1.3 % of [NIST] from 30 to 300 K and of [NIST-JANAF] from 298 to 800 K. Below 1 K it is held at the value for 1 K.</li>
<li>Enthalpy: integral of the heat capacity, zero at <code>T_reference</code>, 25 &deg;C.</li>
<li>Conductivity: from 60 to 300 K within 3 % of the values for ratios of 150 and 300 [NIST], from 400 K the recommended values for pure copper [Ho1972].</li>
<li>Below 50 K the conductivity is held, whereas that of copper still rises.</li>
</ul>
<h4>References</h4>
<p>[NIST] National Institute of Standards and Technology. <i>Cryogenic Material Properties: OFHC Copper</i>.</p>
<p>[NIST-JANAF] Chase, M. W. <i>NIST-JANAF Thermochemical Tables</i>, 4th ed., table Cu-001. J. Phys. Chem. Ref. Data, Monograph 9, 1998.</p>
<p>[Ho1972] Ho, C. Y., Powell, R. W. and Liley, P. E. <i>Thermal Conductivity of the Elements</i>. J. Phys. Chem. Ref. Data 1, 279, 1972.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Solids/Copper/OFHC_RRR200.html\">Pure metals, graphite, ceramics, insulation and gap materials</a> (web page).</p>
</html>"));
end OFHC_RRR200;
