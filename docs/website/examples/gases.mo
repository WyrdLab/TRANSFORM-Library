model GasProperties "Helium-xenon of 40 g/mol at 20 bar and 900 K"
  import Modelica.Media.IdealGases.Common.SingleGasesData;
  parameter Modelica.Units.SI.MolarMass M=0.040 "Molar mass wanted";
  final parameter Real X_He=SingleGasesData.He.MM/M*(SingleGasesData.Xe.MM - M)
      /(SingleGasesData.Xe.MM - SingleGasesData.He.MM) "Mass fraction of helium";
  package Gas = TRANSFORM.Media.IdealGases.MixtureGases.HeXe (fixedX=false);
  Gas.ThermodynamicState state=Gas.setState_pTX(20e5, 900, {X_He,1 - X_He});
  Modelica.Units.SI.Density d=Gas.density(state);
  Modelica.Units.SI.SpecificHeatCapacity cp=Gas.specificHeatCapacityCp(state);
  Modelica.Units.SI.ThermalConductivity lambda=Gas.thermalConductivity(state);
  Modelica.Units.SI.DynamicViscosity eta=Gas.dynamicViscosity(state);
  Real Pr=eta*cp/lambda "Prandtl number";
end GasProperties;
