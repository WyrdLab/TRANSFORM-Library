within TRANSFORM.Fluid.FittingsAndResistances;
model PressureLoss "Fixed pressure drop model, independent of the flow"
  extends BaseClasses.PartialResistance;
  input SI.PressureDifference dp0 "Pressure loss (port_a.p-port_b.p)" annotation(Dialog(group="Inputs"));
equation
  dp = dp0;
  annotation (defaultComponentName="resistance",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-30,-50},{30,-70}},
          textColor={0,0,0},
          textString="Set dp0")}),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Keeps <code>port_a.p - port_b.p</code> at <code>dp0</code> at any flow, also at zero and at reversed flow. It does not determine the flow, so another component must. Use it where the flow keeps its direction: at rest or in reversed flow the drop drives the flow. <a href=\"modelica://TRANSFORM.Fluid.FittingsAndResistances.NominalLoss\">NominalLoss</a> compares the simple resistances.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/FittingsAndResistances/PressureLoss.html\">Resistances from given data</a> (web page).</p>
</html>"));
end PressureLoss;
