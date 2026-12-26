within TRANSFORM.Fluid.Interfaces.Records;
record Visualization_showName "Switch to show the component name"
  parameter Boolean showName = true "= true to show the component name on the icon" annotation(Dialog(tab="Visualization"));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Adds the parameter <code>showName</code> to a component, which shows or hides its name on the icon. It has no effect on results.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/Interfaces/Records/Visualization_showName.html\">Connectors</a> (web page).</p>
</html>"));
end Visualization_showName;
