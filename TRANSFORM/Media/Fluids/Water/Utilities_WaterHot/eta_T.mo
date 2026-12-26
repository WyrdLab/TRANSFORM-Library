within TRANSFORM.Media.Fluids.Water.Utilities_WaterHot;
function eta_T "Dynamic viscosity of hot water at 15.5 MPa"
  input SI.Temperature T "Temperature";
  output SI.DynamicViscosity eta "Dynamic viscosity";
protected
  SI.Temperature T_fit=min(max(T, 270), 620) "Temperature held in the range of liquid water";
algorithm
  eta := exp(-10.6005 + 576.793/(T_fit - 136.75) - 0.11019*(T_fit/600)^16);
  annotation (Documentation(info="<html>
<p>Dynamic viscosity of hot liquid water at a pressure of 15.5 MPa, in Pa.s:</p>
<p><code>eta = exp(-10.6005 + 576.793/(T - 136.75) - 0.11019*(T/600)^16)</code></p>
<h4>Assumptions and limits</h4>
<ul>
<li>Fit for liquid water at 15.5 MPa from 300 to 600 K, within 0.1 % of the international standard [IAPWS2008]. From 290 to 615 K it is within 1 %.</li>
<li><code>T</code> is in K. Below 270 K and above 620 K the value at that limit is used; water boils at 618 K at this pressure.</li>
<li>Use a water medium of the Modelica Standard Library where more accuracy is needed.</li>
</ul>
<h4>References</h4>
<p>[IAPWS2008] <i>Release on the IAPWS Formulation 2008 for the Viscosity of Ordinary Water Substance</i>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/Fluids/Water/Utilities_WaterHot/eta_T.html\">Hot water with a linear density</a> (web page).</p>
</html>"));
end eta_T;
