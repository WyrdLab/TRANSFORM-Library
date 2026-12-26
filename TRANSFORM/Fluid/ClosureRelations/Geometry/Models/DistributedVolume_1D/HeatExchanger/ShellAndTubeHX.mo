within TRANSFORM.Fluid.ClosureRelations.Geometry.Models.DistributedVolume_1D.HeatExchanger;
model ShellAndTubeHX "Shell-and-tube heat exchanger"
  input SI.Diameter D_i_shell=0  "Inner diameter of the empty shell-side flow area, if an annulus"
    annotation(Dialog(tab="Shell Side",group="Inputs"));
  input SI.Diameter D_o_shell=0.5*(perimeterEmpty_shell/pi + 4*crossAreaEmpty_shell/perimeterEmpty_shell)  "Outer diameter of the empty shell-side flow area"
    annotation(Dialog(tab="Shell Side",group="Inputs"));
  input SI.Area crossAreaEmpty_shell = 0.25*pi*(D_o_shell^2-D_i_shell^2) "Cross-sectional area of an empty shell (i.e., no tubes)"
    annotation(Dialog(tab="Shell Side",group="Inputs"));
  input SI.Length perimeterEmpty_shell = pi*(D_o_shell+D_i_shell) "Wetted perimeter of an empty shell (i.e., no tubes)"
    annotation(Dialog(tab="Shell Side",group="Inputs"));
  extends StraightPipeHX(
  surfaceArea_shell={if i ==1 then pi*D_o_tube*length_tube*nTubes else 0 for i in 1:nSurfaces_shell},
  final dimension_shell = 4*crossAreaNew_shell/perimeterNew_shell,
  final crossArea_shell=crossAreaNew_shell,
  final perimeter_shell=perimeterNew_shell);
  // Translate input parameters to best estimate of dimensions for closure models (i.e., flow and heat transfer models)
protected
  SItf.NonDim lengthRatio = length_tube/length_shell "Ratio of tube length to shell length";
  SI.Area crossAreaModded_tube = 0.25*pi*D_o_tube^2*nTubes*lengthRatio "Estimate of cross sectional area of tubes (exact if tubes are circular) with an unequal shell-tube length factor correction";
  SI.Length perimeterModded_tube = pi*D_o_tube*nTubes*lengthRatio "Wetted perimeter of tubes in shell with an unequal shell-tube length factor correction";
  SI.Area crossAreaNew_shell = crossAreaEmpty_shell-crossAreaModded_tube "Cross-sectional flow area of shell";
  SI.Length perimeterNew_shell = perimeterEmpty_shell + perimeterModded_tube "Wetted perimeter of shell";
equation
  assert(crossAreaNew_shell > 0, "Cross flow area of tubes is greater than the area of the empty shell");
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Round tubes in a shell. The flow area and wetted perimeter of the shell side follow from the empty shell and the tubes in it.</p>
<h4>Assumptions and limits</h4>
<ul>
<li>The flow area of the shell side is that along the tubes, not across them. For a shell with baffles choose the flow and heat transfer models <code>BaffledShell_BellDelaware</code>, which have their own areas.</li>
</ul>
<h4>Use</h4>
<ul>
<li><code>D_o_shell</code> is the inner diameter of the shell. <code>D_i_shell</code> is 0 unless the tubes lie around a core.</li>
<li>Tubes longer than the shell are allowed. Their cross section and perimeter are scaled by <code>length_tube/length_shell</code>.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Fluid/ClosureRelations/Geometry/Models/DistributedVolume_1D/HeatExchanger/ShellAndTubeHX.html\">Shape of a heat exchanger</a> (web page).</p>
</html>"));
end ShellAndTubeHX;
