within TRANSFORM.Blocks.Logical;
block Latch
  "Output that stays true once the input has been true"
  extends Modelica.Blocks.Interfaces.partialBooleanSISO(y(start=false, fixed=true));

equation
  y = u or pre(y);

  annotation (
    defaultComponentName="latch",
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,100}}),
        graphics={
        Line(points={{-88,-68},{84,-68}}, color={192,192,192}),
        Polygon(
          points={{92,-68},{70,-60},{70,-76},{92,-68}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-78,70},{-78,-78}}, color={192,192,192}),
        Polygon(
          points={{-78,92},{-86,70},{-70,70},{-78,92}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
                                   Text(
          extent={{-90,40},{90,-40}},
          textString="latch",
          textColor={0,0,0})}),
    Documentation(info="<html>
<p>The output becomes true when the input is true for the first time and stays true for the rest of the run: there is no reset. For a latch with a reset use <a href=\"modelica://Modelica.Blocks.Logical.RSFlipFlop\">Modelica.Blocks.Logical.RSFlipFlop</a>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Blocks/Logical/Latch.html\">Timers and hold blocks</a> (web page).</p>
</html>"));
end Latch;
