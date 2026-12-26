within TRANSFORM.Nuclear.ReactorKinetics.Data.CorrosionProducts;
record corrosionProduct_0 "No corrosion products"
  extends PartialCorrosionProduct(
  extraPropertiesNames=fill("", 0),
  C_nominal=fill(1e-6, nC));
  annotation (defaultComponentName="data",
    Icon(coordinateSystem(preserveAspectRatio=false)),
    Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>No corrosion products: all arrays have size zero. The default of the kinetics models.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Nuclear/ReactorKinetics/Data/CorrosionProducts/corrosionProduct_0.html\">Fission products and xenon</a> (web page).</p>
</html>"));
end corrosionProduct_0;
