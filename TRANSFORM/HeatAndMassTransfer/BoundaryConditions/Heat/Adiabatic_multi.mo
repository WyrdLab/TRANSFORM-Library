within TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat;
model Adiabatic_multi
  "Adiabatic boundary condition for multiple connections"
  parameter Integer nPorts=1 "# of ports";
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  Interfaces.HeatPort_Flow port[nPorts] "Heat ports without heat flow" annotation (Placement(transformation(extent={{
            90,-10},{110,10}}), iconTransformation(extent={{90,-10},{110,10}})));
equation
  port.Q_flow = zeros(nPorts);
  annotation (defaultComponentName="adiabatic",
    Icon(coordinateSystem(preserveAspectRatio=false,extent={{-100,-100},{100,
            100}}),     graphics={
        Rectangle(
          extent={{100,60},{60,-60}},
          lineColor={0,0,0},
          fillColor={175,175,175},
          fillPattern=FillPattern.Forward),
        Line(
          points={{0,-16},{60,20}},
          color={255,0,0},
          thickness=0.5),
        Line(
          points={{0,24},{60,60}},
          color={255,0,0},
          thickness=0.5),
        Line(
          points={{0,-56},{60,-20}},
          color={255,0,0},
          thickness=0.5),
        Text(
          extent={{-100,112},{180,72}},
          textString="%name",
          textColor={0,0,255},
          visible=showName)}),
    Documentation(info="<html>
<p>Closed boundary with <code>nPorts</code> ports: no heat flows through any of them (<code>Q_flow</code> = 0 for each).</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/BoundaryConditions/Heat/Adiabatic_multi.html\">Heat boundaries, joints and sensors</a> (web page).</p>
</html>"), Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
            100,100}})));
end Adiabatic_multi;
