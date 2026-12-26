within TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat;
model HeatFlow "Heat flow boundary condition"
  parameter Boolean use_port=false "= true to take the value from the input port"
  annotation(Evaluate=true, HideResult=true, choices(checkBox=true));
  parameter SI.HeatFlowRate Q_flow=0 "Heat flow rate at port"             annotation(Dialog(                        enable=not
          use_port));
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  Modelica.Blocks.Interfaces.RealInput Q_flow_ext(unit="W") if use_port "Heat flow rate into the connected component" annotation (Placement(transformation(
          extent={{-60,-20},{-20,20}}), iconTransformation(extent={{-60,-20},{
            -20,20}})));
protected
    Modelica.Blocks.Interfaces.RealInput Q_flow_int(unit="W");
public
  Interfaces.HeatPort_Flow port "Heat port with the given heat flow rate" annotation (Placement(transformation(extent={{
            90,-10},{110,10}}), iconTransformation(extent={{90,-10},{110,10}})));
equation
  connect(Q_flow_int,Q_flow_ext);
  if not use_port then
    Q_flow_int = Q_flow;
  end if;
  port.Q_flow = - Q_flow_int;
  annotation (defaultComponentName="boundary",
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
            100,100}}), graphics={
        Rectangle(
          extent={{100,60},{60,-60}},
          lineColor={0,0,0},
          fillColor={175,175,175},
          fillPattern=FillPattern.Forward),
        Line(
          points={{-40,0},{50,0}},
          color={191,0,0},
          thickness=0.5),
        Polygon(
          points={{50,-20},{50,20},{90,0},{50,-20}},
          lineColor={191,0,0},
          fillColor={191,0,0},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-100,112},{180,72}},
          textString="%name",
          textColor={0,0,255},
          visible=showName)}),
    Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},
            {100,100}})),
    Documentation(info="<html>
<p>Sets the heat flow rate at its port, from a parameter or from an input signal. The temperature at the port follows from the connected component.</p>
<h4>Use</h4>
<ul>
<li>A positive value flows out of the boundary, into the connected component.</li>
<li>With <code>use_port = true</code> the value comes from the input <code>Q_flow_ext</code> in W, and the parameter is ignored.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/BoundaryConditions/Heat/HeatFlow.html\">Heat boundaries, joints and sensors</a> (web page).</p>
</html>"));
end HeatFlow;
