within TRANSFORM.Media.Fluids.NaClKClMgCl2.Utilities_30_20_50;
function d_T "Density of the salt NaCl-KCl-MgCl2"
  input SI.Temperature T "Temperature";
  input Integer option= 1 "Source of the data, 1 or 2";
  output SI.Density d "Density";
algorithm
  if option == 1 then
  d:= 2226 - 0.778*(T-273.15);
  elseif option == 2 then
  d:= 1974-0.5878*(T-273.15);
  else
    assert(false, "d_T: option must be 1 or 2");
  end if;
  annotation (Documentation(info="<html>
<p>Density of two NaCl-KCl-MgCl2 salts, option 1 with 30-20-50 mol % and option 2 with 21.6-40.9-37.5 mol %, in kg/m3:</p>
<pre>option 1: d = 2226 - 0.778*t
option 2: d = 1974 - 0.5878*t</pre>
<h4>Assumptions and limits</h4>
<ul>
<li><code>t</code> is the temperature in degrees Celsius.</li>
<li>Option 1 is for 420 to 610 &deg;C [Raseman1960], option 2 for 450 to 700 &deg;C [Zhao2020, Table 12].</li>
<li>The composition of option 2 is that of the measurements [Zhao2020, Table 9]. Only the name of the package says 30-20-50.</li>
<li><code>option</code> selects the source, 1 or 2. Another number stops the run.</li>
</ul>
<h4>References</h4>
<p>[Raseman1960] Raseman, C. J. et al. <i>Engineering Experience at Brookhaven National Laboratory in Handling Fused Chloride Salts</i>. BNL-627, 1960.</p>
<p>[Zhao2020] Zhao, Y. <i>Molten Chloride Thermophysical Properties, Chemical Optimization, and Purification</i>. NREL/TP-5500-78047, 2020.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/NaClKClMgCl2/Utilities_30_20_50/d_T.html\">Molten chloride and nitrate salts, solar salt</a> (web page).</p>
</html>"));
end d_T;
