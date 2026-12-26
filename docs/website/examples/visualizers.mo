model HeatedRod "Rod that warms up, with displays for the diagram"
  import Modelica.Units.SI;
  package V = TRANSFORM.Utilities.Visualizers;
  parameter Real z[5] = {0,0.25,0.5,0.75,1} "Positions along the rod in m";
  SI.Temperature T[5](each start=300, each fixed=true) "Temperatures";
  V.DynamicGraph graph(
    y_var=T[3], y_name="T in the middle", Unit="[K]",
    y_min=300, y_max=400, t_end=100, dt=5, tau=0);
  V.Outputs.Bar bar(hideConnector=true, input_Value=T[3], min=300, max=400);
  V.displayReal display(val=T[3] - 273.15, precision=1, unitLabel="degC");
  V.Outputs.SpatialPlot profile(x=z, y=T, minY=300, maxY=400);
  V.IconColorMap color(val=T[3], val_min=300, val_max=400, showColors=true);

equation
  der(T) = (300 .+ 80*sin(Modelica.Constants.pi*z) - T)/20;
  annotation (experiment(StopTime=100, Tolerance=1e-6));
end HeatedRod;
