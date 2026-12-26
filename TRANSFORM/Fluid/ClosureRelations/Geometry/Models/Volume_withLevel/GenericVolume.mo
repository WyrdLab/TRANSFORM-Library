within TRANSFORM.Fluid.ClosureRelations.Geometry.Models.Volume_withLevel;
partial model GenericVolume "Base vessel model with liquid level"
//   Real Region "Liquid-Vapor surface location region identifier";
//   SI.Area crossArea_liquid "Average liquid cross sectional area";
//   SI.Area crossArea_vapor "Average vapor cross sectional area";
  input SI.Volume V_liquid "Liquid volume" annotation (Dialog(tab="Internal Interface",group="Inputs"));
  SI.Volume V "Total volume";
  SI.Volume V_wall "Wall volume";
  parameter SI.Length level_0(min=0) = 0 "Level at which level_meas is zero" annotation(Dialog(group="Parameters: Zero-level control"));
  parameter SI.Length level_meas_min "Minimum of level_meas, 0 % in level_meas_percentage" annotation(Dialog(group="Parameters: Zero-level control"));
  parameter SI.Length level_meas_max "Maximum of level_meas, 100 % in level_meas_percentage" annotation(Dialog(group="Parameters: Zero-level control"));
  SI.Length level "Liquid level above the vessel bottom";
  SI.Length level_meas = level - level_0 "Measured fluid level (level - level_0)";
  SItf.NonDim level_meas_percentage = 100*(level_meas - level_meas_min)/(level_meas_max - level_meas_min) "Percentage full based on max/min level";
  SI.Area surfaceArea_WL "Wall-Liquid surface area";
  SI.Area surfaceArea_VL "Vapor-Liquid interfacial area";
  SI.Area surfaceArea "Internal wall transfer area";
  SI.Area surfaceArea_outer "Outer wall transfer area";
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-100,-100},{100,100}}, fileName="modelica://TRANSFORM/Resources/Images/Icons/Geometry_genericVolume.jpg")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Base of the vessels with a liquid level: from the liquid volume, a class that extends this one finds the level and the surfaces that the liquid shares with the wall and the vapor.</p>
<h4>Use</h4>
<ul>
<li>A class that extends this one gives the relation between <code>V_liquid</code> and <code>level</code>, the volumes <code>V</code> and <code>V_wall</code>, and all the surface areas.</li>
<li><code>level</code> is counted from the bottom of the vessel, <code>level_meas</code> from <code>level_0</code>.</li>
</ul>
</html>"));
end GenericVolume;
