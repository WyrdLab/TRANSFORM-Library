within TRANSFORM.Units.Conversions.Functions.Frequency_Hz;
function from_Hz "Frequency: [Hz] -> [Hz]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a frequency in hertz unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/Frequency_Hz/from_Hz.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_Hz;
