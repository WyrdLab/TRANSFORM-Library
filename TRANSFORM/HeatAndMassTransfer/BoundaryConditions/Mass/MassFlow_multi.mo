within TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Mass;
model MassFlow_multi "Molar flow boundary condition for trace substances with several ports"
  parameter Integer nPorts = 1 "# of ports";
  parameter Integer nC = 1 "# of substances";
  parameter Boolean use_port=false "= true to take the value from the input port"
    annotation (
    Evaluate=true,
    HideResult=true,
    choices(checkBox=true));
  parameter SI.MolarFlowRate n_flow[nPorts,nC]=zeros(nPorts,nC) "Molar flow rate at port"
    annotation (Dialog(enable=not use_port));
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  Modelica.Blocks.Interfaces.RealInput n_flow_ext[nPorts,nC](each unit="mol/s") if use_port "Molar flow rate of each substance at each port" annotation (Placement(transformation(extent={{-60,-20},{-20,
            20}}), iconTransformation(extent={{-60,-20},{-20,20}})));
  Interfaces.MolePort_Flow port[nPorts](each nC=nC) "Mole ports with the given molar flow rates" annotation (Placement(transformation(
          extent={{90,-10},{110,10}}), iconTransformation(extent={{90,-10},{110,
            10}})));
protected
  Modelica.Blocks.Interfaces.RealInput n_flow_int[nPorts,nC](each unit="mol/s");
equation
  connect(n_flow_int, n_flow_ext);
  if not use_port then
    n_flow_int = n_flow;
  end if;
  for i in 1:nPorts loop
  port[i].n_flow = -n_flow_int[i,:];
  end for;
  annotation (
    defaultComponentName="boundary",
    Icon(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,
            100}}), graphics={
        Rectangle(
          extent={{100,60},{60,-60}},
          lineColor={0,0,0},
          fillColor={175,175,175},
          fillPattern=FillPattern.Forward),
        Line(
          points={{-40,0},{50,0}},
          color={0,127,0},
          thickness=0.5),
        Polygon(
          points={{50,-20},{50,20},{90,0},{50,-20}},
          lineColor={0,127,0},
          fillColor={0,127,0},
          fillPattern=FillPattern.Solid),
        Text(
          extent={{-100,112},{180,72}},
          textString="%name",
          textColor={0,0,255},
          visible=showName)}),
    Diagram(coordinateSystem(preserveAspectRatio=true, extent={{-100,-100},{100,
            100}})),
    Documentation(info="<html>
<p>Sets the molar flow rate of each of <code>nC</code> trace substances at each of <code>nPorts</code> ports, from a parameter or from an input signal. The concentrations at the ports follow from the connected components.</p>
<h4>Use</h4>
<ul>
<li>Row <code>i</code> of the values belongs to port <code>i</code>, column <code>ic</code> to substance <code>ic</code>.</li>
<li>A positive value flows out of the boundary, into the connected component. The rate is in mol/s, not kg/s.</li>
<li>Element <code>i</code> has to be the same substance here and in the connected component.</li>
<li>With <code>use_port = true</code> the values come from the input <code>n_flow_ext</code>, and the parameter is ignored.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/BoundaryConditions/Mass/MassFlow_multi.html\">Boundaries for trace substances</a> (web page).</p>
</html>"));
end MassFlow_multi;
