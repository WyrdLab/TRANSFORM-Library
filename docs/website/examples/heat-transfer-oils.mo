model OilHeater "Heat for 10 kg/s of Therminol 66 from 150 to 300 degC with three media"
  package Fixed = TRANSFORM.Media.Fluids.Therminol_66.LinearTherminol66_A_250C;
  package Shifted = Fixed (reference_T=498.15) "Heat capacity taken at 225 degC";
  package Table = TRANSFORM.Media.Fluids.Therminol_66.TableBasedTherminol66;
  parameter Modelica.Units.SI.MassFlowRate m_flow=10;
  parameter Modelica.Units.SI.Temperature T_in=423.15;
  parameter Modelica.Units.SI.Temperature T_out=573.15;
  Modelica.Units.SI.Power Q_fixed=m_flow*(
    Fixed.specificEnthalpy(Fixed.setState_pT(1e5, T_out)) -
    Fixed.specificEnthalpy(Fixed.setState_pT(1e5, T_in)));
  Modelica.Units.SI.Power Q_shifted=m_flow*(
    Shifted.specificEnthalpy(Shifted.setState_pT(1e5, T_out)) -
    Shifted.specificEnthalpy(Shifted.setState_pT(1e5, T_in)));
  Modelica.Units.SI.Power Q_table=m_flow*(
    Table.specificEnthalpy(Table.setState_pTX(1e5, T_out)) -
    Table.specificEnthalpy(Table.setState_pTX(1e5, T_in)));
end OilHeater;
