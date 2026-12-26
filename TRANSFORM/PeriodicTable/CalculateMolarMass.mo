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
  Integer digit "Digit of the multiplier";
  Boolean counted "= true if a number follows the element";
  String where="Formula \"" + chemicalFormula + "\": " "Start of the messages";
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

      assert(atomicNumber > 0, where + "no element at character " + String(index) + ", \"" + symbol + "\". A formula consists of element symbols and whole numbers, without brackets. A number directly follows its element, without a space.");
      index := index + 1;
    else
      index := index + 2;
    end if;

    // Digit by digit: scanInteger refuses a number before an E (Er, Eu, Es), which could begin an exponent
    multiplier := 0;
    counted := false;
    digit := 0;
    while index <= n and digit >= 0 loop
      symbol := Modelica.Utilities.Strings.substring(
        chemicalFormula,
        index,
        index);
      digit := Modelica.Utilities.Strings.find("0123456789", symbol) - 1;
      if digit >= 0 then
        multiplier := 10*multiplier + digit;
        counted := true;
        index := index + 1;
      end if;
    end while;
    if not counted then
      multiplier := 1;
    end if;
    // Spaces between two elements. A number after a space is refused above: "NaBr 2H2O" is not NaBr2H2O
    index := Modelica.Utilities.Strings.Advanced.skipWhiteSpace(chemicalFormula, index);

    // No message for an element that is there zero times
    assert(periodicTable.MM[atomicNumber] < 1 or multiplier == 0, where + periodicTable.symbol[atomicNumber] + " has no standard atomic weight. Calculate the molar mass with the mass of the isotope.");

    molarMass := molarMass + periodicTable.MM[atomicNumber]*multiplier;

  end while;
  annotation (Documentation(info="<html>
<p>Molar mass in kg/mol of a substance from its chemical formula: <code>CalculateMolarMass(&quot;CF3CH2F&quot;)</code> gives 0.10203 kg/mol. The molar masses of the elements come from <a href=\"modelica://TRANSFORM.PeriodicTable.SimpleTable\">SimpleTable</a> and hold for the isotopes as found in nature.</p>
<h4>Use</h4>
<ul>
<li>Upper and lower case letters count: <code>CO</code> is carbon monoxide, <code>Co</code> is cobalt.</li>
<li>The formula consists of element symbols and whole numbers, without brackets or charges. Write <code>CaO2H2</code> for calcium hydroxide. Spaces may stand between elements, but a number directly follows its element: <code>CaSO4 2H2O</code> stops the run, write <code>CaSO4H4O2</code>. A number 0 counts as no atom.</li>
<li>An element without a standard atomic weight, such as Tc or Pu, stops the run, because its mass depends on the isotope.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/PeriodicTable/CalculateMolarMass.html\">Periodic table and molar masses</a> (web page).</p>
</html>"));
end CalculateMolarMass;
