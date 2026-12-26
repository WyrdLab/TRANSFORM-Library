model CoefficientFromPoints "Heat transfer coefficient from five points over the mass flow rate"
  parameter Real m_data[5]={0,1,2,4,6} "Mass flow rate [kg/s]";
  parameter Real alpha_data[5]={200,900,1500,2400,3000} "Heat transfer coefficient [W/(m2.K)]";
  final parameter Real d[5]=TRANSFORM.Math.splineDerivatives(m_data, alpha_data)
    "Slopes, calculated once";
  Real m_flow=time "From 0 to 8 kg/s";
  Real alpha=TRANSFORM.Math.cspline(m_flow, m_data, alpha_data, d) "Smooth curve";
  Real alpha_line=TRANSFORM.Math.interpolate_wLimit(m_data, alpha_data, m_flow, useBound=true)
    "Straight lines, constant outside";
  annotation (experiment(StopTime=8));
end CoefficientFromPoints;
