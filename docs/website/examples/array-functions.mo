model RodRings "Rod divided into four rings of equal volume"
  import Modelica.Units.SI;
  constant Real pi=Modelica.Constants.pi;
  parameter Integer n=4 "Number of rings";
  final parameter SI.Length r[n + 1]=TRANSFORM.Math.radialspace(0, 0.01, n + 1) "Radii of the borders";
  final parameter SI.Area A[n]=pi*TRANSFORM.Math.diff(r.^2) "Cross sections, all equal";
  parameter SI.Temperature T_start[n]=TRANSFORM.Math.linspace_1D(900, 600, n) "Center to surface";
  final parameter SI.Temperature T_mean=TRANSFORM.Math.mean(T_start) "Mean over the volume";
  parameter Real q[n](each unit="W/m3")={1.0e8,1.1e8,1.2e8,1.3e8} "Heat in each ring";
  Real Q[n](each unit="W/m")=TRANSFORM.Math.cumulativeSum(q.*A) "Heat inside each radius";
  annotation (experiment(StopTime=1));
end RodRings;
