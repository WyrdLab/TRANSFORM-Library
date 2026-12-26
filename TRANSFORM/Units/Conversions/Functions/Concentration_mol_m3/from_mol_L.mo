within TRANSFORM.Units.Conversions.Functions.Concentration_mol_m3;
function from_mol_L "Concentration: [mol/L] -> [mol/m3]"
  extends BaseClasses.from;
algorithm
  y := u*1000;
  annotation (Documentation(info="<html>
<p>Converts a molar concentration from moles per liter to moles per cubic meter: <code>y = u*1000</code>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Concentration_mol_m3/from_mol_L.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_mol_L;
