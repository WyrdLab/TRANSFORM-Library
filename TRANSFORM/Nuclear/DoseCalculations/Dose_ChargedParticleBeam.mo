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
<p>Dose in a thin layer of tissue that a parallel beam of charged particles crosses:</p>
<pre>der(D) = -dE_dx*phi/d</pre>
<p>with the energy change per path length <code>dE_dx</code>, the particles per area and time <code>phi</code> and the density <code>d</code>.</p>
<h4>Assumptions and limits</h4>
<p>The particles cross the whole tissue with the same <code>dE_dx</code>, so apply it to layers much thinner than the range of the particles.</p>
<h4>Use</h4>
<p>Give <code>dE_dx</code> as a negative number, the energy change of a particle along its path; a positive value stops the run with a message. It is the value per length, not per mass, as the model divides by the density.</p>
<p>Equations, use, example and checks: <a href=\"https://wyrdlab.github.io/TRANSFORM-Library/Nuclear/DoseCalculations/Dose_ChargedParticleBeam.html\">Absorbed dose from a source, an emitter in tissue or a beam</a> (web page).</p>
</html>"));
end Dose_ChargedParticleBeam;
