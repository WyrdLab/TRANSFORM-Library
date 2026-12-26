within TRANSFORM.Media.Fluids.Water.Utilities_WaterHot;
function d_T "Density of hot water at 15.5 MPa"
  input SI.Temperature T "Temperature";
  output SI.Density d "Density";
protected
  SI.Temperature T_fit=min(max(T, 270), 620) "Temperature held in the range of liquid water";
algorithm
  d := 943.77 + 0.80421*T_fit - 0.00200228*T_fit^2 - 43.34*(T_fit/600)^16;
  annotation (Documentation(info="<html>
<p>Density of hot liquid water at a pressure of 15.5 MPa, in kg/m3:</p>
<p><code>d = 943.77 + 0.80421*T - 0.00200228*T^2 - 43.34*(T/600)^16</code></p>
<h4>Assumptions and limits</h4>
<ul>
<li>Fit for liquid water at 15.5 MPa from 300 to 600 K, within 0.2 % of [IAPWS-IF97]. Up to 615 K it is within 1.5 %.</li>
<li><code>T</code> is in K. Below 270 K and above 620 K the value at that limit is used; water boils at 618 K at this pressure.</li>
<li>Use a water medium of the Modelica Standard Library where more accuracy is needed.</li>
</ul>
<h4>References</h4>
<p>[IAPWS-IF97] <i>Revised Release on the IAPWS Industrial Formulation 1997 for the Thermodynamic Properties of Water and Steam</i>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/Water/Utilities_WaterHot/d_T.html\">Hot water with a linear density</a> (web page).</p>
</html>"));
end d_T;
