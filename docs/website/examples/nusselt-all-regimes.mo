model TubeFromRest "Water in a smooth tube, 0.2 m behind the start of heating, while the flow rises"
  package Medium = Modelica.Media.Water.StandardWater;
  parameter Modelica.Units.SI.Length D=0.02 "Diameter";
  Medium.ThermodynamicState state=Medium.setState_pT(2e5, 300);
  Modelica.Units.SI.MassFlowRate m_flow=0.3*time "From 0 to 0.3 kg/s";
  Modelica.Units.SI.ReynoldsNumber Re=4*abs(m_flow)/(Modelica.Constants.pi*D*Medium.dynamicViscosity(state));
  Modelica.Units.SI.NusseltNumber Nu=
    TRANSFORM.HeatAndMassTransfer.ClosureRelations.HeatTransfer.Functions.SinglePhase.InternalFlow.Nu_Overall_Local_Developed_Circular(
      Re=Re, Pr=Medium.prandtlNumber(state), x=0.2, dimension=D, roughness=1.5e-6);
  Modelica.Units.SI.CoefficientOfHeatTransfer alpha=Nu*Medium.thermalConductivity(state)/D;
  annotation (experiment(StopTime=1));
end TubeFromRest;
