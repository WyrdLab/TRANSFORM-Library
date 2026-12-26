within TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow;
function Nu_LiquidMetal_Developed_Circular
  "Liquid metal | Turbulent, fully developed | Circular tube"
  input SI.ReynoldsNumber Re "Reynolds number";
  input SI.PrandtlNumber Pr "Prandtl number";
  input Boolean constantTwall=true
    "= true for constant wall temperature, false constant heat flux";
  output SI.NusseltNumber Nu "Nusselt number";
protected
  SI.PecletNumber Pe=TRANSFORM.Utilities.CharacteristicNumbers.PecletNumber(Re,
      Pr);
  SI.NusseltNumber Nu_T
    "Constant wall temperature Nusselt number - S1:Eq. 10-3";
  SI.NusseltNumber Nu_H
    "Constant heat flux Nusselt number - S1:Eq. 10-2";
algorithm
  Nu_T := 5.0 + 0.025*Pe^0.8;
  Nu_H := 7.0 + 0.025*Pe^0.8;
  if constantTwall then
    Nu := Nu_T;
  else
    Nu := Nu_H;
  end if;
  annotation (Documentation(info="<html>
<p>Nusselt number of liquid metal in fully developed turbulent flow in a round tube [ElWakil1993], for constant heat flux (Lyon-Martinelli) or constant wall temperature (Seban-Shimazaki). For liquid metal along rod bundles, use the functions in <code>ExternalFlow.LiquidMetal</code>.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>With <code>constantTwall = false</code> the result is higher than newer measurements at constant heat flux: 41 % above the formula recommended by [Lienhard2024, Eq. 7.55] at a Peclet number of 100, 27 % at 1000.</li>
<li>It does not end at the values of laminar flow, 3.66 and 4.36.</li>
</ul>
<h4>References</h4>
<p>[ElWakil1993] El-Wakil, M. M. <i>Nuclear Heat Transport</i>. 1993.</p>
<p>[Lienhard2024] Lienhard, J. H. V and Lienhard, J. H. IV. <i>A Heat Transfer Textbook</i>, 6th edition. Phlogiston Press, 2024. https://ahtt.mit.edu</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/ClosureRelations/HeatTransfer/Functions/SinglePhase/InternalFlow/Nu_LiquidMetal_Developed_Circular.html\">Nusselt numbers of liquid metals</a> (web page).</p>
</html>"));
end Nu_LiquidMetal_Developed_Circular;
