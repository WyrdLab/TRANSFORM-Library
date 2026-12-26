within TRANSFORM.Fluid.FittingsAndResistances;
model GasKineticTheory "Evaporation and condensation flow model, gas kinetic theory"
  extends BaseClasses.PartialResistance(x_flow=dp, x_flow_smooth=1e-3);
  input Real f = 1.0 "Fraction of striking vapor molecules that enter the liquid" annotation(Dialog(group="Inputs"));
  input SI.Area surfaceArea "Mass transfer surface area" annotation(Dialog(group="Inputs"));
  Medium.ThermodynamicState state_a=
      Medium.setState_phX(port_a.p,
                          noEvent(actualStream(port_a.h_outflow)),
                          noEvent(actualStream(port_a.Xi_outflow)))
                                                                   "Medium properties in port_a";
  Medium.ThermodynamicState state_b=
      Medium.setState_phX(port_b.p,
                          noEvent(actualStream(port_b.h_outflow)),
                          noEvent(actualStream(port_b.Xi_outflow))) "Medium properties in port_b";
equation
  port_a.m_flow = f*surfaceArea*(Medium.fluidConstants[1].molarMass/(2*pi*Modelica.Constants.R*Medium.temperature(state)))^(0.5)*(port_a.p - port_b.p);//Medium.saturationPressure(Medium.temperature(state_b)));
  annotation (defaultComponentName="resistance",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-36,-56},{38,-64}},
          textColor={0,0,0},
          textString="GasKinetic")}),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Mass flow of vapor to or from a liquid surface, driven by the difference of the two port pressures.</p>
<h4>Equations</h4>
<p><code>m_flow = f*surfaceArea*sqrt(M/(2*pi*R*T))*(p_a - p_b)</code>, with the temperature <code>T</code> of the fluid that passes (in reverse flow the one that enters at <code>port_b</code>), the molar mass <code>M</code> and the gas constant <code>R</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The saturation pressure of the liquid is not calculated: the component on the liquid side must be at that pressure.</li>
<li>In evaporation the fluid carries the enthalpy that the component on the liquid side gives. If that is the enthalpy of the liquid, the heat of evaporation is missing on the vapor side.</li>
<li>One pure fluid: <code>M</code> is that of the first substance of the medium, and the port pressures are total pressures.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/FittingsAndResistances/GasKineticTheory.html\">Vapor flow to and from a liquid surface</a> (web page).</p>
</html>"));
end GasKineticTheory;
