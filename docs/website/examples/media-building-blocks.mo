package OwnLiquid "A liquid of your own and a check of its properties"
  package Brine "Liquid with constant heat capacity and a linear density"
    extends TRANSFORM.Media.Interfaces.Fluids.PartialLinearFluid(
      mediumName="Brine",
      constantJacobian=false,
      reference_p=1e5,
      reference_T=300,
      reference_d=1180,
      reference_h=0,
      reference_s=0,
      cp_const=3300,
      beta_const=4.5e-4,
      kappa_const=3.5e-10,
      MM_const=0.0215,
      T_default=300);
    redeclare function extends dynamicViscosity
    algorithm
      eta := 1.7e-3*exp(1800*(1/state.T - 1/300));
    end dynamicViscosity;
    redeclare function extends thermalConductivity
    algorithm
      lambda := 0.57;
    end thermalConductivity;
  end Brine;

  model Check "The brine at 5 bar and 340 K"
    TRANSFORM.Media.BaseProperties1Phase props(
      redeclare package Medium = Brine,
      state=Brine.setState_pT(5e5, 340));
    Real Pr=props.mu*props.cp/props.lambda "Prandtl number";
    Modelica.Units.SI.Temperature T_back=Brine.T_ph(props.h, props.p);
  end Check;
end OwnLiquid;
