within TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow;
function Nu_Laminar_Local_Developed_Rectangular
  "Laminar | Fully developed | Rectangular duct"
  input Real AR "Ratio of the two sides, in either order";
  input Boolean constantTwall=true
    "= true for constant wall temperature, false constant heat flux";
  output SI.NusseltNumber Nu "Nusselt number";
protected
  Real r=if AR > 1 then 1/AR else AR "Ratio of the shorter to the longer side";
  SI.NusseltNumber Nu_T
    "Constant wall temperature Nusselt number - S1:Eq. 5-82";
  SI.NusseltNumber Nu_H "Constant heat flux Nusselt number  - S1:Eq. 5-83";
algorithm
  assert(AR >= 0, "The ratio of the sides AR must not be negative");
  Nu_T := 7.541*(1 - 2.610*r + 4.970*r^2 - 5.119*r^3 + 2.702*r^4 - 0.548*r
    ^5);
  Nu_H := 8.235*(1 - 2.042*r + 3.085*r^2 - 2.477*r^3 + 1.058*r^4 - 0.186*r
    ^5);
  if constantTwall then
    Nu := Nu_T;
  else
    Nu := Nu_H;
  end if;
  annotation (Documentation(info="<html>
<p>Nusselt number of fully developed laminar flow in a rectangular duct with heat transfer on all four sides [Nellis2009], based on the hydraulic diameter.</p>
<h4>Equations</h4>
<pre>
Nu = 7.541*(1 - 2.610*AR + 4.970*AR^2 - 5.119*AR^3 + 2.702*AR^4 - 0.548*AR^5)     constant wall temperature
Nu = 8.235*(1 - 2.042*AR + 3.085*AR^2 - 2.477*AR^3 + 1.058*AR^4 - 0.186*AR^5)     constant heat flux
</pre>
<p>An <code>AR</code> above 1, the longer side over the shorter one, counts as <code>1/AR</code>: it is the same duct.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>It has no inlet effect. Near the point where heating or cooling starts, the heat transfer is higher.</li>
<li>With constant heat flux, the flux is uniform along the duct and the wall temperature is uniform around its perimeter, as in a wall that conducts well [Lienhard2024, p. 386].</li>
</ul>
<h4>Implementation</h4>
<p>The coefficients for constant wall temperature have not been checked against a printed source. A numerical solution of the energy equation of the developed flow confirms the values of both formulas.</p>
<h4>References</h4>
<p>[Nellis2009] Nellis, G. and Klein, S. <i>Heat Transfer</i>. 2009.</p>
<p>[Lienhard2024] Lienhard, J. H. V and Lienhard, J. H. IV. <i>A Heat Transfer Textbook</i>, 6th edition. Phlogiston Press, 2024. https://ahtt.mit.edu</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/ClosureRelations/HeatTransfer/Functions/SinglePhase/InternalFlow/Nu_Laminar_Local_Developed_Rectangular.html\">Laminar Nusselt numbers for pipes and rectangular ducts</a> (web page).</p>
</html>"));
end Nu_Laminar_Local_Developed_Rectangular;
