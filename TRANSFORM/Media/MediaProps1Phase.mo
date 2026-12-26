within TRANSFORM.Media;
record MediaProps1Phase "Properties of a fluid as a record, without equations"

  replaceable package Medium = Modelica.Media.Water.StandardWater constrainedby Modelica.Media.Interfaces.PartialMedium
                                            "Medium in the component"
    annotation (choicesAllMatching=true, Dialog(tab="Internal Interface"));

  //Medium.ThermodynamicState state "Medium state"; //<-causes error as does not update state variables
  SI.SpecificEnthalpy h "Fluid specific enthalpy";
  SI.Density d "Fluid density";
  SI.Temperature T "Fluid temperature";
  SI.Pressure p "Fluid pressure";
  Medium.DynamicViscosity mu "Dynamic viscosity";
  Medium.ThermalConductivity lambda "Thermal conductivity";
  Medium.SpecificHeatCapacity cp "Specific heat capacity";

  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Record with the quantities of <a href=\"modelica://TRANSFORM.Media.BaseProperties1Phase\">BaseProperties1Phase</a>, for a model that passes them on to another one. It has no equations: the model that declares it must set every quantity.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/MediaProps1Phase.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"));
end MediaProps1Phase;
