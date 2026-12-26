model FrequencyTest "Gain of a first-order system at three frequencies"
  constant Real pi=Modelica.Constants.pi;
  TRANSFORM.Blocks.Noise.MFBS signal(
    period=100, amplitude=0.1, offset=1, bias=-0.5,
    weights={1,1,1}, harmonics={1,3,9}) "Levels 0.95 and 1.05";
  Real y(start=1, fixed=true) "Response, time constant 5 s";
  Real a[3](each start=0, each fixed=true) "Cosine part of the signal";
  Real c[3](each start=0, each fixed=true) "Cosine part of y";
  Real s[3](each start=0, each fixed=true) "Sine part of y";
  Real gain[3] "Correct at the end of the run";

equation
  5*der(y) = signal.y - y;
  for i in 1:3 loop
    der(a[i]) = if time < 100 then 0 else signal.y*cos(2*pi*signal.harmonics[i]*time/100);
    der(c[i]) = if time < 100 then 0 else y*cos(2*pi*signal.harmonics[i]*time/100);
    der(s[i]) = if time < 100 then 0 else y*sin(2*pi*signal.harmonics[i]*time/100);
    gain[i] = sqrt(c[i]^2 + s[i]^2)/max(abs(a[i]), 1e-3);
  end for;
  annotation (experiment(StopTime=200, Tolerance=1e-7));
end FrequencyTest;
