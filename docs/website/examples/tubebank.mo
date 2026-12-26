model MyTubeBank "Air at 1 bar and 300 K across 8 rows of staggered tubes"
  package Medium = Modelica.Media.Air.DryAirNasa;
  import Nu_bank =
    TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.ExternalFlow.Nu_Grimison_FlowAcrossTubeBanks;
  parameter Modelica.Units.SI.Length D=0.02 "Tube diameter";
  parameter Modelica.Units.SI.Velocity v=5 "Velocity in front of the bank";

  Medium.ThermodynamicState state=Medium.setState_pT(1e5, 300);
  Modelica.Units.SI.ReynoldsNumber Re=Medium.density(state)*v*D/Medium.dynamicViscosity(state);
  Modelica.Units.SI.PrandtlNumber Pr=Medium.prandtlNumber(state);
  Modelica.Units.SI.NusseltNumber Nu=Nu_bank(
    Re=Re, Pr=Pr, D=D, S_T=1.5*D, S_L=1.25*D, nRows=8, tubesAligned=false);
  Modelica.Units.SI.CoefficientOfHeatTransfer alpha=Nu*Medium.thermalConductivity(state)/D;
end MyTubeBank;
