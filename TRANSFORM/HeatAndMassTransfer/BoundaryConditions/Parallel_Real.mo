within TRANSFORM.HeatAndMassTransfer.BoundaryConditions;
model Parallel_Real "Scale real variables for nParallel values"
  parameter Real nParallel = 1 "Number of equal parts";
  Modelica.Blocks.Interfaces.RealInput       port_1 "Value of all nParallel parts together"
    annotation (Placement(transformation(extent={{-110,-10},{-90,10}}, rotation=
           0), iconTransformation(extent={{-110,-10},{-90,10}})));
  Modelica.Blocks.Interfaces.RealOutput      port_n
    "Value of one part, port_1/nParallel" annotation (Placement(transformation(extent={{94,-10},
            {114,10}},          rotation=0), iconTransformation(extent={{94,-10},
            {114,10}})));
equation
  port_1 = port_n*nParallel;
  annotation (defaultComponentName="nFlow",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={Bitmap(
            extent={{-100,-100},{100,100}}, fileName="modelica://TRANSFORM/Resources/Images/Icons/nParallel_real.jpg")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Divides a signal by <code>nParallel</code>: <code>port_n = port_1/nParallel</code>. Use it for a value that belongs to several equal components together, such as their total power, where only one of them is modeled.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/BoundaryConditions/Parallel_Real.html\">Heat boundaries, joints and sensors</a> (web page).</p>
</html>"));
end Parallel_Real;
