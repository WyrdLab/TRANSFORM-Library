within TRANSFORM.Blocks.Logical;
block LatchHold "Follows the input, holds its value while trigger is true"
  extends Modelica.Blocks.Interfaces.SISO;

  discrete Real c "Input value just before trigger became true, or at the start";

  Modelica.Blocks.Interfaces.BooleanInput trigger "= true to hold the output"
    annotation (Placement(transformation(extent={{-140,40},{-100,80}})));

initial equation
  pre(c) = u;

equation

  y = if trigger then c else u;

  when trigger then
    c = pre(u);
  end when;

  annotation (
    defaultComponentName="latch",
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,100}}),
        graphics={
        Line(points={{54,40},{88,40}}),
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
        Line(points={{-78,-68},{-60,-68},{-36,-36},{-16,-36},{8,0},{28,0},{54,40}}),
        Line(points={{-78,14},{-60,14},{-60,-14},{-36,-14},{-36,14},{-16,14},{-16,
              -14},{8,-14},{8,14},{28,14},{28,-14},{54,-14},{54,14},{88,14}},
            color={255,0,255})}),
    Documentation(info="<html>
<p>The output follows the input while <code>trigger</code> is false. When <code>trigger</code> becomes true, the output holds the value that the input had just before, until <code>trigger</code> is false again. If <code>trigger</code> is true at the start, it holds the start value of the input.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Blocks/Logical/LatchHold.html\">Timers and hold blocks</a> (web page).</p>
</html>"));
end LatchHold;
