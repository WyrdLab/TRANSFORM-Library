model FrictionOverTransition "Friction factor from laminar to turbulent flow, and a flow that turns around"
  Real Re=1000 + 4300*time "Reynolds number";
  Real f_lam=64/Re "Laminar";
  Real f_turb=0.3164/Re^0.25 "Turbulent, smooth pipe";
  Real f=TRANSFORM.Math.spliceTanh(
    pos=f_turb, neg=f_lam,
    x=Re - 3150, deltax=850) "Change between 2300 and 4000";

  Modelica.Units.SI.PressureDifference dp=1e4*(1 - 2*time) "From 0.1 to -0.1 bar";
  Real m_flow=0.02*TRANSFORM.Math.regRoot_cinterp(dp, deltax=100) "Flow [kg/s], with a finite slope at zero";
  annotation (experiment(StopTime=1));
end FrictionOverTransition;
