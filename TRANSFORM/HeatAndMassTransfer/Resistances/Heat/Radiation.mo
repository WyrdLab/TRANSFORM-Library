within TRANSFORM.HeatAndMassTransfer.Resistances.Heat;
model Radiation "Radiation heat transfer resistance model"
  extends TRANSFORM.HeatAndMassTransfer.Resistances.Heat.BaseClasses.PartialResistance;
  import Modelica.Constants.sigma;
  parameter Boolean useExact = true "= true to use the exact form, false for the approximation with the mean temperature";
  input SI.Area surfaceArea "Heat transfer surface area" annotation(Dialog(group="Inputs"));
  input SI.Emissivity epsilon "Emissivity" annotation(Dialog(group="Inputs"));
  SI.Temperature T_bar "Mean of the two port temperatures";
equation
  // Not exactly 0 and 1: a calculated epsilon can be off by its rounding
  assert(epsilon >= -1e-6 and epsilon <= 1 + 1e-6, "epsilon must be between 0 and 1");
  T_bar = 0.5*(port_a.T + port_b.T);
  if useExact then
    R = 1/max(Modelica.Constants.eps, surfaceArea*sigma*epsilon*(port_a.T^2+port_b.T^2)*(port_a.T + port_b.T));
  else
    R = 1/max(Modelica.Constants.eps, 4*surfaceArea*sigma*epsilon*T_bar^3);
  end if;
  annotation (defaultComponentName="radiation",
  Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(extent={{
              -40,-100},{40,-30}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/Radiation.jpg")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Heat that a surface exchanges with its surroundings by thermal radiation, written as a resistance. The heat flow rate is <code>surfaceArea*sigma*epsilon*(port_a.T^4 - port_b.T^4)</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>Two gray bodies with one emissivity and no view factor. <code>epsilon</code> is the emissivity of the surface for large surroundings. For two parallel plates it is <code>1/(1/eps1 + 1/eps2 - 1)</code>.</li>
<li><code>useExact = false</code> uses the mean temperature <code>T_bar</code> and gives too little heat: 1 % between 330 and 270 K, 20 % between 900 and 300 K.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Heat/Radiation.html\">Radiation between a surface and its surroundings</a> (web page).</p>
</html>"));
end Radiation;
