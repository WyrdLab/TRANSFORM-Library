within TRANSFORM.HeatAndMassTransfer.FinEfficiency;
model StraightParabolic "Parabolic straight fin efficiency model"
  extends TRANSFORM.HeatAndMassTransfer.FinEfficiency.BaseClasses.PartialFinEfficiency;
  parameter Boolean use_NonDimensional = false "= true to set mL, false to compute it from the inputs";
  input SI.CoefficientOfHeatTransfer alpha=-1 "Average heat transfer coefficient, has to be given unless use_NonDimensional" annotation(Dialog(group="Inputs",enable=not use_NonDimensional));
  input SI.ThermalConductivity lambda=-1 "Thermal conductivity, has to be given unless use_NonDimensional" annotation(Dialog(group="Inputs",enable=not use_NonDimensional));
  input SI.Length th "Fin thickness at the base" annotation(Dialog(group="Inputs"));
  input SI.Length L "Fin length" annotation(Dialog(group="Inputs"));
  input SI.Length W "Fin width along the wall" annotation(Dialog(group="Inputs"));
  input SItf.NonDim mL = noEvent(if alpha >= -1e-6 and lambda > 0 then sqrt(abs(2*alpha/(lambda*th)))*L else -1) "Non-dimensional fin parameter" annotation(Dialog(group="Inputs",enable=use_NonDimensional));
  SItf.NonDim c1 = sqrt(1+(th/L)^2) "Factor in the surface area";
  SI.Area surfaceArea=W*(c1*L + L^2/th*log(th/L + c1)) "Fin surface area that eta refers to";
equation
  assert(mL >= -1e-6, "alpha and lambda have to be given, or mL with use_NonDimensional = true");
  eta = 2/(sqrt(4*(mL)^2+1)+1);
  annotation (defaultComponentName="finEfficiency",Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-100,-100},{100,100}}, fileName=
              "modelica://TRANSFORM/Resources/Images/Icons/StraightParabolic.jpg")}),
                                                                 Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Efficiency of a straight fin on a flat wall that narrows to a sharp edge with hollow sides: at the distance <code>x</code> from the wall it is <code>th*(1 - x/L)^2</code> thick. <code>StraightRectangular</code> is the fin of constant thickness.</p>
<h4>Equations</h4>
<pre>eta = 2/(sqrt(4*mL^2 + 1) + 1)
mL = sqrt(2*alpha/(lambda*th))*L
surfaceArea = W*(c1*L + L^2/th*ln(th/L + c1))
c1 = sqrt(1 + (th/L)^2)</pre>
<h4>Assumptions and limits</h4>
<ul>
<li>The temperature is uniform over each cross section, which holds for a thin fin with <code>alpha*th/lambda</code> much smaller than 1.</li>
<li>The narrow side edges are not in <code>surfaceArea</code>.</li>
</ul>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/HeatAndMassTransfer/FinEfficiency/StraightParabolic.html\">Fins and their efficiency</a> (web page).</p>
</html>"));
end StraightParabolic;
