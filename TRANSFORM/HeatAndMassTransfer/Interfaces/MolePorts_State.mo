within TRANSFORM.HeatAndMassTransfer.Interfaces;
connector MolePorts_State
  "Mole port array that sets C; add its size after dragging"
  extends MolePort;
  annotation (Documentation(info="<html>
<p>Array form of <a href=\"modelica://TRANSFORM.HeatAndMassTransfer.Interfaces.MolePort_State\">MolePort_State</a>, with a tall icon that gives room for several connections.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/Interfaces/MolePorts_State.html\">Connectors</a> (web page).</p>
</html>"),
    defaultComponentName="molePorts_b",
       Icon(coordinateSystem(
        preserveAspectRatio=false,
        extent={{-50,-200},{50,200}}), graphics={
        Rectangle(
          extent={{-21,20},{21,-20}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          origin={0,-1},
          rotation=90),
        Rectangle(
          extent={{-200,50},{200,-50}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid,
          origin={0,0},
          rotation=90),
        Rectangle(
          extent={{-40,-80},{40,-160}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-40,40},{40,-40}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-40,160},{40,80}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}),
    Diagram(coordinateSystem(preserveAspectRatio=false,extent={{-50,-200},{50,200}}), graphics={
        Text(extent={{-75,130},{75,100}}, textString="%name"),
        Rectangle(extent={{25,-100},{-25,100}}, lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-20,80},{20,40}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-20,20},{20,-20}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid),
        Rectangle(
          extent={{-20,-40},{20,-80}},
          lineColor={0,140,72},
          fillColor={255,255,255},
          fillPattern=FillPattern.Solid)}));
end MolePorts_State;
