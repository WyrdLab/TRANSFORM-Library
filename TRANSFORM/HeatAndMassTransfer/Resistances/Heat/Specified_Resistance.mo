within TRANSFORM.HeatAndMassTransfer.Resistances.Heat;
model Specified_Resistance "Specified thermal resistance model"
  extends BaseClasses.PartialResistance;
  input SI.ThermalResistance R_val "Thermal resistance" annotation(Dialog(group="Inputs"));
equation
  R = R_val;
  annotation (defaultComponentName="generic",
        Icon(coordinateSystem(preserveAspectRatio=false), graphics={Text(
          extent={{-30,-50},{30,-70}},
          textColor={0,0,0},
          textString="Set R")}),
        Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Thermal resistance given by the user, in K/W for the whole area. It can change during the run.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Resistances/Heat/Specified_Resistance.html\">Conduction and contact resistances</a> (web page).</p>
</html>"));
end Specified_Resistance;
