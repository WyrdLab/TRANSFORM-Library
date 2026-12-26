model TritiumInSalt "Tritium made in 10 t of FLiBe salt in 20 years"
  import RK = TRANSFORM.Nuclear.ReactorKinetics;
  parameter Modelica.Units.SI.Mass m=10000 "Salt in the core, 2 LiF + BeF2";
  parameter Real x6=5e-5 "Atoms of Li-6 per atom of lithium";
  parameter Real nBe=m/0.099037*Modelica.Constants.N_A "Atoms of beryllium, half those of lithium";
  constant Real k=1e22 "Atoms per unit of the states below";
  Real n[4](each start=0, each fixed=true) "H-3, Te-135, I-135, Xe-135";
  Real nTR[4](start={2*nBe*x6,2*nBe*(1 - x6),nBe,0}/k, each fixed=true) "Li-6, Li-7, Be-9, He-6";
  Real gramsPerDay=sum(salt.mC_gens_H3)*86400*3.016/Modelica.Constants.N_A
    "Tritium from the salt";
  RK.Reactivity.FissionProducts_externalBalance_withTritium salt(
    redeclare record Data = RK.Data.FissionProducts.fissionProducts_H3TeIXe_U235,
    redeclare record Data_TR = RK.Data.Tritium.FLiBe,
    Q_fission=250e6,
    Vs={4},
    SigmaF_start=2,
    mCs={k*n},
    mCs_TR={k*nTR});
equation
  k*der(n) = salt.mC_gens[1, :];
  k*der(nTR) = salt.mC_gens_TR[1, :];
  annotation(experiment(StopTime=631152000, Interval=2629800, Tolerance=1e-8));
end TritiumInSalt;
