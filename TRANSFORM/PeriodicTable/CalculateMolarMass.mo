within TRANSFORM.PeriodicTable;
function CalculateMolarMass "Molar mass from a chemical formula"

  input String chemicalFormula="" "Chemical formula, such as C6H6";
  output SI.MolarMass molarMass "Molar mass";

protected
  Integer n=Modelica.Utilities.Strings.length(chemicalFormula)
    "Number of characters chemical formula";
  Integer atomicNumber "Atomic number of identified element";
  Integer index=1 "Index within chemicalFormula";
  String symbol "Element symbol";
  TRANSFORM.PeriodicTable.SimpleTable periodicTable
    "Periodic table of elements";
  Integer multiplier "Multiplier for identified element";
algorithm

  molarMass := 0;

  while index <= n loop
    atomicNumber := 0;

    if index < n then
      symbol := Modelica.Utilities.Strings.substring(
        chemicalFormula,
        index,
        index + 1);
      atomicNumber := TRANSFORM.Utilities.Strings.index(symbol, TRANSFORM.PeriodicTable.SimpleTable.symbol);
    end if;

    if atomicNumber == 0 then
      symbol := Modelica.Utilities.Strings.substring(
        chemicalFormula,
        index,
        index);
      atomicNumber := TRANSFORM.Utilities.Strings.index(symbol, TRANSFORM.PeriodicTable.SimpleTable.symbol);

      if atomicNumber == 0 then
        assert(false, "Unknown chemicalFormula");
      else
        index := index + 1;
      end if;
    else
      index := index + 2;
    end if;

    (index,multiplier) := Modelica.Utilities.Strings.Advanced.scanInteger(
      chemicalFormula, startIndex=index);

    molarMass := molarMass + periodicTable.MM[atomicNumber]*(if multiplier == 0
       then 1 else multiplier);

  end while;
  annotation (Documentation(info="<html>
<p>Molar mass in kg/mol of a substance from its chemical formula: <code>CalculateMolarMass(&quot;CF3CH2F&quot;)</code> gives 0.10203 kg/mol. The molar masses of the elements come from <a href=\"modelica://TRANSFORM.PeriodicTable.SimpleTable\">SimpleTable</a> and hold for the isotopes as found in nature.</p>
<h4>Use</h4>
<ul>
<li>Upper and lower case letters count: <code>CO</code> is carbon monoxide, <code>Co</code> is cobalt.</li>
<li>Parentheses, charges and numbers that are not whole are not read. Write <code>CaO2H2</code> for calcium hydroxide.</li>
</ul>
</html>"));
end CalculateMolarMass;
