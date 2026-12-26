model PipeFriction "Friction of water at 20 degC in a steel pipe of 25 mm and 10 m"
  import F = TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.TubesAndConduits.SinglePhase;
  parameter Modelica.Units.SI.Length D=0.025 "Diameter";
  parameter Modelica.Units.SI.Length length=10 "Length";
  parameter Modelica.Units.SI.Length roughness=2.5e-5 "Roughness";
  parameter Modelica.Units.SI.Density rho=998.2 "Density";
  parameter Modelica.Units.SI.DynamicViscosity mu=1.002e-3 "Viscosity";

  Modelica.Units.SI.MassFlowRate m_flow=0.5*time "Rises from 0 to 0.5 kg/s";
  Modelica.Units.SI.ReynoldsNumber Re=4*m_flow/(Modelica.Constants.pi*D*mu);
  Modelica.Units.SI.PressureDifference dp=F.fRe2_SinglePhase_2Region(
    Re=Re, dimension=D, roughness=roughness, Re_center=3150, Re_width=850)
    *length*mu^2/(2*rho*D^3) "From rest to turbulent flow";
  Modelica.Units.SI.PressureDifference dp_Serghides=
    F.fRe2_Turbulent_Local_Developed_Serghides(Re, D, roughness)
    *length*mu^2/(2*rho*D^3) "For turbulent flow only";
  annotation (experiment(StopTime=1));
end PipeFriction;
