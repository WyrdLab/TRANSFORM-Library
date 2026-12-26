within TRANSFORM.Nuclear.DoseCalculations;
model Dose_ChargedParticleBeam "Dose model for a parallel beam of charged particles"
  input SI.Density d "Tissue density" annotation(Dialog(group="Inputs"));
  input SItf.NeutronFlux phi "Fluence rate of the parallel beam of equal-energy particles" annotation(Dialog(group="Inputs"));
  input SItf.StoppingPowerParticle dE_dx "Collisional energy change per path length, negative" annotation(Dialog(group="Inputs"));
  parameter SItf.Dose D_start = 0 "Initial dose" annotation(Dialog(tab="Initialization"));
  SItf.Dose D(start=D_start) "Accumulated dose";
equation
  assert(dE_dx <= 0, "dE_dx is the energy change of the particles along their path: give a stopping power with a minus sign");
  der(D) = -dE_dx*phi/d;
  annotation (defaultComponentName="dose",Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Give <code>dE_dx</code> as a negative number, the energy change of a particle along its path; a positive value stops the run with a message. It is the value per length, not per mass, as the model divides by the density. The particles keep their energy across the tissue, so apply it to layers much thinner than the range of the particles.</p>
</html>"));
end Dose_ChargedParticleBeam;
