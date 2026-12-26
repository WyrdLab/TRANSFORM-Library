within TRANSFORM.Units.Conversions.Functions.VolumeFlowRate_m3_s;
function from_m3_s "Volume Flow Rate: [m^3/s] -> [m^3/s]"
  extends BaseClasses.from;
algorithm
  y := u;
  annotation (Documentation(info="<html>
<p>Returns a volume flow rate in cubic meters per second unchanged, <code>y = u</code>, for places where a conversion has to be chosen and none is needed.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Units/Conversions/Functions/VolumeFlowRate_m3_s/from_m3_s.html\">Unit conversions</a> (web page).</p>
</html>"));
end from_m3_s;
