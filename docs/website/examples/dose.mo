model DoseNearSource "A person works 2 m from a source of cesium-137 for 10 min, then at 5 m"
  constant Real MeV(unit="J")=1.602176634e-13;
  TRANSFORM.Nuclear.DoseCalculations.Dose_GammaPointSource dose(
    C=3.7e10,
    E=0.851*0.6617*MeV,
    mu_rho=0.00326,
    r=if time < 600 then 2 else 5,
    D(fixed=true)) "37 GBq; 0.851 photons of 0.6617 MeV per decay; tissue taken as water";
  Real D_mGy=1000*dose.D "Dose in mGy";
  annotation (experiment(StopTime=1200, Interval=10));
end DoseNearSource;
