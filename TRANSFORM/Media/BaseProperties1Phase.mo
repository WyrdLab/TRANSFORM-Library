within TRANSFORM.Media;
model BaseProperties1Phase "Properties of a fluid from its state"
   replaceable package Medium = Modelica.Media.Air.MoistAir
    constrainedby Modelica.Media.Interfaces.PartialMedium
                                                     "Medium in component"
    annotation(choicesAllMatching=true);
  input Medium.ThermodynamicState state "Medium state" annotation(Dialog(group="Inputs"));

//   extends MediaProps;

   SI.SpecificEnthalpy h "Fluid specific enthalpy";
   SI.Density d "Fluid density";
   SI.Temperature T "Fluid temperature";
   SI.Pressure p "Fluid pressure";
   Medium.DynamicViscosity mu "Dynamic viscosity";
   Medium.ThermalConductivity lambda "Thermal conductivity";
   Medium.SpecificHeatCapacity cp "Specific heat capacity";
equation
     h = Medium.specificEnthalpy(state);
     d = Medium.density(state);
     T = Medium.temperature(state);
     p = Medium.pressure(state);
     mu=Medium.dynamicViscosity(state);
     lambda=Medium.thermalConductivity(state);
     cp=Medium.specificHeatCapacityCp(state);
  annotation (defaultComponentName="mediaProps",
    Documentation(info="<html>
<p>Properties of a fluid from its state, collected in one place for models that need several of them, such as heat transfer and friction correlations. For the saturated states of a fluid that boils or condenses, use <a href=\"modelica://TRANSFORM.Media.BaseProperties2Phase\">BaseProperties2Phase</a>.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Media/BaseProperties1Phase.html\">Building blocks for media, and lithium</a> (web page).</p>
</html>"),
    Icon(coordinateSystem(preserveAspectRatio=false), graphics={Ellipse(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,0},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid), Text(
          extent={{-48,20},{46,-12}},
          textColor={0,0,0},
          textString="%name")}),                       Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end BaseProperties1Phase;
