within TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat;
model Temperature_multi "Temperature boundary condition with several ports"
  parameter Integer nPorts=1 "# of ports";
  parameter Boolean use_port=false "= true to take the value from the input port"
  annotation(Evaluate=true, HideResult=true, choices(checkBox=true));
  parameter SI.Temperature T[nPorts]=fill(293.15,nPorts) "Fixed temperature at port"             annotation(Dialog(                        enable=not use_port));
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  Modelica.Blocks.Interfaces.RealInput T_ext[nPorts](each unit="K") if use_port "Temperatures at the ports" annotation (Placement(transformation(
          extent={{-60,-20},{-20,20}}), iconTransformation(extent={{-60,-20},
            {-20,20}})));
protected
    Modelica.Blocks.Interfaces.RealInput T_int[nPorts](each unit="K");
public
  Interfaces.HeatPort_State port[nPorts] "Heat ports at the given temperatures" annotation (Placement(transformation(extent={{
            90,-10},{110,10}}), iconTransformation(extent={{90,-10},{110,10}})));
equation
  connect(T_int,T_ext);
  if not use_port then
    T_int = T;
  end if;
  port.T = T_int;
  annotation (defaultComponentName="boundary",
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
            100,100}}), graphics={
        Rectangle(
          extent={{-40,60},{60,-60}},
          lineColor={0,0,0},
          pattern=LinePattern.None,
          fillColor={159,159,223},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{100,60},{60,-60}},
          lineColor={0,0,0},
          fillColor={175,175,175},
          fillPattern=FillPattern.Forward),
        Text(
          extent={{26,-14},{-20,-60}},
          textColor={0,0,0},
          textString="T"),
        Line(
          points={{-40,0},{56,0}},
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
    Documentation(info="<html>
<p>Sets the temperature at each of <code>nPorts</code> ports, from a parameter or from an input signal. It supplies or takes up whatever heat flow rates that needs.</p>
<h4>Use</h4>
<ul>
<li>With <code>use_port = true</code> the value comes from the input <code>T_ext</code> in K, and the parameter is ignored.</li>
<li>Do not connect it directly to a volume with a fixed start temperature or to another fixed temperature. Put a resistance between them.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/BoundaryConditions/Heat/Temperature_multi.html\">Heat boundaries, joints and sensors</a> (web page).</p>
</html>"), Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{
            100,100}})));
end Temperature_multi;
