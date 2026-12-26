model LevelInSphere "Level in a spherical tank from the volume of the liquid"
  import Modelica.Units.SI;
  constant Real pi=Modelica.Constants.pi;
  parameter SI.Length R=2 "Radius of the tank";
  SI.Volume V=(0.25 + 0.5*time)*4/3*pi*R^3 "Liquid, from 25 % to 75 % of the tank";
  SI.Length level=TRANSFORM.Math.cubicRoots_SingleReal(
    a=1, b=-3*R, c=0, d=3*V/pi,
    u_min=0, u_max=2*R) "Root of V = pi*level^2*(3*R - level)/3 inside the tank";
  annotation (experiment(StopTime=1));
end LevelInSphere;
