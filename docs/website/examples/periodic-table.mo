model MoltenSaltMasses "Molar masses of a molten salt and of a fuel"
  import Modelica.Units.SI;
  import P = TRANSFORM.PeriodicTable;
  parameter SI.MolarMass M_salt = P.CalculateMolarMass_MoleFractionBased(
    chemicalFormula={"LiF","BeF2"}, x_i={2/3,1/3}) "Two LiF for each BeF2";
  parameter SI.MolarMass M_formula = P.CalculateMolarMass("Li2BeF4")
    "The same salt as one formula with three moles of its parts";
  parameter SI.MolarMass M_UO2 = P.CalculateMolarMass("UO2");
  parameter SI.MassFraction w_U = P.Elements.U.MM/M_UO2
    "Mass of uranium over mass of uranium dioxide";
  Real ratio = M_formula/M_salt "Three, by hand";
  annotation (experiment(StopTime=1));
end MoltenSaltMasses;
