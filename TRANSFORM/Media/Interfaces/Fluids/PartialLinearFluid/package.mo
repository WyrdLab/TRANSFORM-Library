within TRANSFORM.Media.Interfaces.Fluids;
partial package PartialLinearFluid "Generic pure liquid model with constant cp, compressibility and thermal expansion coefficients"
  //extends Modelica.Media.Interfaces.PartialPureSubstance
  extends TRANSFORM.Media.Interfaces.Fluids.PartialPureSubstance(ThermoStates=Modelica.Media.Interfaces.Choices.IndependentVariables.pTX,
      singleState=false);
  constant SpecificHeatCapacity cp_const
    "Specific heat capacity at constant pressure";
  constant IsobaricExpansionCoefficient beta_const
    "Thermal expansion coefficient at constant pressure";
  constant SI.IsothermalCompressibility kappa_const
    "Isothermal compressibility";
  constant SI.MolarMass MM_const "Molar mass";
  constant Density reference_d "Density in reference conditions";
  constant SpecificEnthalpy reference_h
    "Specific enthalpy in reference conditions";
  constant SpecificEntropy reference_s
    "Specific entropy in reference conditions";
  constant Boolean constantJacobian
    "= true to take specificHeatCapacityCv at reference_T and reference_d, false at the temperature and density of the state";

  redeclare record ThermodynamicState
    "A selection of variables that uniquely defines the thermodynamic state"
    extends Modelica.Icons.Record;
    AbsolutePressure p "Absolute pressure of medium";
    Temperature T "Temperature of medium";
  end ThermodynamicState;

  redeclare model extends BaseProperties(T(stateSelect=if
          preferredMediumStates then StateSelect.prefer else StateSelect.default),
      p(stateSelect=if preferredMediumStates then StateSelect.prefer else
          StateSelect.default)) "Base properties of medium"
  equation
    d = (1 + (p - reference_p)*kappa_const - (T - reference_T)*beta_const)*
      reference_d;
    h = reference_h + (T - reference_T)*cp_const + (p - reference_p)*(1 -
      beta_const*reference_T)/reference_d;
    u = h - p/d;
    p = state.p;
    T = state.T;
    MM = MM_const;
    R_s = 8.3144/MM;
    assert(abs(beta_const) <= 0 or reference_T*beta_const^2 < cp_const*kappa_const*reference_d, "beta_const, kappa_const, cp_const and reference_d of the medium "
      + mediumName + " do not fit each other: the heat capacity at constant volume at reference_T, cp_const - reference_T*beta_const^2/(kappa_const*reference_d), is not above zero. Change kappa_const together with beta_const.",
      AssertionLevel.warning);
  end BaseProperties;

  redeclare function extends setState_pTX
    "Set the thermodynamic state record from p and T (X not needed)"
  algorithm
    state := ThermodynamicState(p=p, T=T);
  end setState_pTX;

  redeclare function extends setState_phX
    "Set the thermodynamic state record from p and h (X not needed)"
  algorithm
    state := ThermodynamicState(p=p, T=(h - reference_h - (p - reference_p)*(
      (1 - beta_const*reference_T)/reference_d))/cp_const + reference_T);
  end setState_phX;

  redeclare function extends setState_psX
    "Set the thermodynamic state record from p and s (X not needed)"
  algorithm
    state := ThermodynamicState(p=p, T=reference_T*cp_const/(cp_const - s +
      reference_s + (p - reference_p)*(-beta_const/reference_d)));
  end setState_psX;

  redeclare function extends setState_dTX
    "Set the thermodynamic state record from d and T (X not needed)"
  algorithm
    state := ThermodynamicState(p=((d - reference_d) + (T - reference_T)
      *beta_const*reference_d)/(reference_d*kappa_const) + reference_p, T=T);
  end setState_dTX;

  redeclare function extends setSmoothState
    "Return thermodynamic state so that it smoothly approximates: if x > 0 then state_a else state_b"
  algorithm
    state := ThermodynamicState(p=Modelica.Media.Common.smoothStep(
        x,
        state_a.p,
        state_b.p,
        x_small), T=Modelica.Media.Common.smoothStep(
        x,
        state_a.T,
        state_b.T,
        x_small));
  end setSmoothState;

  redeclare function extends pressure
    "Return the pressure from the thermodynamic state"
  algorithm
    p := state.p;
  end pressure;

  redeclare function extends temperature
    "Return the temperature from the thermodynamic state"
  algorithm
    T := state.T;
  end temperature;

  redeclare function extends density
    "Return the density from the thermodynamic state"
  algorithm
    d := (1 + (state.p - reference_p)*kappa_const - (state.T - reference_T)*
      beta_const)*reference_d;
  end density;

  redeclare function extends specificEnthalpy
    "Return the specific enthalpy from the thermodynamic state"
  algorithm
    h := reference_h + (state.T - reference_T)*cp_const + (state.p -
      reference_p)*(1 - beta_const*reference_T)/reference_d;
  end specificEnthalpy;

  redeclare function extends specificEntropy
    "Return the specific entropy from the thermodynamic state"
  algorithm
    s := reference_s + (state.T - reference_T)*cp_const/state.T + (state.p -
      reference_p)*(-beta_const/reference_d);
  end specificEntropy;

  redeclare function extends specificInternalEnergy
    "Return the specific internal energy from the thermodynamic state"
  algorithm
    // As in BaseProperties
    u := specificEnthalpy(state) - state.p/density(state);
  end specificInternalEnergy;

  redeclare function extends specificGibbsEnergy
    "Return specific Gibbs energy from the thermodynamic state"
    extends Modelica.Icons.Function;
  algorithm
    g := specificEnthalpy(state) - state.T*specificEntropy(state);
  end specificGibbsEnergy;

  redeclare function extends specificHelmholtzEnergy
    "Return specific Helmholtz energy from the thermodynamic state"
    extends Modelica.Icons.Function;
  algorithm
    f := specificInternalEnergy(state) - state.T*specificEntropy(state);
  end specificHelmholtzEnergy;

  redeclare function extends velocityOfSound
    "Return velocity of sound from the thermodynamic state"
    extends Modelica.Icons.Function;
  protected
    Real dddp_s=isothermalCompressibility(state)*density(state) - isobaricExpansionCoefficient(state)^2*state.T/cp_const
      "Derivative of the density by the pressure at constant entropy, s2/m2";
  algorithm
    assert(dddp_s > 0, "The velocity of sound is set to 0 at " + String(state.T) + " K: beta_const is too large for kappa_const, cp_const and reference_d of the medium " + mediumName + ".",
      AssertionLevel.warning);
    a := sqrt(max(0, 1/dddp_s));
  end velocityOfSound;

  redeclare function extends isentropicExponent
    "Return isentropic exponent from the thermodynamic state"
    extends Modelica.Icons.Function;
  algorithm
    gamma := 1/(state.p*isothermalCompressibility(state))*cp_const/specificHeatCapacityCv(state);
  end isentropicExponent;

  redeclare function extends isentropicEnthalpy "Return isentropic enthalpy"
    /* Previous wrong equation:

protected
  SpecificEntropy s_upstream = specificEntropy(refState)
    "Specific entropy at component inlet";
  ThermodynamicState downstreamState "State at downstream location";
algorithm
  downstreamState.p := p_downstream;
  downstreamState.T := reference_T*cp_const/
    (s_upstream -reference_s -(p_downstream-reference_p)*(-beta_const/reference_d) - cp_const);
  h_is := specificEnthalpy(downstreamState);
*/
  algorithm
    /* s := reference_s + (refState.T-reference_T)*cp_const/refState.T +
                        (refState.p-reference_p)*(-beta_const/reference_d)
        = reference_s + (state.T-reference_T)*cp_const/state.T +
                        (p_downstream-reference_p)*(-beta_const/reference_d);

      (state.T-reference_T)*cp_const/state.T
     = (refState.T-reference_T)*cp_const/refState.T + (refState.p-reference_p)*(-beta_const/reference_d)
       - (p_downstream-reference_p)*(-beta_const/reference_d)
     = (refState.T-reference_T)*cp_const/refState.T + (refState.p-p_downstream)*(-beta_const/reference_d)

     (x - reference_T)/x = k
     x - reference_T = k*x
     (1-k)*x = reference_T
     x = reference_T/(1-k);

     state.T = reference_T/(1 - ((refState.T-reference_T)*cp_const/refState.T + (refState.p-p_downstream)*(-beta_const/reference_d))/cp_const)
  */
    h_is := specificEnthalpy(setState_pTX(
            p_downstream,
            reference_T/(1 - ((refState.T - reference_T)/refState.T + (
        refState.p - p_downstream)*(-beta_const/(reference_d*cp_const)))),
            reference_X));
    annotation (Documentation(info="<html>
<p>
A minor approximation is used: the reference density is used instead of the real
one, which would require a numeric solution.
</p>
</html>"));
  end isentropicEnthalpy;

  redeclare function extends specificHeatCapacityCp
    "Return specific heat capacity at constant pressure"
  algorithm
    cp := cp_const;
  end specificHeatCapacityCp;

  redeclare function extends specificHeatCapacityCv
    "Return specific heat capacity at constant volume from the thermodynamic state"
  algorithm
    cv := if constantJacobian then cp_const - reference_T*beta_const*
      beta_const/(kappa_const*reference_d) else cp_const - state.T*
      isobaricExpansionCoefficient(state)^2/(isothermalCompressibility(state)*density(state));
    assert(cv > 0, "The heat capacity at constant volume is " + String(cv) + " J/(kg.K) at " + String(state.T) + " K: beta_const is too large for kappa_const, cp_const and reference_d of the medium " + mediumName + ".",
      AssertionLevel.warning);
  end specificHeatCapacityCv;

  redeclare function extends isothermalCompressibility
    "Return the isothermal compressibility kappa"
  algorithm
    // density_derp_T/density
    kappa := kappa_const*reference_d/density(state);
  end isothermalCompressibility;

  redeclare function extends isobaricExpansionCoefficient
    "Return the isobaric expansion coefficient"
  algorithm
    // -density_derT_p/density
    beta := beta_const*reference_d/density(state);
  end isobaricExpansionCoefficient;

  redeclare function extends density_derp_h
    "Return density derivative w.r.t. pressure at const specific enthalpy"
  algorithm
    // Exact, the density is linear in p and T: d(T(p, h), p) with T as in setState_phX
    ddph := kappa_const*reference_d + (beta_const*(1 - reference_T*beta_const))/cp_const;
  end density_derp_h;

  redeclare function extends density_derh_p
    "Return density derivative w.r.t. specific enthalpy at constant pressure"
  algorithm
    ddhp := -beta_const*reference_d/cp_const;
  end density_derh_p;

  redeclare function extends density_derp_T
    "Return density derivative w.r.t. pressure at const temperature"
  algorithm
    ddpT := kappa_const*reference_d;
  end density_derp_T;

  redeclare function extends density_derT_p
    "Return density derivative w.r.t. temperature at constant pressure"
  algorithm
    ddTp := -beta_const*reference_d;
  end density_derT_p;

  redeclare function extends density_derX
    "Returns the partial derivative of density with respect to mass fractions at constant pressure and temperature"
  algorithm
    dddX := fill(0, nX);
  end density_derX;

  redeclare function extends molarMass "Return molar mass"
  algorithm
    MM := MM_const;
  end molarMass;
  annotation (Documentation(info="<html>
<h4>Linear Compressibility Fluid Model</h4>
<p>This linear compressibility fluid model is based on the assumptions that:
</p>
<ul>
<li>The specific heat capacity at constant pressure (cp) is constant</li>
<li>The slopes of the density in temperature and in pressure are constant</li>
<li>Pressure and temperature are used as states</li>
<li>The influence of density on specific enthalpy (h) and entropy (s) is neglected.</li>
</ul>
<p>
That means that the density is a linear function in temperature and in pressure. Its derivatives are constant: -beta_const*reference_d
by temperature and kappa_const*reference_d by pressure, so beta_const and kappa_const are relative to the reference density.
In order to define the complete model, a number of constant reference values are needed which
are computed at the reference values of the states pressure p and temperature T. The model can
be interpreted as a linearization of a full non-linear fluid model (but it is not linear in all
thermodynamic coordinates). Reference values are needed for
</p>
<ol>
<li>the density (reference_d),</li>
<li>the specific enthalpy (reference_h),</li>
<li>the specific entropy (reference_s).</li>
</ol>
<p>
Apart from that, a user needs to define the molar mass, MM_const.
Note that it is possible to define a fluid by computing the reference
values from a full non-linear fluid model by computing the package constants
using the standard functions defined in a fluid package (see example in liquids package).
</p>
<p>
In order to avoid numerical inversion of the temperature in the T_ph and T_ps functions, the density
is always taken to be the reference density in the computation of h and s. The internal energy is u = h - p/d with the density d of the state. For liquids (and this
model is intended only for liquids) the relative error of doing so is 1e-3 to 1e-4 at most. The model would
be more \"correct\" based on the other assumptions, if occurrences of reference_d in the computations of h
and s would be replaced by a call to density(state). That would require a numerical solution for T_ps, while T_ph can be solved symbolically from a quadratic function. Errors from this approximation are small because liquid density varies little.</p>
<h4>Efficiency considerations</h4>
<p>One of the main reasons to use a simple, linear fluid model is to achieve high performance
in simulations. There are a number of possible compromises and possibilities to improve performance.
Some of them can be influenced by a flag. The following rules where used in this model:</p>
<ul>
<li>All forward evaluations (using the ThermodynamicState record as input) are exactly following
the assumptions above.</li>
<li>The functions density_derp_h, density_derh_p, density_derp_T and density_derT_p are the exact derivatives of the
linear density. They do not depend on the state, so they can be evaluated at compile time.</li>
<li>If the flag <b>constantJacobian</b> is set to true in the package, specificHeatCapacityCv is evaluated at the reference
temperature and density and is constant too; with false it is evaluated at the temperature and density of the state.</li>
<li>For inverse functions using other inputs than the states (e.g pressure p and specific enthalpy h),
the inversion is using the reference state whenever that is necessary to achieve a symbolic inversion.</li>
</ul>
<dl>
<dt><b>Authors:</b></dt>
<dd>Francesco Casella<br>
    Dipartimento di Elettronica e Informazione<br>
    Politecnico di Milano<br>
    Via Ponzio 34/5<br>
    I-20133 Milano, Italy<br>
    and <br>
    Hubertus Tummescheit<br>
    Modelon AB<br>
    Ideon Science Park<br>
    SE-22730 Lund, Sweden
</dd>
</dl>
</html>"));
end PartialLinearFluid;
