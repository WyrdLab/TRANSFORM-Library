within TRANSFORM.Fluid.Interfaces;
connector FluidPort_Flow
  "Generic fluid connector for defined flow variable (e.g., mass flow rate - m_flow)"
  extends Modelica.Fluid.Interfaces.FluidPort;
  annotation (
    defaultComponentName="port_a",
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}), graphics={Ellipse(
          extent={{-40,40},{40,-40}},
          lineColor={0,127,255},
          fillColor={0,127,255},
          fillPattern=FillPattern.Solid), Text(extent={{-150,110},{150,50}},
            textString="%name")}),
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
        graphics={Ellipse(
          extent={{40,20},{80,-20}},
          lineColor={0,127,255},
          fillColor={0,127,255},
          fillPattern=FillPattern.Solid), Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={0,127,255},
          fillColor={0,127,255},
          fillPattern=FillPattern.Solid)}),
    Documentation(info="<html>
<p>Fluid connector of a component that determines the mass flow at the port. Its variables and their signs are explained on <a href=\"modelica://TRANSFORM.Fluid.Interfaces.FluidPort_State\">FluidPort_State</a>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/Interfaces/FluidPort_Flow.html\">Connectors</a> (web page).</p>
</html>"));
end FluidPort_Flow;
