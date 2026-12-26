model GasProperties "Helium-xenon of 40 g/mol at 20 bar and 900 K"
  package Gas = TRANSFORM.Media.IdealGases.MixtureGases.HeXe (
    reference_X={0.0718,0.9282}) "Mass fractions of helium and xenon";
  Gas.ThermodynamicState state=Gas.setState_pTX(20e5, 900);
  Modelica.Units.SI.MolarMass M=Gas.molarMass(state);
  Modelica.Units.SI.Density d=Gas.density(state);
  Modelica.Units.SI.SpecificHeatCapacity cp=Gas.specificHeatCapacityCp(state);
  Modelica.Units.SI.ThermalConductivity lambda=Gas.thermalConductivity(state);
  Modelica.Units.SI.DynamicViscosity eta=Gas.dynamicViscosity(state);
  Real Pr=eta*cp/lambda "Prandtl number";
end GasProperties;
