within TRANSFORM.Media.Fluids.EthyleneGlycol.Utilities_EthyleneGlycol_50_Water;
function d_T "Density of ethylene glycol with 50 % water by mass"
  input SI.Temperature T "Temperature";
  output SI.Density d "Density";
algorithm
  d := -0.00177469*(T - 273.15)^2 - 0.46739166*(T - 273.15) + 1074.6944;
  annotation (Documentation(info="<html>
<p>Density of a mixture of ethylene glycol and water, 50 % each by mass, in kg/m3:</p>
<p><code>d = 1074.6944 - 0.46739166*t - 0.00177469*t^2</code></p>
<h4>Assumptions and limits</h4>
<ul>
<li><code>t</code> is the temperature in degrees Celsius.</li>
<li>Fit of the specific gravity in [MEGlobal, Fig. 17] from -18 to 121 &deg;C, within 0.05 %.</li>
<li>Glycol without inhibitors.</li>
</ul>
<h4>References</h4>
<p>[MEGlobal] MEGlobal. <i>Ethylene Glycol Product Guide</i>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/EthyleneGlycol/Utilities_EthyleneGlycol_50_Water/d_T.html\">Heat transfer oils, glycol and engine oil</a> (web page).</p>
</html>"));
end d_T;
