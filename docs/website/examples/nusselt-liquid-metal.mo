model SodiumBundle "Sodium along the rods of a triangular bundle"
  package Medium = TRANSFORM.Media.Fluids.Sodium.LinearSodium_pT;
  import F = TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.ExternalFlow.LiquidMetal;
  parameter Modelica.Units.SI.Length D=0.008 "Rod diameter";
  parameter Real PD=1.2 "Pitch over diameter";
  parameter Modelica.Units.SI.Length D_h=D*(2*sqrt(3)/Modelica.Constants.pi*PD^2 - 1) "Hydraulic diameter between the rods";
  parameter Modelica.Units.SI.Velocity v=5 "Velocity between the rods";
  Medium.ThermodynamicState state=Medium.setState_pT(2e5, 723.15);
  Modelica.Units.SI.ReynoldsNumber Re=Medium.density(state)*v*D_h/Medium.dynamicViscosity(state);
  Modelica.Units.SI.PrandtlNumber Pr=Medium.prandtlNumber(state);
  Modelica.Units.SI.NusseltNumber Nu[4]={F.Nu_Borishanskii(Re, Pr, PD),F.Nu_GraberRieger(Re, Pr, PD),
    F.Nu_FFTF(Re, Pr, PD),F.Nu_modifiedSchad(Re, Pr, PD)};
  Modelica.Units.SI.CoefficientOfHeatTransfer alpha=Nu[3]*Medium.thermalConductivity(state)/D_h;
end SodiumBundle;
