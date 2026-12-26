model FuelAndXenon "Use of U-235 and build-up of xenon in a small reactor in 30 days"
  import RK = TRANSFORM.Nuclear.ReactorKinetics;
  parameter Modelica.Units.SI.Mass m0=5 "U-235 at the start";
  parameter Real N0=m0/0.23504393*Modelica.Constants.N_A "Atoms of U-235 at the start";
  Modelica.Units.SI.Mass used=(N0 - kinetics.reactivity.mCs[4])/N0*m0 "U-235 used";
  Real pcm=1e5*kinetics.reactivity.rhos[3] "Reactivity of Xe-135 in pcm";
  RK.SparseMatrix.PointKinetics_L1_powerBased_sparseMatrix kinetics(
    Q_nominal=10e6,
    specifyPower=true,
    energyDynamics=TRANSFORM.Types.Dynamics.FixedInitial,
    redeclare model Reactivity =
        RK.SparseMatrix.Reactivity.Isotopes.Lumped.Isotopes_sparseMatrix (
        redeclare record Data = RK.SparseMatrix.Data.Isotopes.Isotopes_TeIXeU,
        traceDynamics=Modelica.Fluid.Types.Dynamics.FixedInitial,
        mCs_start={0,0,0,N0}));
  annotation(experiment(StopTime=2592000, Interval=3600, Tolerance=1e-6));
end FuelAndXenon;
