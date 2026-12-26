within TRANSFORM.Blocks.Sources;
model Easing "Smooth step with a choice of shapes"

  replaceable function Easing = TRANSFORM.Math.Easing.Sine.easeInOut
    constrainedby TRANSFORM.Math.Easing.PartialEasing         "Shape of the transition" annotation (
      choicesAllMatching=true, Documentation(info="<html>
</html>"));

  parameter Real pos "Value after the transition, before offset is added";
  parameter Real neg "Value before the transition, before offset is added";
  parameter SI.Time dt=1
    "Half of the duration of the transition";

  extends Modelica.Blocks.Interfaces.SignalSource;

equation

  y = Easing(
    pos=pos,
    neg=neg,
    x=time - startTime - dt,
    deltax=dt) + offset;

  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
                                        Text(
        extent={{-150,150},{150,110}},
        textString="%name",
        textColor={0,0,255}),
        Line(points={{-80,68},{-80,-80}}, color={192,192,192}),
        Polygon(
          points={{-80,90},{-88,68},{-72,68},{-80,90}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(points={{-90,0},{68,0}}, color={192,192,192}),
        Polygon(
          points={{90,0},{68,8},{68,-8},{90,0}},
          lineColor={192,192,192},
          fillColor={192,192,192},
          fillPattern=FillPattern.Solid),
        Line(
          points={{-80,-20},{-16,-20},{4,60},{62,60}},
          color={0,0,0},
          smooth=Smooth.Bezier)}),                               Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Smooth step from <code>offset + neg</code> to <code>offset + pos</code>. It begins at <code>startTime</code> and takes <code>2*dt</code>, with <code>dt</code> greater than zero; its shape is chosen with <code>Easing</code>. The shapes <code>Back</code> and <code>Elastic</code> go beyond one or both end values: do not use them for a value with a limit, such as a valve opening.</p>
<p><img src=\"modelica://TRANSFORM/Resources/Images/Information/easing.jpg\" alt=\"Shapes of the easing functions\"/></p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Blocks/Sources/Easing.html\">Signals and smooth steps</a> (web page).</p>
</html>"));
end Easing;
