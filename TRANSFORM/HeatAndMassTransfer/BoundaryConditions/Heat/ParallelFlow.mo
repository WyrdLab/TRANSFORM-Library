within TRANSFORM.HeatAndMassTransfer.BoundaryConditions.Heat;
model ParallelFlow "Scale flow variables for nParallel streams"
  extends TRANSFORM.Fluid.Interfaces.Records.Visualization_showName;
  parameter Real nParallel = 1 "Number of equal parts";
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  TRANSFORM.HeatAndMassTransfer.Interfaces.HeatPort_Flow port_1
    "Heat port with the heat of all nParallel parts" annotation (Placement(transformation(extent={{-110,
            -10},{-90,10}}, rotation=0)));
  TRANSFORM.HeatAndMassTransfer.Interfaces.HeatPort_Flow port_n
    "Heat port with the heat of one part" annotation (Placement(transformation(
          extent={{110,-10},{90,10}}, rotation=0), iconTransformation(extent={
            {110,-10},{90,10}})));
equation
  // Energy Balance
  0 =port_1.Q_flow + port_n.Q_flow*nParallel;
  // Temperature
  port_1.T = port_n.T;
  annotation (defaultComponentName="nFlow",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(
            extent={{-100,-100},{100,100}}, fileName="modelica://TRANSFORM/Resources/Images/Icons/nParallel_thermal.jpg"),
        Text(
          extent={{-149,88},{151,48}},
          textColor={0,0,255},
          textString="%name",
          visible=DynamicSelect(true,showName))}),            Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Joins one heat port to <code>nParallel</code> equal components of which only one is modeled. <code>port_1</code> carries the heat of all of them, <code>port_n</code> the heat of one, at the same temperature.</p>
<h4>Equations</h4>
<pre>
0 = port_1.Q_flow + nParallel*port_n.Q_flow
port_1.T = port_n.T
</pre>
<h4>Use</h4>
<ul>
<li>A component whose own <code>nParallel</code> has the same value belongs at <code>port_1</code>, because its ports carry the heat of all, and never at <code>port_n</code>, where that heat would be multiplied by <code>nParallel</code> again.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/BoundaryConditions/Heat/ParallelFlow.html\">Heat boundaries, joints and sensors</a> (web page).</p>
</html>"));
end ParallelFlow;
