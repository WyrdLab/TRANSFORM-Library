within TRANSFORM.Fluid.ClosureRelations.InternalTraceGeneration.Models.DistributedVolume_Trace_1D;
partial model PartialInternalTraceGeneration "Base model of trace substance generation in the fluid"
  replaceable package Medium = Modelica.Media.Water.StandardWater
    constrainedby Modelica.Media.Interfaces.PartialMedium "Medium properties"
    annotation (choicesAllMatching=true, Dialog(tab="Internal Interface"));
  parameter Integer nV(min=1) = 1 "# of discrete volumes"
    annotation (Dialog(tab="Internal Interface"));
  input Medium.ThermodynamicState[nV] states "Volume thermodynamic state"
    annotation (Dialog(tab="Internal Interface", group="Inputs"));
  input SItf.ExtraProperty Cs[nV,Medium.nC] "Trace substance mass-specific value in each volume"
    annotation (Dialog(group="Inputs", tab="Internal Interface"));
  input SI.Volume Vs[nV]
    "Fluid volumes, all parallel pipes together"
    annotation (Dialog(tab="Internal Interface", group="Inputs"));
  input SI.Diameter dimensions[nV]
    "Characteristic dimension (e.g. hydraulic diameter)"
    annotation (Dialog(tab="Internal Interface", group="Inputs"));
  input SI.Area crossAreas[nV] "Flow cross section of each volume, all parallel pipes together"
    annotation (Dialog(tab="Internal Interface", group="Inputs"));
  input SI.Length dlengths[nV]
    "Flow length of each volume"
    annotation (Dialog(tab="Internal Interface", group="Inputs"));
  // Variables defined by model
  output SItf.ExtraPropertyFlowRate mC_flows[nV,Medium.nC] "Generation rate in each volume, all parallel pipes together"
    annotation (Dialog(
      group="Outputs",
      tab="Internal Interface",
      enable=false));
  annotation (Icon(coordinateSystem(preserveAspectRatio=false), graphics={
          Bitmap(extent={{-120,-100},{120,100}}, fileName="modelica://TRANSFORM/Resources/Images/Icons/ClosureModel_Ngen.jpg")}),
      Diagram(coordinateSystem(preserveAspectRatio=false)),
    Documentation(info="<html>
<p>Base of the models of trace substances that form in the fluid, the choices for <code>InternalTraceGen</code> of a pipe. For a formula of your own, extend this model and give <code>mC_flows[i,j]</code>, the amount of substance <code>j</code> that forms in volume <code>i</code> per second. The states, concentrations, volumes and lengths of the volumes are inputs that the pipe sets. <code>Vs</code>, <code>crossAreas</code> and <code>mC_flows</code> are those of all parallel pipes together.</p>
</html>"));
end PartialInternalTraceGeneration;
