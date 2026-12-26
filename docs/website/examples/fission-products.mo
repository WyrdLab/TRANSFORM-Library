model XenonAfterPowerChange "Xenon in the fuel after the power of a reactor falls to one half"
  parameter Modelica.Units.SI.Power Q0=3e9 "Fission power before the change";
  Modelica.Units.SI.Power Q=if time < 3600 then Q0 else 0.5*Q0 "Fission power";
  Real pcm=1e5*xenon.rhos[3] "Reactivity of Xe-135 in pcm";
  TRANSFORM.Nuclear.ReactorKinetics.Reactivity.FissionProducts xenon(
    redeclare record Data =
        TRANSFORM.Nuclear.ReactorKinetics.Data.FissionProducts.fissionProducts_TeIXe_U235,
    Q_fission=Q,
    Q_fission_start=Q0,
    V_start=10,
    SigmaF_start=30,
    traceDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial);
  annotation(experiment(StopTime=259200, Interval=600, Tolerance=1e-6));
end XenonAfterPowerChange;
