within TRANSFORM.Nuclear.ReactorKinetics.Data.Tritium;
record tritium_0 "No tritium contributors"
  extends PartialTritium(
    extraPropertiesNames=fill("", 0),
    C_nominal=fill(1e14, nC),
    lambdas=fill(1, nC),
    sigmasA=fill(0, nC),
    sigmasT=fill(0, nC),
    parents=fill(
        0,
        nC,
        nC));
  annotation (defaultComponentName="data",
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>No substances that form tritium: all arrays have size zero.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Nuclear/ReactorKinetics/Data/Tritium/tritium_0.html\">Fission products and tritium in flowing salt</a> (web page).</p>
</html>"));
end tritium_0;
