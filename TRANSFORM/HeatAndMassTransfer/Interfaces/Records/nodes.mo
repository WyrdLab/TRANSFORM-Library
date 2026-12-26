within TRANSFORM.HeatAndMassTransfer.Interfaces.Records;
record nodes "Number of nodes"
  parameter Integer n(min=1)=1 "# of nodes"
    annotation(Dialog,  Evaluate=true);
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Adds the parameter <code>n</code>, the number of nodes.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Interfaces/Records/nodes.html\">Connectors</a> (web page).</p>
</html>"));
end nodes;
