within TRANSFORM.Fluid.ClosureRelations.MassTransfer.Models.DistributedPipe_TraceMass_1D_MultiTransferSurface;
model Ideal "Ideal | Wall at the fluid concentration"
  extends PartialIdeal;
equation
  for i in 1:nMT loop
    for j in 1:nSurfaces loop
      Cs_wall[i, j, :] = Cs_fluid[i, :];
      alphasM[i, j, :] = Modelica.Constants.inf*ones(nC);
      Shs[i, j, :] = Modelica.Constants.inf*ones(nC);
    end for;
  end for;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>The concentration of each trace substance at the wall is that in the fluid, whatever the flow of the substance. Use it where the resistance between fluid and wall does not matter.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The flow follows from the balances of wall and fluid. <code>alphasM</code> and <code>Shs</code> are only a very large number.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/MassTransfer/Models/DistributedPipe_TraceMass_1D_MultiTransferSurface/Ideal.html\">Transfer of trace substances between a pipe wall and the fluid</a> (web page).</p>
</html>"));
end Ideal;
