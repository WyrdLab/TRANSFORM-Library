within TRANSFORM.Fluid.ClosureRelations.PressureLoss.Models.DistributedPipe_1D;
partial model PartialTwoPhase "Base pipe flow model for two-phase media"
  extends PartialMomentumBalance(
      ds_slip=y_ds_slip,
      us_slip=y_us_slip,
      redeclare replaceable package Medium =
        Modelica.Media.Water.StandardWater
      constrainedby Modelica.Media.Interfaces.PartialTwoPhaseMedium);
  replaceable model VoidFraction =
      TRANSFORM.Fluid.ClosureRelations.VoidFraction.Homogeneous_wSlipVelocity constrainedby
    TRANSFORM.Fluid.ClosureRelations.VoidFraction.PartialVoidFraction
    "Void fraction, for the density of the mixture" annotation (choicesAllMatching=true);
  TRANSFORM.Media.BaseProperties2Phase mediaProps[nFM + 1](redeclare package Medium =
               Medium, state=states,
    redeclare model VoidFraction = VoidFraction)
                                     "Bulk fluid properties"
    annotation (Placement(transformation(extent={{-100,-100},{-80,-80}})));
  SI.DynamicViscosity mus_mix[nFM + 1]=
      TRANSFORM.Fluid.ClosureRelations.PressureLoss.Functions.Utilities.homogeneousViscosity(
      mediaProps.x_abs,
      mediaProps.mu_lsat,
      mediaProps.mu_vsat,
      mediaProps.mu) "Viscosity for friction, homogeneous mixture";
//   TRANSFORM.Media.BaseProperties2Phase[nFM+1] mediums_film(redeclare package
//       Medium =
//         Medium, state=states_film) "Film fluid properties"
//     annotation (Placement(transformation(extent={{-80,-100},{-60,-80}})));
  TRANSFORM.Fluid.ClosureRelations.VoidFraction.HeldFluid heldFluid(
    redeclare final package Medium = Medium,
    redeclare final model VoidFraction = VoidFraction,
    final n=nHeld,
    final ps=ps_held,
    final hs=hs_held,
    final ds=ds_held) if nHeld > 0 "Mass and energy held in the volumes with slip"
    annotation (Placement(transformation(extent={{-70,-100},{-50,-80}})));
protected
  Modelica.Blocks.Interfaces.RealOutput y_ds_slip[nHeld] "From heldFluid, which is there only if nHeld > 0";
  Modelica.Blocks.Interfaces.RealOutput y_us_slip[nHeld] "From heldFluid, which is there only if nHeld > 0";
equation
  connect(heldFluid.ds_slip, y_ds_slip);
  connect(heldFluid.us_slip, y_us_slip);
  // At any time and position, as the slip ratio can depend on both; noEvent: a warning must not cost events
  assert(nHeld > 0 or noEvent(max({abs(mediaProps[i].voidFraction.S - 1) for i in 1:nFM + 1}) < 1e-6), "The slip ratio of the void model is not 1: friction and static head use it,
but the volumes of the pipe hold the mass of a mixture without slip. Set use_slipMass = true in the pipe (Advanced tab),
or use_slipMass_shell or use_slipMass_tube in a heat exchanger.", AssertionLevel.warning);
  for i in 1:nFM loop
    Res[i] =0.5 .* (dimensions[i] + dimensions[i + 1]) .* abs(m_flows[i]) ./ (
      0.25*(crossAreas[i] + crossAreas[i + 1]) .* (mus_mix[i] +
      mus_mix[i + 1]));
    //Res_film[i] = 0.5.*(dimensions[i] + dimensions[i+1]).*abs(m_flows[i])./(0.25*(crossAreas[i]+crossAreas[i+1]).*(mediums_film[i].mu+mediums_film[i+1].mu));
  end for;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false)), Diagram(
        coordinateSystem(preserveAspectRatio=false)));
end PartialTwoPhase;
