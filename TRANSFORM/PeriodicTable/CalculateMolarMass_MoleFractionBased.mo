within TRANSFORM.PeriodicTable;
function CalculateMolarMass_MoleFractionBased "Molar mass of a mixture from formulas and mole fractions"

  input String[:] chemicalFormula={""} "Chemical formula of each substance";
  input Real[size(chemicalFormula,1)] x_i = {1.0} "Mole fraction of each substance";
  output SI.MolarMass molarMass "Molar mass";

protected
  Integer n=size(chemicalFormula,1);

algorithm

  assert(min(x_i) > -1e-10, "Mole fractions must not be negative");
  assert(abs(1.0 - sum(x_i)) < 1e-10, "Mole fraction must sum to 1");

  // A substance that is not there may be one without a molar mass, such as PuF3
  molarMass := 0;
  for i in 1:n loop
    if abs(x_i[i]) > 1e-10 then
      molarMass := molarMass + CalculateMolarMass(chemicalFormula[i])*x_i[i];
    end if;
  end for;

  annotation (Documentation(info="<html>
<p>Molar mass in kg/mol of a mixture: the sum of the molar masses of the substances, each times its mole fraction. The formulas are read by <a href=\"modelica://TRANSFORM.PeriodicTable.CalculateMolarMass\">CalculateMolarMass</a>.</p>
<p>For <code>chemicalFormula = {&quot;LiF&quot;,&quot;NaF&quot;,&quot;KF&quot;}</code> and <code>x_i = {0.465,0.115,0.42}</code> the result is 0.04129 kg/mol.</p>
<p>The mole fractions must not be negative and must add up to 1 within 1e-10, otherwise the function stops with a message. A substance with a fraction below 1e-10 is left out, and its formula is not read.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/PeriodicTable/CalculateMolarMass_MoleFractionBased.html\">Periodic table and molar masses</a> (web page).</p>
</html>"));
end CalculateMolarMass_MoleFractionBased;
