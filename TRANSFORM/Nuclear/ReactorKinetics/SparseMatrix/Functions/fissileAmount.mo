within TRANSFORM.Nuclear.ReactorKinetics.SparseMatrix.Functions;
function fissileAmount "Returns its input, or stops with a message if there is no fissile isotope"
  extends Modelica.Icons.Function;
  input Real x "Sum over the fissile isotopes, proportional to their atoms";
  output Real y "= x";
algorithm
  assert(x > 0, "The isotope model has no atoms of a fissile isotope, so the neutron flux is undefined. If this comes during the run, the fuel is used up. At the start, choose isotope data (Data of the model Reactivity) with a fissile isotope and give its atoms: in mCs_start of the isotope model if it balances the isotopes itself, or in the start values of every fluid volume if these do.");
  y := x;
  annotation (Inline=false, smoothOrder=3, Documentation(info="<html>
<p>Passes on a sum over the fissile isotopes that the kinetics divide by. Where it is zero or less, the run stops with a message that says which amounts are missing. Without the function the tool would report a division by zero, or go on with a negative amount of fuel.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Nuclear/ReactorKinetics/SparseMatrix/Functions/fissileAmount.html\">Point kinetics with a list of isotopes</a> (web page).</p>
</html>"));
end fissileAmount;
