model FluxInCylinder "Neutron flux over the radius of a bare cylindrical core"
  import Modelica.Units.SI;
  parameter SI.Length R=1.5 "Radius at which the flux is zero";
  constant Real j01=2.4048256 "First zero of J_0";
  SI.Length r=R*time "Radius, from the center to R";
  Real flux=TRANSFORM.Math.besselJ(0, j01*r/R) "Flux over the flux in the center";
  Real mean=2*TRANSFORM.Math.besselJ(1, j01)/j01 "Mean over the cross section";
  Real peak=1/mean "Highest over mean flux";
  annotation (experiment(StopTime=1));
end FluxInCylinder;
