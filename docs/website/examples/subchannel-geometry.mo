model RodBundle "Box with 17 x 17 rods, as one bundle and as a sum of channels"
  import TRANSFORM.Nuclear.ClosureRelations.Geometry.Models.CoreSubchannels;
  parameter Modelica.Units.SI.Length p=0.0126 "Pitch";
  parameter Modelica.Units.SI.Length g=0.0068 "Center of the outer rods to the wall";
  parameter Modelica.Units.SI.Length r=0.00475 "Outer radius of the rods";
  CoreSubchannels.Assembly bundle(assemblyType="Square", width_FtoF_inner=16*p + 2*g,
    nPins=289, rs_outer={r}, length=3.7);
  CoreSubchannels.SquareSubChannel center(channelType="Center", pitch=p, rs_outer={r});
  CoreSubchannels.SquareSubChannel edge(channelType="Edge", pitch=p, gap_PW=g, rs_outer={r});
  CoreSubchannels.SquareSubChannel corner(channelType="Corner", pitch=p, gap_PW=g, rs_outer={r});
  Modelica.Units.SI.Area A_sum=256*center.crossArea + 64*edge.crossArea + 4*corner.crossArea;
  annotation (experiment(StopTime=1));
end RodBundle;
