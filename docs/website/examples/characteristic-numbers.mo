model TubeWallNumbers "Characteristic numbers of water in a steel tube"
  import Modelica.Units.SI;
  import CN = TRANSFORM.Utilities.CharacteristicNumbers;
  parameter SI.Length D = 0.02 "Inner diameter of the tube";
  parameter SI.Length s = 0.002 "Thickness of the wall";
  parameter SI.ThermalConductivity lambda_w = 16 "Conductivity of the steel";
  parameter SI.DynamicViscosity mu = 8.5e-4 "Viscosity of the water";
  SI.MassFlowRate m_flow = 0.3 "Mass flow rate";
  SI.ReynoldsNumber Re = CN.ReynoldsNumber_m_flow(
    m_flow=m_flow, mu=mu, D=D, A=Modelica.Constants.pi*D^2/4);
  SI.PrandtlNumber Pr = CN.PrandtlNumber(mu=mu, cp=4180, lambda=0.61);
  SI.NusseltNumber Nu = 0.023*Re^0.8*Pr^0.4 "Dittus-Boelter, water is heated";
  SI.CoefficientOfHeatTransfer alpha = CN.HeatTransferCoeffient(
    Nu=Nu, D=D, lambda=0.61) "Conductivity of the water";
  CN.Models.BiotNumber biot(alpha=alpha, L=s, lambda=lambda_w);
  CN.Models.DiffusiveHeatTimeConstant conduction(
    L=s, d=7900, cp=500, lambda=lambda_w);
  annotation (experiment(StopTime=1));
end TubeWallNumbers;
