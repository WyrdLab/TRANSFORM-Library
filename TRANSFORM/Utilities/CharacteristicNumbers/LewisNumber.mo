within TRANSFORM.Utilities.CharacteristicNumbers;
function LewisNumber "Lewis number, thermal over mass diffusivity"
  extends Modelica.Icons.Function;
  input SItf.NonDim Sc "Schmidt number";
  input SI.PrandtlNumber Pr "Prandtl number";
  output SItf.NonDim Le "Lewis number";
algorithm
  Le := Sc./Pr;
  annotation (Documentation(info="<html>
<p>Ratio of thermal diffusivity to mass diffusivity, <code>Le = Sc/Pr</code></p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Utilities/CharacteristicNumbers/LewisNumber.html\">Characteristic numbers and time constants</a> (web page).</p>
</html>"));
end LewisNumber;
