model HeaterInUSUnits "Heater whose data are given in US units"
  import Modelica.Units.SI;
  import C = TRANSFORM.Units.Conversions.Functions;
  parameter SI.MassFlowRate m_flow = C.MassFlowRate_kg_s.from_klbm_hr(100);
  parameter SI.SpecificHeatCapacity cp =
    C.SpecificHeatAndEntropy_J_kgK.from_btu_lbdegF(1);
  parameter SI.Temperature T_in = C.Temperature_K.from_degF(100);
  parameter SI.TemperatureDifference dT =
    C.TemperatureDifference_dK.from_degForR_diff(20) "Rise of temperature";
  SI.Temperature T_out = T_in + dT;
  SI.Power Q_flow = m_flow*cp*dT "Heat flow rate";
  Real Q_btu_hr = C.Power_W.to_btu_hr(Q_flow) "The same in Btu/h";
  TRANSFORM.Units.Conversions.Models.Conversion T_degF(
    use_port=false, val=T_out,
    redeclare function convert = C.Temperature_K.to_degF);
  annotation (experiment(StopTime=1));
end HeaterInUSUnits;
